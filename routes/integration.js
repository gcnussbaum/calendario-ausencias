const express = require('express');
const { createHash, timingSafeEqual } = require('crypto');
const { version } = require('../package.json');
const users = require('../services/users');

const router = express.Router();
const token = process.env.INTEGRATION_API_TOKEN?.trim();
const digest = value => createHash('sha256').update(value).digest();
const tokenDigest = token ? digest(token) : null;
const context = { source: 'integration_api', actorId: null };
const roleNames = new Map([['admin', 'Administrador'], ['user', 'Usuário']]);

router.use((req, res, next) => {
  res.set('Cache-Control', 'no-store');
  const match = /^Bearer ([^\s]+)$/i.exec(req.headers.authorization || '');
  if (!tokenDigest || !match || !timingSafeEqual(tokenDigest, digest(match[1]))) {
    return res.status(401).json({ error: 'Credencial de integração inválida' });
  }
  next();
});
router.use(express.json());

function handle(operation) {
  return (req, res, next) => operation(req, res).catch(next);
}

function formatUser(user) {
  return {
    id: user.id,
    name: user.fullname || user.username,
    email: user.email,
    role: user.role,
    active: user.active,
    last_login_at: user.last_login,
    created_at: user.created_at
  };
}

router.get('/version', (req, res) => res.json({ version }));
router.get('/roles', handle(async (req, res) => {
  const roles = await users.listRoles();
  res.json(roles.map(({ name }) => ({ id: name, name: roleNames.get(name) ?? name })));
}));
router.get('/users', handle(async (req, res) => {
  res.json((await users.listUsers()).map(formatUser));
}));
router.get('/users/:id', handle(async (req, res) => {
  res.json(formatUser(await users.getUser(users.parseId(req.params.id))));
}));
router.post('/users', handle(async (req, res) => {
  const body = users.readBody(req.body);
  const user = await users.createUser({
    username: body.username === undefined ? body.email : body.username,
    fullname: users.validateText(body.name, 'Nome', 255),
    email: body.email,
    role: body.role,
    password: body.password,
    active: body.active
  }, context);
  res.status(201).json(formatUser(user));
}));
router.patch('/users/:id', handle(async (req, res) => {
  const id = users.parseId(req.params.id);
  const body = users.readBody(req.body);
  const input = {};
  for (const key of Object.keys(body)) {
    switch (key) {
      case 'email':
      case 'role':
      case 'active':
        input[key] = body[key];
        break;
      case 'name':
        input.fullname = users.validateText(body.name, 'Nome', 255);
        break;
      default:
        throw new users.UserError(400, `Campo não aceito no PATCH: ${key}`);
    }
  }
  res.json(formatUser(await users.updateUser(id, input, context)));
}));
router.post('/users/:id/password', handle(async (req, res) => {
  const id = users.parseId(req.params.id);
  await users.setPassword(id, users.readBody(req.body).password, context);
  res.json({ ok: true });
}));
router.delete('/users/:id', handle(async (req, res) => {
  await users.deleteUser(users.parseId(req.params.id), context);
  res.json({ ok: true });
}));

router.use((req, res) => res.status(404).json({ error: 'Rota não encontrada' }));
router.use((error, req, res, next) => {
  if (error instanceof users.UserError) {
    return res.status(error.status).json({ error: error.message });
  }
  if ((error.status >= 400 && error.status < 500) || error instanceof URIError) {
    return res.status(400).json({ error: 'Requisição inválida' });
  }
  console.error('Erro na API de integração', error.code || error.name);
  res.status(500).json({ error: 'Erro interno do servidor' });
});

module.exports = router;
