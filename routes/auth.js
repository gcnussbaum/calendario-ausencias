// routes/auth.js
const express = require('express');
const router = express.Router();
const authController = require('../controllers/auth');
const { verifyToken } = require('../middleware/auth');

// Rotas públicas
router.post('/login', authController.login);

// Rotas protegidas
router.post('/verify', verifyToken, authController.verifyJwt);
router.post('/change-password', verifyToken, authController.changePassword);

module.exports = router;
