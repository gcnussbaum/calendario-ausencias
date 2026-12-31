const bcrypt = require('bcrypt');
const { Pool } = require('pg');
const { DB } = require('../config/config');

const pool = new Pool(DB);
const utcNow = "(CURRENT_TIMESTAMP AT TIME ZONE 'UTC')";
const userSelect = `
  SELECT u.id, u.username, u.email, u.fullname, u.department, r.name AS role,
         COALESCE(u.active, FALSE) AS active,
         u.last_login AT TIME ZONE 'UTC' AS last_login,
         u.created_at AT TIME ZONE 'UTC' AS created_at
  FROM users u LEFT JOIN roles r ON u.role_id = r.id
  WHERE u.deleted_at IS NULL
`;

class UserError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

function parseId(value) {
  if (!/^[1-9][0-9]*$/.test(value) || Number(value) > 2147483647) {
    throw new UserError(400, 'ID de usuário inválido');
  }
  return Number(value);
}

function readBody(body) {
  if (!body || typeof body !== 'object' || Array.isArray(body)) {
    throw new UserError(400, 'Envie um objeto JSON');
  }
  return body;
}

function validateText(value, field, max, required = true) {
  if (!required && value === null) return null;
  const trimmed = typeof value === 'string' ? value.trim() : null;
  if (trimmed === null || (required && !trimmed) || [...trimmed].length > max ||
      trimmed.includes('\0')) {
    throw new UserError(400, `${field} inválido`);
  }
  return trimmed || null;
}

function validatePassword(password) {
  if (typeof password !== 'string' || !password || Buffer.byteLength(password) > 72 ||
      password.includes('\0')) {
    throw new UserError(400, 'A senha deve ter entre 1 e 72 bytes e não pode conter NUL');
  }
}

async function listRoles() {
  const result = await pool.query('SELECT name FROM roles ORDER BY id');
  return result.rows;
}

async function listUsers() {
  const result = await pool.query(`${userSelect} ORDER BY u.id`);
  return result.rows;
}

async function getUser(id, client = pool) {
  const { rows: [user] } = await client.query(`${userSelect} AND u.id = $1`, [id]);
  if (!user) throw new UserError(404, 'Usuário não encontrado');
  return user;
}

async function transaction(operation) {
  const client = await pool.connect();
  try {
    await client.query('BEGIN');
    // Serializa as mutações de contas dos dois canais, inclusive a verificação do último admin.
    await client.query('SELECT pg_advisory_xact_lock(61742, 1)');
    const result = await operation(client);
    await client.query('COMMIT');
    return result;
  } catch (error) {
    await client.query('ROLLBACK');
    if (error.code === '23505') throw new UserError(409, 'Nome de usuário ou e-mail já existe');
    throw error;
  } finally {
    client.release();
  }
}

async function audit(client, context, action, id) {
  await client.query(`
    INSERT INTO user_audit (source, actor_user_id, action, target_user_id)
    VALUES ($1, $2, $3, $4)
  `, [context.source, context.actorId, action, id]);
}

async function resolveRole(client, role) {
  const name = validateText(role, 'Perfil', 50);
  const { rows: [match] } = await client.query('SELECT id FROM roles WHERE name = $1', [name]);
  if (!match) throw new UserError(400, 'Perfil inválido');
  return match.id;
}

async function ensureEmailAvailable(client, email, id = null) {
  const { rowCount } = await client.query(`
    SELECT id FROM users
    WHERE deleted_at IS NULL AND lower(email) = lower($1) AND id IS DISTINCT FROM $2
  `, [email, id]);
  if (rowCount) throw new UserError(409, 'E-mail já existe');
}

function validateEmail(value) {
  const email = validateText(value, 'E-mail', 255);
  if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    throw new UserError(400, 'E-mail inválido');
  }
  return email;
}

function validateActive(value) {
  if (typeof value !== 'boolean') throw new UserError(400, 'active deve ser booleano');
  return value;
}

