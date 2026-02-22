// users-import.js
const fs = require('fs');
const csv = require('csv-parser');
const bcrypt = require('bcrypt');
const { Pool } = require('pg');
const config = require('./config/config');

const pool = new Pool(config.DB);

// Array para armazenar os usuários do CSV
const users = [];

// Ler o arquivo CSV
fs.createReadStream('usuarios.csv')
  .pipe(csv())
  .on('data', (row) => {
    users.push(row);
  })
  .on('end', async () => {
    console.log(`${users.length} usuários encontrados no CSV. Iniciando importação...`);
    
    // Inserir os usuários no banco de dados
    for (const user of users) {
      try {
        // Hash da senha
        const hashedPassword = await bcrypt.hash(user.password, 10);
        
        // Determinar o ID do papel (role)
        const roleQuery = await pool.query('SELECT id FROM roles WHERE name = $1', [user.role || 'user']);
        const roleId = roleQuery.rows[0]?.id;
        
        if (!roleId) {
          console.warn(`Papel "${user.role}" não encontrado para o usuário ${user.username}. Usando o papel "user".`);
          const defaultRoleQuery = await pool.query('SELECT id FROM roles WHERE name = $1', ['user']);
          roleId = defaultRoleQuery.rows[0]?.id;
        }
        
        // Inserir o usuário
        const result = await pool.query(`
          INSERT INTO users (username, email, password, fullname, department, role_id, active)
          VALUES ($1, $2, $3, $4, $5, $6, $7)
          ON CONFLICT (username) DO NOTHING
          RETURNING id
        `, [
          user.username,
          user.email,
          hashedPassword,
          user.fullname,
          user.department,
          roleId,
          user.active === 'false' ? false : true
        ]);
        
        if (result.rows.length > 0) {
          console.log(`Usuário "${user.username}" importado com sucesso.`);
        } else {
          console.log(`Usuário "${user.username}" já existe, ignorando.`);
        }
      } catch (err) {
        console.error(`Erro ao importar usuário "${user.username}":`, err);
      }
    }
    
    console.log('Importação concluída.');
    process.exit(0);
  });