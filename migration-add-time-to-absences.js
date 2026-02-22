// migration-add-time-to-absences.js
// Script para adicionar campos de horário à tabela de ausências

const { Pool } = require('pg');
const config = require('./config/config');

const pool = new Pool(config.DB);

async function migrateDatabase() {
  const client = await pool.connect();
  
  try {
    // Iniciar transação
    await client.query('BEGIN');
    
    console.log('Iniciando migração para adicionar suporte a horários nas ausências...');
    
    // Verificar se as colunas já existem para evitar erros
    const checkColumns = await client.query(`
      SELECT column_name 
      FROM information_schema.columns 
      WHERE table_name = 'absences' 
      AND column_name IN ('start_time', 'end_time', 'is_full_day')
    `);
    
    const existingColumns = checkColumns.rows.map(row => row.column_name);
    
    // Adicionar coluna start_time se não existir
    if (!existingColumns.includes('start_time')) {
      console.log('Adicionando coluna start_time...');
      await client.query(`
        ALTER TABLE absences 
        ADD COLUMN start_time TIME DEFAULT '00:00:00'
      `);
    }
    
    // Adicionar coluna end_time se não existir
    if (!existingColumns.includes('end_time')) {
      console.log('Adicionando coluna end_time...');
      await client.query(`
        ALTER TABLE absences 
        ADD COLUMN end_time TIME DEFAULT '23:59:59'
      `);
    }
    
    // Adicionar coluna is_full_day se não existir
    if (!existingColumns.includes('is_full_day')) {
      console.log('Adicionando coluna is_full_day...');
      await client.query(`
        ALTER TABLE absences 
        ADD COLUMN is_full_day BOOLEAN DEFAULT TRUE
      `);
    }
    
    // Configurar valores padrão para registros existentes
    console.log('Atualizando registros existentes...');
    await client.query(`
      UPDATE absences 
      SET 
        start_time = '00:00:00',
        end_time = '23:59:59',
        is_full_day = TRUE
      WHERE
        start_time IS NULL OR end_time IS NULL
    `);
    
    // Commit
    await client.query('COMMIT');
    console.log('Migração concluída com sucesso!');
    
  } catch (error) {
    await client.query('ROLLBACK');
    console.error('Erro durante a migração:', error);
    throw error;
  } finally {
    client.release();
  }
}

// Executar migração
migrateDatabase()
  .then(() => process.exit(0))
  .catch(err => {
    console.error('Falha na migração:', err);
    process.exit(1);
  });
