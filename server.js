// server.js - Servidor Node.js para o Calendário de Ausências com sistema de autenticação
const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const path = require('path');
const pg = require('pg');
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const config = require('./config/config');

// Configurar o tipo TIME para ser tratado como string
pg.types.setTypeParser(1083, function(stringValue) {
  // 1083 é o OID do tipo TIME no PostgreSQL
  return stringValue;
});

const { Pool } = pg;
const app = express();
const PORT = config.PORT;

// Middleware
app.use(cors({
  origin: '*',
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization', 'X-Requested-With']
}));
app.use(bodyParser.json());

// Middleware para verificar token JWT
const verifyToken = (req, res, next) => {
  // Ignorar verificação de token para rotas específicas
  const publicPaths = ['/login', '/api/auth/login', '/favicon.ico'];
  if (publicPaths.includes(req.path)) {
    return next();
  }

  // Obter o token do header de autorização, cookie ou localStorage via JavaScript
  const authHeader = req.headers.authorization;
  
  // Se o cliente está solicitando um recurso estático (não uma API), e não tem token,
  // redirecionar para o login em vez de retornar 401
  const isAPIRequest = req.path.startsWith('/api/');
  const isStaticFile = /\.(js|css|png|jpg|jpeg|gif|ico|svg)$/.test(req.path);
  
  if (!authHeader && !isAPIRequest && !isStaticFile && req.path !== '/') {
    return res.redirect('/login');
  }
  
  if (!authHeader && !isStaticFile) {
    // Página principal sem token - deixa passar, o frontend vai redirecionar
    if (req.path === '/') {
      return next();
    }
    
    // Requisições à API sem token - retorna erro
    if (isAPIRequest && req.path !== '/api/absences' && req.method !== 'GET') {
      return res.status(401).json({ message: 'Não autorizado: Token não fornecido' });
    }
  }
  
  if (authHeader) {
    // O formato esperado é "Bearer [token]"
    const token = authHeader.split(' ')[1];
    
    if (token) {
      try {
        // Verificar e decodificar o token
        const decoded = jwt.verify(token, config.JWT_SECRET);
        
        // Adicionar dados do usuário ao objeto de requisição
        req.user = decoded;
      } catch (error) {
        console.error('Erro ao verificar token:', error);
        if (isAPIRequest) {
          return res.status(401).json({ message: 'Não autorizado: Token inválido' });
        } else {
          return res.redirect('/login');
        }
      }
    }
  }
  
  next();
};

// Arquivos estáticos após middleware de verificação
app.use(express.static(path.join(__dirname, 'public')));

// Conexão com o banco de dados
const pool = new Pool(config.DB);

// Controllers
const absencesController = require('./controllers/absences');

// Rotas
const authRoutes = require('./routes/auth');
const userRoutes = require('./routes/users');
const absenceRoutes = require('./routes/absences');

// Usar as rotas
app.use('/api/auth', authRoutes);
app.use('/api/users', verifyToken, userRoutes);

// Modificação para permitir acesso público à API de ausências apenas para GET
app.get('/api/absences', async (req, res) => {
  try {
    // Todos podem ver todas as ausências
    const query = `
      SELECT
        a.id,
        a.collaborator,
        a.department,
        a.type,
        a.start_date AS "startDate",
        a.end_date AS "endDate",
        a.start_time::TEXT AS "startTime",
        a.end_time::TEXT AS "endTime",
        a.is_full_day AS "isFullDay",
        a.reason,
        a.created_at AS "createdAt",
        a.updated_at AS "updatedAt",
        a.source,
        a.user_id AS "userId",
        u.username AS "createdBy"
      FROM absences a
      LEFT JOIN users u ON a.user_id = u.id
      ORDER BY a.start_date DESC, a.start_time ASC
    `;
    
    const result = await pool.query(query);
    
    // Log para depuração
    if (result.rows.length > 0) {
      console.log('Exemplo de ausência retornada:', {
        id: result.rows[0].id,
        startTime: result.rows[0].startTime,
        endTime: result.rows[0].endTime,
        isFullDay: result.rows[0].isFullDay
      });
    }
    
    res.json(result.rows);
  } catch (error) {
    console.error('Erro ao buscar ausências:', error);
    res.status(500).json({ message: 'Erro ao buscar ausências' });
  }
});

// As outras rotas de ausências exigem autenticação
app.use('/api/absences', verifyToken, absenceRoutes);

