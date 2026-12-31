const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const { Pool } = require('pg');
const { JWT_SECRET, JWT_EXPIRES_IN, DB } = require('../config/config');
const { setPassword, UserError } = require('../services/users');

const pool = new Pool(DB);

async function login(req, res) {
  const { username, password } = req.body || {};
  if (typeof username !== 'string' || !username || typeof password !== 'string' || !password) {
    return res.status(400).json({ message: 'Nome de usuário e senha são obrigatórios' });
  }

  try {
    const { rows: [account] } = await pool.query(`
      SELECT u.id, u.username, u.password, u.fullname, u.email, u.department, r.name AS role,
             u.session_version
      FROM users u JOIN roles r ON u.role_id = r.id
      WHERE u.username = $1 AND u.active = TRUE AND u.deleted_at IS NULL
    `, [username]);
    if (!account || !await bcrypt.compare(password, account.password)) {
      return res.status(401).json({ message: 'Credenciais inválidas' });
    }

    const { password: hash, session_version: sessionVersion, ...user } = account;
    const token = jwt.sign({ id: user.id, sessionVersion }, JWT_SECRET, { expiresIn: JWT_EXPIRES_IN });
    const { rowCount } = await pool.query(`
      UPDATE users SET last_login = CURRENT_TIMESTAMP AT TIME ZONE 'UTC'
      WHERE id = $1 AND session_version = $2 AND active = TRUE AND deleted_at IS NULL
    `, [user.id, sessionVersion]);
    if (!rowCount) return res.status(401).json({ message: 'Credenciais inválidas' });
    res.json({ message: 'Login realizado com sucesso', token, user });
  } catch (error) {
    console.error('Erro ao realizar login', error.code || error.name);
    res.status(500).json({ message: 'Erro ao realizar login' });
  }
}

async function changePassword(req, res) {
  const { currentPassword, newPassword } = req.body || {};
  if (typeof currentPassword !== 'string' || !currentPassword || !newPassword) {
    return res.status(400).json({ message: 'Senha atual e nova senha são obrigatórias' });
  }

  const id = req.user.id;
  try {
    const { rows: [user] } = await pool.query(`
      SELECT password FROM users WHERE id = $1 AND session_version = $2 AND deleted_at IS NULL
    `, [id, req.sessionVersion]);
    if (!user || !await bcrypt.compare(currentPassword, user.password)) {
      return res.status(401).json({ message: 'Senha atual incorreta' });
    }

    await setPassword(id, newPassword, { source: 'app', actorId: id }, req.sessionVersion);
    res.json({ message: 'Senha alterada com sucesso' });
  } catch (error) {
    if (error instanceof UserError) return res.status(error.status).json({ message: error.message });
    console.error('Erro ao alterar senha', error.code || error.name);
    res.status(500).json({ message: 'Erro ao alterar senha' });
  }
}

function verifyJwt(req, res) {
  res.json({ message: 'Token válido', user: req.user });
}

module.exports = { login, changePassword, verifyJwt };
