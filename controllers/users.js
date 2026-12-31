const users = require('../services/users');

function handle(operation) {
  return async (req, res) => {
    try {
      await operation(req, res);
    } catch (error) {
      if (error instanceof users.UserError) {
        // O cadastro local já usa 400 para dados duplicados.
        const status = req.method === 'POST' && error.status === 409 ? 400 : error.status;
        return res.status(status).json({ message: error.message });
      }
      console.error('Erro na gestão local de usuários', error.code || error.name);
      res.status(500).json({ message: 'Erro na gestão de usuários' });
    }
  };
}

const context = req => ({ source: 'app', actorId: req.user.id });

module.exports = {
  getAllUsers: handle(async (req, res) => res.json(await users.listUsers())),
  getUserById: handle(async (req, res) => {
    const id = users.parseId(req.params.id);
    if (req.user.role !== 'admin' && req.user.id !== id) {
      return res.status(403).json({ message: 'Acesso negado' });
    }
    res.json(await users.getUser(id));
  }),
  createUser: handle(async (req, res) => {
    const body = users.readBody(req.body);
    const user = await users.createUser({ ...body, role: body.role ?? 'user' }, context(req));
    const { id, username, email, fullname, department, active } = user;
    res.status(201).json({
      message: 'Usuário criado com sucesso',
      user: { id, username, email, fullname, department, active }
    });
  }),
  updateUser: handle(async (req, res) => {
    const id = users.parseId(req.params.id);
    const body = users.readBody(req.body);
    const admin = req.user.role === 'admin';
    if (!admin && (req.user.id !== id || body.role)) {
      return res.status(403).json({ message: 'Acesso negado' });
    }
    const changes = {};
    for (const field of ['email', 'fullname', 'department']) {
      if (body[field]) changes[field] = body[field];
    }
    if (admin && body.role) changes.role = body.role;
    if (admin && body.active !== undefined) changes.active = body.active;
    const user = await users.updateUser(id, changes, context(req));
    res.json({ message: 'Usuário atualizado com sucesso', user });
  }),
  resetPassword: handle(async (req, res) => {
    const id = users.parseId(req.params.id);
    await users.setPassword(id, users.readBody(req.body).newPassword, context(req));
    res.json({ message: 'Senha redefinida com sucesso' });
  }),
  toggleUserStatus: handle(async (req, res) => {
    const id = users.parseId(req.params.id);
    const { active } = users.readBody(req.body);
    if (req.user.id === id && active === false) {
      return res.status(400).json({ message: 'Não é possível desativar seu próprio usuário' });
    }
    const user = await users.updateUser(id, { active }, context(req), 'set_status');
    res.json({
      message: active ? 'Usuário ativado com sucesso' : 'Usuário desativado com sucesso',
      user: { id, username: user.username, active: user.active }
    });
  })
};
