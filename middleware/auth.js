const jwt = require('jsonwebtoken');
const { Pool } = require('pg');
const { DB, JWT_SECRET } = require('../config/config');

const pool = new Pool(DB);

async function verifyToken(req, res, next) {
  const deny = () => req.originalUrl.startsWith('/api/')
    ? res.status(401).json({ message: 'Não autorizado: Sessão inválida' })
    : res.redirect('/login');

  const match = /^Bearer ([^\s]+)$/i.exec(req.headers.authorization || '');
  if (!match) return deny();

  let claims;
  try {
    claims = jwt.verify(match[1], JWT_SECRET, { algorithms: ['HS256'] });
  } catch {
    return deny();
  }
  if (!Number.isInteger(claims.id) || claims.id < 1 || claims.id > 2147483647) return deny();

  try {
    const sessionVersion = claims.sessionVersion ?? 0;
    const { rows: [user] } = await pool.query(`
      SELECT u.id, u.username, u.fullname, u.email, u.department, r.name AS role
      FROM users u JOIN roles r ON u.role_id = r.id
      WHERE u.id = $1 AND u.active = TRUE AND u.deleted_at IS NULL AND u.session_version = $2
    `, [claims.id, sessionVersion]);
    if (!user) return deny();
    req.user = user;
    req.sessionVersion = sessionVersion;
    next();
  } catch (error) {
    next(error);
  }
}

function isAdmin(req, res, next) {
  if (!req.user) {
    return res.status(401).json({ message: 'Não autorizado: Autenticação necessária' });
  }
  if (req.user.role !== 'admin') {
    return res.status(403).json({ message: 'Acesso negado: Permissões insuficientes' });
  }
  next();
}

module.exports = { verifyToken, isAdmin };
