// routes/users.js
const express = require('express');
const router = express.Router();
const usersController = require('../controllers/users');
const { verifyToken, isAdmin } = require('../middleware/auth');

// Todos os endpoints requerem autenticação
router.use(verifyToken);

// Rota para obter próprio perfil ou perfil por ID
router.get('/profile', (req, res) => {
  // Redireciona para o endpoint com o ID do usuário logado
  req.params.id = req.user.id;
  usersController.getUserById(req, res);
});

// Rotas para administradores
router.get('/', isAdmin, usersController.getAllUsers);
router.post('/', isAdmin, usersController.createUser);
router.put('/:id/reset-password', isAdmin, usersController.resetPassword);
router.put('/:id/status', isAdmin, usersController.toggleUserStatus);

// Rotas acessíveis pelo próprio usuário ou administradores
router.get('/:id', usersController.getUserById);
router.put('/:id', usersController.updateUser);

module.exports = router;