// Inicialização do banco de dados
async function initializeDatabase() {
  const client = await pool.connect();
  try {
    // Cria a tabela de funções (roles) se não existir
    await client.query(`
      CREATE TABLE IF NOT EXISTS roles (
        id SERIAL PRIMARY KEY,
        name VARCHAR(50) NOT NULL UNIQUE,
        description TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      );
    `);
    
    // Cria a tabela de usuários se não existir
    await client.query(`
      CREATE TABLE IF NOT EXISTS users (
        id SERIAL PRIMARY KEY,
        username VARCHAR(100) NOT NULL UNIQUE,
        email VARCHAR(255) NOT NULL UNIQUE,
        password VARCHAR(255) NOT NULL,
        fullname VARCHAR(255),
        department VARCHAR(100),
        role_id INTEGER REFERENCES roles(id),
        last_login TIMESTAMP,
        active BOOLEAN DEFAULT TRUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP
      );
    `);
    
    // Cria a tabela de ausências se não existir
    await client.query(`
      CREATE TABLE IF NOT EXISTS absences (
        id SERIAL PRIMARY KEY,
        collaborator VARCHAR(255) NOT NULL,
        department VARCHAR(255),
        type VARCHAR(50) NOT NULL,
        start_date DATE NOT NULL,
        end_date DATE NOT NULL,
        start_time TIME DEFAULT '00:00:00',
        end_time TIME DEFAULT '23:59:59',
        is_full_day BOOLEAN DEFAULT TRUE,
        reason TEXT,
        user_id INTEGER REFERENCES users(id),
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP,
        source VARCHAR(50) DEFAULT 'app'
      );
    `);
    
    // Verifica se já existem funções (roles) padrão
    const rolesCheck = await client.query('SELECT id FROM roles LIMIT 1');
    if (rolesCheck.rows.length === 0) {
      // Insere funções padrão
      await client.query(`
        INSERT INTO roles (name, description)
        VALUES 
          ('admin', 'Administrador com acesso completo ao sistema'),
          ('user', 'Usuário padrão que gerencia apenas suas próprias ausências')
      `);
      console.log('Funções (roles) padrão criadas');
    }
    
    // Verifica se já existe um usuário administrador
    const adminCheck = await client.query('SELECT id FROM users WHERE username = $1', ['admin']);
    if (adminCheck.rows.length === 0) {
      // Cria senha padrão para o administrador: admin123
      const hashedPassword = await bcrypt.hash('admin123', 10);
      
      // Insere usuário administrador padrão
      await client.query(`
        INSERT INTO users (username, email, password, fullname, role_id)
        VALUES (
          'admin', 
          'admin@example.com', 
          $1, 
          'Administrador do Sistema', 
          (SELECT id FROM roles WHERE name = 'admin')
        )
      `, [hashedPassword]);
      console.log('Usuário administrador padrão criado (admin/admin123)');
    }
    
    console.log('Banco de dados inicializado com sucesso');
  } catch (error) {
    console.error('Erro ao inicializar banco de dados:', error);
  } finally {
    client.release();
  }
}

// Inicializa o banco de dados na inicialização
initializeDatabase();

// Middleware para verificar webhook (api externa)
function validateWebhookKey(req, res, next) {
  const apiKey = req.headers['x-api-key'];
  
  // Em produção, usar uma chave mais segura armazenada em variável de ambiente
  const validApiKey = process.env.WEBHOOK_API_KEY || 'chave_secreta_para_webhooks';
  
  if (!apiKey || apiKey !== validApiKey) {
    return res.status(401).json({ message: 'Não autorizado: Chave de API inválida' });
  }
  
  next();
}

// Endpoint para receber webhooks de sistemas externos
app.post('/api/webhooks/absence', validateWebhookKey, async (req, res) => {
  try {
    const { 
      collaborator, 
      department, 
      type, 
      startDate, 
      endDate, 
      startTime, 
      endTime, 
      isFullDay, 
      reason 
    } = req.body;
    
    // Validar dados obrigatórios
    if (!collaborator || !type || !startDate || !endDate) {
      return res.status(400).json({ 
        message: 'Dados incompletos. Colaborador, tipo, data de início e fim são obrigatórios.' 
      });
    }
    
    // Definir valores padrão para horário
    const useFullDay = isFullDay === undefined ? true : !!isFullDay;
    const defaultStartTime = useFullDay ? '00:00:00' : startTime || '00:00:00';
    const defaultEndTime = useFullDay ? '23:59:59' : endTime || '23:59:59';
    
    // Inserir a ausência no banco de dados
    const result = await pool.query(`
      INSERT INTO absences (
        collaborator,
        department,
        type,
        start_date,
        end_date,
        start_time,
        end_time,
        is_full_day,
        reason,
        source
      )
      VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10)
      RETURNING
        id,
        collaborator,
        department,
        type,
        start_date AS "startDate",
        end_date AS "endDate",
        start_time::TEXT AS "startTime",
        end_time::TEXT AS "endTime",
        is_full_day AS "isFullDay",
        reason,
        created_at AS "createdAt",
        source
    `, [
      collaborator, 
      department, 
      type, 
      startDate, 
      endDate, 
      defaultStartTime, 
      defaultEndTime, 
      useFullDay,
      reason, 
      'webhook'
    ]);
    
    const newAbsence = result.rows[0];
    
    // Enviar e-mail de notificação para administradores
    // Importar o serviço de e-mail
    const emailService = require('./services/emailService');
    
    // Enviar notificação (não aguardamos a conclusão para não atrasar a resposta)
    emailService.sendNewAbsenceNotification(newAbsence, 'API Externa (Webhook)')
      .catch(error => console.error('Falha ao enviar e-mail de notificação do webhook:', error));
    
    res.status(201).json(newAbsence);
  } catch (error) {
    console.error('Erro ao processar webhook:', error);
    res.status(500).json({ message: 'Erro interno ao processar webhook' });
  }
});

// Rota para a página de login
app.get('/login', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'login.html'));
});

// Rota para a página de administração de usuários
app.get('/admin/users', verifyToken, (req, res) => {
  if (!req.user || req.user.role !== 'admin') {
    return res.redirect('/');
  }
  res.sendFile(path.join(__dirname, 'public', 'admin', 'users.html'));
});

// Rota para a página principal
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// Tratamento de erros
app.use((err, req, res, next) => {
  console.error('Erro não tratado:', err);
  res.status(500).json({
    message: 'Erro interno do servidor',
    error: process.env.NODE_ENV === 'production' ? undefined : err.message
  });
});

// Redirecionar todas as outras rotas para a página principal
app.get('*', (req, res) => {
  res.redirect('/');
});

// Iniciar o servidor
app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
  console.log(`Acesse http://localhost:${PORT} no navegador`);
});