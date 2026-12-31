// controllers/absences.js
const { Pool } = require('pg');
const { DB } = require('../config/config');
const emailService = require('../services/emailService');

// Conexão com o banco de dados
const pool = new Pool(DB);

/**
 * Obter todas as ausências
 * - Administrador: vê todas
 * - Usuário comum: vê apenas as próprias
 */
const getAllAbsences = async (req, res) => {
  try {
    const query = `
      SELECT
        a.id,
        a.collaborator,
        a.department,
        a.type,
        a.start_date AS "startDate",
        a.end_date AS "endDate",
        to_char(a.start_time, 'HH24:MI:SS') AS "startTime",
        to_char(a.end_time, 'HH24:MI:SS') AS "endTime",
        a.is_full_day AS "isFullDay",
        a.reason,
        a.created_at AS "createdAt",
        a.updated_at AS "updatedAt",
        a.source,
        a.user_id AS "userId",
        CASE WHEN u.deleted_at IS NOT NULL THEN 'Conta excluída' ELSE u.username END AS "createdBy"
      FROM absences a
      LEFT JOIN users u ON a.user_id = u.id
      ORDER BY a.start_date DESC, a.start_time ASC
    `;
    
    const result = await pool.query(query);
    res.json(result.rows);
  } catch (error) {
    console.error('Erro ao buscar ausências:', error);
    res.status(500).json({ message: 'Erro ao buscar ausências' });
  }
};

/**
 * Obter uma ausência específica por ID
 */
const getAbsenceById = async (req, res) => {
  const id = parseInt(req.params.id);
  try {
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
        CASE WHEN u.deleted_at IS NOT NULL THEN 'Conta excluída' ELSE u.username END AS "createdBy"
      FROM absences a
      LEFT JOIN users u ON a.user_id = u.id
      WHERE a.id = $1
    `;
    
    const result = await pool.query(query, [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({ message: 'Ausência não encontrada' });
    }
    
    const absence = result.rows[0];
    
    // Verificar permissão: apenas admin ou dono pode ver
    if (req.user.role !== 'admin' && absence.userId !== req.user.id) {
      return res.status(403).json({ message: 'Acesso negado' });
    }
    
    res.json(absence);
  } catch (error) {
    console.error('Erro ao buscar ausência:', error);
    res.status(500).json({ message: 'Erro ao buscar ausência' });
  }
};

/**
 * Criar nova ausência
 */
const createAbsence = async (req, res) => {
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
  if (!collaborator || !department || !type || !startDate || !endDate) {
    return res.status(400).json({ 
      message: 'Dados incompletos. Colaborador, departamento, tipo, data de início e fim são obrigatórios.' 
    });
  }
  
  try {
    // Definir valores padrão para horário
    const useFullDay = isFullDay === undefined ? true : !!isFullDay;
    const defaultStartTime = useFullDay ? '00:00:00' : startTime || '00:00:00';
    const defaultEndTime = useFullDay ? '23:59:59' : endTime || '23:59:59';
    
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
        source,
        user_id
      )
      VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11)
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
        source,
        user_id AS "userId"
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
      'app', 
      req.user.id
    ]);
    
    const newAbsence = result.rows[0];
    
    // Enviar e-mail de notificação para administradores
    // Fazemos isso de forma assíncrona para não atrasar a resposta ao cliente
    emailService.sendNewAbsenceNotification(newAbsence, req.user.username)
      .catch(error => console.error('Falha ao enviar e-mail de notificação:', error));
    
    res.status(201).json(newAbsence);
  } catch (error) {
    console.error('Erro ao criar ausência:', error);
    res.status(500).json({ message: 'Erro ao criar ausência' });
  }
};

/**
 * Atualizar ausência existente
 */
const updateAbsence = async (req, res) => {
  const id = parseInt(req.params.id);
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
  
  // Verificar se a ausência existe e se o usuário tem permissão
  try {
    const absenceCheck = await pool.query(
      'SELECT id, user_id FROM absences WHERE id = $1',
      [id]
    );
    
    if (absenceCheck.rows.length === 0) {
      return res.status(404).json({ message: 'Ausência não encontrada' });
    }
    
    // Verificar permissão: apenas admin ou dono pode atualizar
    if (req.user.role !== 'admin' && absenceCheck.rows[0].user_id !== req.user.id) {
      return res.status(403).json({ message: 'Acesso negado' });
    }
    
    // Definir valores padrão para horário
    const useFullDay = isFullDay === undefined ? true : !!isFullDay;
    const defaultStartTime = useFullDay ? '00:00:00' : startTime || '00:00:00';
    const defaultEndTime = useFullDay ? '23:59:59' : endTime || '23:59:59';
    
    const result = await pool.query(`
      UPDATE absences
      SET
        collaborator = $1,
        department = $2,
        type = $3,
        start_date = $4,
        end_date = $5,
        start_time = $6,
        end_time = $7,
        is_full_day = $8,
        reason = $9,
        updated_at = CURRENT_TIMESTAMP
      WHERE id = $10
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
        updated_at AS "updatedAt",
        source,
        user_id AS "userId"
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
      id
    ]);
    
    res.json(result.rows[0]);
  } catch (error) {
    console.error('Erro ao atualizar ausência:', error);
    res.status(500).json({ message: 'Erro ao atualizar ausência' });
  }
};
/**
 * Remover uma ausência
 */
const deleteAbsence = async (req, res) => {
  const id = parseInt(req.params.id);
  
  try {
    // Verificar se a ausência existe e se o usuário tem permissão
    const absenceCheck = await pool.query(
      'SELECT id, user_id FROM absences WHERE id = $1',
      [id]
    );
    
    if (absenceCheck.rows.length === 0) {
      return res.status(404).json({ message: 'Ausência não encontrada' });
    }
    
    // Verificar permissão: apenas admin ou dono pode remover
    if (req.user.role !== 'admin' && absenceCheck.rows[0].user_id !== req.user.id) {
      return res.status(403).json({ message: 'Acesso negado' });
    }
    
    await pool.query('DELETE FROM absences WHERE id = $1', [id]);
    
    res.json({ message: 'Ausência removida com sucesso' });
  } catch (error) {
    console.error('Erro ao remover ausência:', error);
    res.status(500).json({ message: 'Erro ao remover ausência' });
  }
};

module.exports = {
  getAllAbsences,
  getAbsenceById,
  createAbsence,
  updateAbsence,
  deleteAbsence
};
