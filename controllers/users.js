// controllers/users.js
const bcrypt = require('bcrypt');
const { Pool } = require('pg');
const { DB } = require('../config/config');

// Conexão com o banco de dados
const pool = new Pool(DB);

/**
 * Listar todos os usuários (somente admin)
 */
const getAllUsers = async (req, res) => {
  try {
    const result = await pool.query(`
      SELECT u.id, u.username, u.email, u.fullname, u.department, 
             r.name as role, u.active, u.last_login, u.created_at
      FROM users u
      JOIN roles r ON u.role_id = r.id
      ORDER BY u.id ASC
    `);
    
    res.json(result.rows);
  } catch (error) {
    console.error('Erro ao listar usuários:', error);
    res.status(500).json({ message: 'Erro ao listar usuários' });
  }
};

/**
 * Obter usuário por ID
 */
const getUserById = async (req, res) => {
  const userId = parseInt(req.params.id);
  
  // Se não for admin, só pode ver seus próprios dados
  if (req.user.role !== 'admin' && req.user.id !== userId) {
    return res.status(403).json({ message: 'Acesso negado' });
  }
  
  try {
    const result = await pool.query(`
      SELECT u.id, u.username, u.email, u.fullname, u.department, 
             r.name as role, u.active, u.last_login, u.created_at
      FROM users u
      JOIN roles r ON u.role_id = r.id
      WHERE u.id = $1
    `, [userId]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({ message: 'Usuário não encontrado' });
    }
    
    res.json(result.rows[0]);
  } catch (error) {
    console.error('Erro ao buscar usuário:', error);
    res.status(500).json({ message: 'Erro ao buscar usuário' });
  }
};

/**
 * Criar um novo usuário (somente admin)
 */
const createUser = async (req, res) => {
  const { username, email, password, fullname, department, role, active } = req.body;
  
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
      INSERT INTO users (username, email, password, fullname, department, role_id, active)
      VALUES ($1, $2, $3, $4, $5, $6, $7)
      RETURNING id, username, email, fullname, department, active
    `, [username, email, hashedPassword, fullname, department, roleId, active !== false]);
    
    res.status(201).json({
      message: 'Usuário criado com sucesso',
      user: result.rows[0]
    });
  } catch (error) {
    console.error('Erro ao criar usuário:', error);
    res.status(500).json({ message: 'Erro ao criar usuário' });
  }
};

/**
 * Atualizar um usuário existente
 */
const updateUser = async (req, res) => {
  const userId = parseInt(req.params.id);
  const { email, fullname, department, role, active } = req.body;
  
  // Se não for admin, só pode atualizar seus próprios dados
  // E não pode alterar seu próprio papel (role)
  if (req.user.role !== 'admin' && (req.user.id !== userId || role)) {
    return res.status(403).json({ message: 'Acesso negado' });
  }
  
  try {
    // Verificar se o usuário existe
    const userCheck = await pool.query('SELECT id FROM users WHERE id = $1', [userId]);
    if (userCheck.rows.length === 0) {
      return res.status(404).json({ message: 'Usuário não encontrado' });
    }
    
    let roleId = null;
    
    // Se for uma atualização de função (role)
    if (role) {
      const roleResult = await pool.query('SELECT id FROM roles WHERE name = $1', [role]);
      if (roleResult.rows.length > 0) {
        roleId = roleResult.rows[0].id;
      } else {
        return res.status(400).json({ message: 'Função (role) inválida' });
      }
    }
    
    // Construir a query de atualização
    let query = 'UPDATE users SET updated_at = CURRENT_TIMESTAMP';
    const values = [];
    let paramCount = 1;
    
    if (email) {
      query += `, email = $${paramCount}`;
      values.push(email);
      paramCount++;
    }
    
    if (fullname) {
      query += `, fullname = $${paramCount}`;
      values.push(fullname);
      paramCount++;
    }
    
    if (department) {
      query += `, department = $${paramCount}`;
      values.push(department);
      paramCount++;
    }
    
    if (roleId && req.user.role === 'admin') {
      query += `, role_id = $${paramCount}`;
      values.push(roleId);
      paramCount++;
    }
    
    if (active !== undefined && req.user.role === 'admin') {
      query += `, active = $${paramCount}`;
      values.push(active);
      paramCount++;
    }
    
    // Adicionar condição WHERE
    query += ` WHERE id = $${paramCount} RETURNING id, username, email, fullname, department, active`;
    values.push(userId);
    
    // Executar a query
    const result = await pool.query(query, values);
    
    // Obter os dados atualizados
    const updatedUser = await pool.query(`
      SELECT u.id, u.username, u.email, u.fullname, u.department, 
             r.name as role, u.active, u.last_login, u.created_at
      FROM users u
      JOIN roles r ON u.role_id = r.id
      WHERE u.id = $1
    `, [userId]);
    
    res.json({
      message: 'Usuário atualizado com sucesso',
      user: updatedUser.rows[0]
    });
  } catch (error) {
    console.error('Erro ao atualizar usuário:', error);
    res.status(500).json({ message: 'Erro ao atualizar usuário' });
  }
};

/**
 * Resetar senha de um usuário (somente admin)
 */
const resetPassword = async (req, res) => {
  const userId = parseInt(req.params.id);
  const { newPassword } = req.body;
  
  if (!newPassword) {
    return res.status(400).json({ message: 'Nova senha é obrigatória' });
  }
  
  try {
    // Criptografar nova senha
    const hashedPassword = await bcrypt.hash(newPassword, 10);
    
    // Atualizar senha
    await pool.query(
      'UPDATE users SET password = $1, updated_at = CURRENT_TIMESTAMP WHERE id = $2',
      [hashedPassword, userId]
    );
    
    res.json({ message: 'Senha redefinida com sucesso' });
  } catch (error) {
    console.error('Erro ao redefinir senha:', error);
    res.status(500).json({ message: 'Erro ao redefinir senha' });
  }
};

/**
 * Desativar/ativar um usuário (somente admin)
 */
const toggleUserStatus = async (req, res) => {
  const userId = parseInt(req.params.id);
  const { active } = req.body;
  
  if (active === undefined) {
    return res.status(400).json({ message: 'Status (active) é obrigatório' });
  }
  
  try {
    // Não permitir desativar o próprio usuário admin
    if (req.user.id === userId && !active) {
      return res.status(400).json({ message: 'Não é possível desativar seu próprio usuário' });
    }
    
    const result = await pool.query(
      'UPDATE users SET active = $1, updated_at = CURRENT_TIMESTAMP WHERE id = $2 RETURNING id, username, active',
      [active, userId]
    );
    
    if (result.rows.length === 0) {
      return res.status(404).json({ message: 'Usuário não encontrado' });
    }
    
    const status = active ? 'ativado' : 'desativado';
    
    res.json({
      message: `Usuário ${status} com sucesso`,
      user: result.rows[0]
    });
  } catch (error) {
    console.error('Erro ao alterar status do usuário:', error);
    res.status(500).json({ message: 'Erro ao alterar status do usuário' });
  }
};

module.exports = {
  getAllUsers,
  getUserById,
  createUser,
  updateUser,
  resetPassword,
  toggleUserStatus
};
