// controllers/auth.js
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const { Pool } = require('pg');
const { JWT_SECRET, JWT_EXPIRES_IN, DB } = require('../config/config');

// Conexão com o banco de dados
const pool = new Pool(DB);

/**
 * Login de usuário
 */
const login = async (req, res) => {
  const { username, password } = req.body;
  
  // Validar dados de entrada
  if (!username || !password) {
    return res.status(400).json({ message: 'Nome de usuário e senha são obrigatórios' });
  }
  
  try {
    // Buscar usuário no banco de dados
    const userResult = await pool.query(`
      SELECT u.id, u.username, u.password, u.fullname, u.email, u.department, r.name as role
      FROM users u
      JOIN roles r ON u.role_id = r.id
      WHERE u.username = $1 AND u.active = TRUE
    `, [username]);
    
    // Verificar se o usuário existe
    if (userResult.rows.length === 0) {
      return res.status(401).json({ message: 'Credenciais inválidas' });
    }
    
    const user = userResult.rows[0];
    
    // Verificar a senha
    const isPasswordValid = await bcrypt.compare(password, user.password);
    
    if (!isPasswordValid) {
      return res.status(401).json({ message: 'Credenciais inválidas' });
    }
    
    // Criar token JWT
    const token = jwt.sign(
      { 
        id: user.id,
        username: user.username,
        fullname: user.fullname,
        email: user.email,
        department: user.department,
        role: user.role
      },
      JWT_SECRET,
      { expiresIn: JWT_EXPIRES_IN }
    );
    
    // Atualizar último login
    await pool.query('UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = $1', [user.id]);
    
    // Enviar resposta com o token
    res.json({
      message: 'Login realizado com sucesso',
      token,
      user: {
        id: user.id,
        username: user.username,
        fullname: user.fullname,
        email: user.email,
        department: user.department,
        role: user.role
      }
    });
  } catch (error) {
    console.error('Erro ao realizar login:', error);
    res.status(500).json({ message: 'Erro ao realizar login' });
  }
};

/**
 * Registro de novo usuário (apenas para administradores)
 */
const register = async (req, res) => {
  const { username, email, password, fullname, department, role } = req.body;
  
  // Validar dados obrigatórios
  if (!username || !email || !password) {
    return res.status(400).json({ message: 'Nome de usuário, email e senha são obrigatórios' });
  }
  
  try {
    // Verificar se o usuário já existe
    const existingUser = await pool.query(
      'SELECT id FROM users WHERE username = $1 OR email = $2',
      [username, email]
    );
    
    if (existingUser.rows.length > 0) {
      return res.status(400).json({ message: 'Nome de usuário ou email já existe' });
    }
    
    // Obter ID da função (role)
    let roleId = 2; // Padrão: usuário comum
    
    if (role) {
      const roleResult = await pool.query('SELECT id FROM roles WHERE name = $1', [role]);
      if (roleResult.rows.length > 0) {
        roleId = roleResult.rows[0].id;
      }
    }
    
    // Criptografar a senha
    const hashedPassword = await bcrypt.hash(password, 10);
    
    // Inserir novo usuário
    const result = await pool.query(`
      INSERT INTO users (username, email, password, fullname, department, role_id)
      VALUES ($1, $2, $3, $4, $5, $6)
      RETURNING id, username, email, fullname, department
    `, [username, email, hashedPassword, fullname, department, roleId]);
    
    res.status(201).json({
      message: 'Usuário criado com sucesso',
      user: result.rows[0]
    });
  } catch (error) {
    console.error('Erro ao registrar usuário:', error);
    res.status(500).json({ message: 'Erro ao registrar usuário' });
  }
};

/**
 * Alterar senha
 */
const changePassword = async (req, res) => {
  const userId = req.user.id;
  const { currentPassword, newPassword } = req.body;
  
  if (!currentPassword || !newPassword) {
    return res.status(400).json({ message: 'Senha atual e nova senha são obrigatórias' });
  }
  
  try {
    // Buscar usuário
    const userResult = await pool.query('SELECT password FROM users WHERE id = $1', [userId]);
    
    if (userResult.rows.length === 0) {
      return res.status(404).json({ message: 'Usuário não encontrado' });
    }
    
    // Verificar senha atual
    const isPasswordValid = await bcrypt.compare(currentPassword, userResult.rows[0].password);
    
    if (!isPasswordValid) {
      return res.status(401).json({ message: 'Senha atual incorreta' });
    }
    
    // Criptografar nova senha
    const hashedPassword = await bcrypt.hash(newPassword, 10);
    
    // Atualizar senha
    await pool.query(
      'UPDATE users SET password = $1, updated_at = CURRENT_TIMESTAMP WHERE id = $2',
      [hashedPassword, userId]
    );
    
    res.json({ message: 'Senha alterada com sucesso' });
  } catch (error) {
    console.error('Erro ao alterar senha:', error);
    res.status(500).json({ message: 'Erro ao alterar senha' });
  }
};

/**
 * Verificar token JWT
 */
const verifyJwt = (req, res) => {
  res.json({
    message: 'Token válido',
    user: req.user
  });
};

module.exports = {
  login,
  register,
  changePassword,
  verifyJwt
};
