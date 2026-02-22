// middleware/auth.js
const jwt = require('jsonwebtoken');
const { JWT_SECRET } = require('../config/config');

/**
 * Middleware para verificar autenticação via JWT
 */
const verifyToken = (req, res, next) => {
  // Lista de caminhos que não precisam de autenticação
  const publicPaths = ['/api/absences', '/login', '/api/auth/login', '/favicon.ico', '/'];
  const isGetRequest = req.method === 'GET';
  const isStaticFile = /\.(js|css|png|jpg|jpeg|gif|ico|svg)$/.test(req.path);
  
  // Sempre permitir acesso a recursos estáticos e à API de absences para método GET
  if (isStaticFile || (isGetRequest && req.path === '/api/absences')) {
    return next();
  }
  
  // Obter o token do header Authorization
  const authHeader = req.headers.authorization;
  
  if (!authHeader) {
    // Para APIs, retornar erro 401
    if (req.path.startsWith('/api/')) {
      return res.status(401).json({ message: 'Não autorizado: Token não fornecido' });
    }
    // Para páginas não-API, redirecionar para login (exceto para caminhos públicos)
    if (!publicPaths.includes(req.path)) {
      return res.redirect('/login');
    }
    // Se for um caminho público, permitir acesso
    return next();
  }
  
  // O formato esperado é "Bearer [token]"
  const token = authHeader.split(' ')[1];
  
  if (!token) {
    if (req.path.startsWith('/api/')) {
      return res.status(401).json({ message: 'Não autorizado: Formato de token inválido' });
    }
    return res.redirect('/login');
  }
  
  try {
    // Verificar e decodificar o token
    const decoded = jwt.verify(token, JWT_SECRET);
    
    // Adicionar dados do usuário ao objeto de requisição
    req.user = decoded;
    
    next();
  } catch (error) {
    console.error('Erro ao verificar token:', error);
    if (req.path.startsWith('/api/')) {
      return res.status(401).json({ message: 'Não autorizado: Token inválido' });
    }
    return res.redirect('/login');
  }
};

/**
 * Middleware para verificar autenticação opcional
 * Não bloqueia o acesso se o token não for fornecido,
 * mas ainda verifica e decodifica o token se presente
 */
const optionalAuth = (req, res, next) => {
  const authHeader = req.headers.authorization;
  
  if (!authHeader) {
    // Continuar sem autenticação
    return next();
  }
  
  const token = authHeader.split(' ')[1];
  
  if (!token) {
    return next();
  }
  
  try {
    const decoded = jwt.verify(token, JWT_SECRET);
    req.user = decoded;
  } catch (error) {
    // Ignorar erros de token, apenas continuar sem autenticação
    console.error('Erro ao verificar token opcional:', error);
  }
  
  next();
};

/**
 * Middleware para verificar se o usuário é um administrador
 */
const isAdmin = (req, res, next) => {
  if (!req.user) {
    return res.status(401).json({ message: 'Não autorizado: Autenticação necessária' });
  }
  
  if (req.user.role !== 'admin') {
    return res.status(403).json({ message: 'Acesso negado: Permissões insuficientes' });
  }
  
  next();
};

/**
 * Middleware para verificar se o usuário é dono do recurso ou um administrador
 * Requer que o ID do usuário esteja disponível no recurso
 */
const isOwnerOrAdmin = (req, res, next) => {
  if (!req.user) {
    return res.status(401).json({ message: 'Não autorizado: Autenticação necessária' });
  }
  
  // Permitir acesso se o usuário for administrador
  if (req.user.role === 'admin') {
    return next();
  }
  
  // Obter o ID do recurso da URL
  const resourceId = parseInt(req.params.id);
  
  // Aqui precisamos verificar se o usuário é dono do recurso
  // Isso será implementado de forma específica para cada rota
  req.isResourceOwnershipCheck = true;
  
  next();
};

module.exports = {
  verifyToken,
  optionalAuth,
  isAdmin,
  isOwnerOrAdmin
};