async function createUser(input, context) {
  const username = validateText(input.username, 'Nome de usuário', 100);
  const email = validateEmail(input.email);
  const fullname = validateText(input.fullname ?? null, 'Nome', 255, false);
  const department = validateText(input.department ?? null, 'Departamento', 100, false);
  const active = validateActive(input.active === undefined ? true : input.active);
  validatePassword(input.password);
  const hash = await bcrypt.hash(input.password, 10);

  return transaction(async client => {
    const roleId = await resolveRole(client, input.role);
    await ensureEmailAvailable(client, email);
    const { rows: [{ id }] } = await client.query(`
      INSERT INTO users (username, email, password, fullname, department, role_id, active)
      VALUES ($1, $2, $3, $4, $5, $6, $7) RETURNING id
    `, [username, email, hash, fullname, department, roleId, active]);
    await audit(client, context, 'create', id);
    return getUser(id, client);
  });
}

async function protectLastAdmin(client, user, role, active) {
  if (user.role !== 'admin' || !user.active || (role === 'admin' && active)) return;
  const { rowCount } = await client.query(`
    SELECT u.id FROM users u JOIN roles r ON u.role_id = r.id
    WHERE u.id <> $1 AND u.active = TRUE AND u.deleted_at IS NULL AND r.name = 'admin'
    LIMIT 1
  `, [user.id]);
  if (!rowCount) throw new UserError(409, 'Mantenha pelo menos um administrador ativo');
}

async function updateUser(id, input, context, action = 'update') {
  return transaction(async client => {
    const user = await getUser(id, client);
    const changes = {};
    if ('email' in input && input.email !== user.email) {
      changes.email = validateEmail(input.email);
      if (changes.email !== user.email) await ensureEmailAvailable(client, changes.email, id);
    }
    if ('fullname' in input) changes.fullname = validateText(input.fullname, 'Nome', 255, false);
    if ('department' in input) {
      changes.department = validateText(input.department, 'Departamento', 100, false);
    }
    if ('role' in input) changes.role_id = await resolveRole(client, input.role);
    if ('active' in input) changes.active = validateActive(input.active);

    const role = input.role?.trim() ?? user.role;
    const active = changes.active ?? user.active;
    await protectLastAdmin(client, user, role, active);
    const revoke = role !== user.role || active !== user.active ||
      ('email' in changes && changes.email !== user.email);

    const fields = Object.keys(changes);
    if (fields.length === 0) return user;
    const assignments = fields.map((field, index) => `${field} = $${index + 2}`);
    const values = fields.map(field => changes[field]);
    if (revoke) assignments.push('session_version = session_version + 1');
    await client.query(`
      UPDATE users SET updated_at = ${utcNow}, ${assignments.join(', ')} WHERE id = $1
    `, [id, ...values]);
    await audit(client, context, action, id);
    return getUser(id, client);
  });
}

async function setPassword(id, password, context, expectedVersion = null) {
  validatePassword(password);
  const hash = await bcrypt.hash(password, 10);
  await transaction(async client => {
    await getUser(id, client);
    const { rowCount } = await client.query(`
      UPDATE users SET password = $2, updated_at = ${utcNow}, session_version = session_version + 1
      WHERE id = $1 AND ($3::integer IS NULL OR session_version = $3)
    `, [id, hash, expectedVersion]);
    if (!rowCount) throw new UserError(401, 'Sessão inválida');
    await audit(client, context, expectedVersion === null ? 'reset_password' : 'change_password', id);
  });
}

async function deleteUser(id, context) {
  await transaction(async client => {
    const user = await getUser(id, client);
    await protectLastAdmin(client, user, null, false);
    await client.query(`
      UPDATE users SET active = FALSE, username = NULL, email = NULL, password = NULL,
        fullname = NULL, department = NULL, role_id = NULL, last_login = NULL,
        session_version = session_version + 1, deleted_at = CURRENT_TIMESTAMP,
        updated_at = ${utcNow}
      WHERE id = $1
    `, [id]);
    await audit(client, context, 'delete', id);
  });
}

module.exports = {
  UserError, parseId, readBody, validateText,
  listRoles, listUsers, getUser, createUser, updateUser, setPassword, deleteUser
};
