// services/emailService.js - ServiÃ§o de envio de e-mails
const nodemailer = require('nodemailer');
const config = require('../config/config');
const { Pool } = require('pg');

// ConexÃ£o com o banco de dados
const pool = new Pool(config.DB);
const appUrl = config.APP_URL || 'https://calendario.ygom.net.br';

// Criar transporter do nodemailer com as configuraÃ§Ãµes SMTP
const transporter = nodemailer.createTransport({
  host: config.SMTP.host,
  port: config.SMTP.port,
  secure: config.SMTP.secure,
  auth: config.SMTP.auth
});

// FunÃ§Ã£o para obter todos os usuÃ¡rios administradores
async function getAdminUsers() {
  try {
    const query = `
      SELECT u.email, u.fullname, u.username 
      FROM users u 
      JOIN roles r ON u.role_id = r.id 
      WHERE r.name = 'admin' AND u.active = true
    `;
    
    const result = await pool.query(query);
    return result.rows;
  } catch (error) {
    console.error('Erro ao buscar administradores:', error);
    return [];
  }
}

// FunÃ§Ã£o para formatar a data no padrÃ£o brasileiro (DD/MM/YYYY)
function formatDate(dateString) {
  const date = new Date(dateString);
  return date.toLocaleDateString('pt-BR');
}

// FunÃ§Ã£o para formatar o horÃ¡rio (HH:MM)
function formatTime(timeString) {
  if (!timeString) return '';
  
  // Se jÃ¡ estiver no formato 'HH:MM:SS', extrair apenas 'HH:MM'
  if (timeString.includes(':')) {
    return timeString.substring(0, 5);
  }
  
  return timeString;
}

// FunÃ§Ã£o para mapear o tipo de ausÃªncia para texto legÃ­vel
function getAbsenceTypeText(type) {
  const types = {
    'vacation': 'FÃ©rias',
    'sick': 'LicenÃ§a MÃ©dica',
    'personal': 'Folga Pessoal',
    'external': 'ReuniÃ£o Externa / Viagem'
  };
  
  return types[type] || type;
}

// FunÃ§Ã£o para formatar o perÃ­odo da ausÃªncia com consideraÃ§Ã£o de horÃ¡rio
function formatPeriod(absence) {
  // Se for ausÃªncia de dia inteiro ou nÃ£o tiver informaÃ§Ã£o de horÃ¡rio
  if (absence.isFullDay) {
    return `${formatDate(absence.startDate)} a ${formatDate(absence.endDate)}`;
  }
  
  // Se for mesmo dia
  if (absence.startDate === absence.endDate) {
    return `${formatDate(absence.startDate)} das ${formatTime(absence.startTime)} Ã s ${formatTime(absence.endTime)}`;
  }
  
  // Se forem dias diferentes com horÃ¡rios especÃ­ficos
  return `${formatDate(absence.startDate)} Ã s ${formatTime(absence.startTime)} atÃ© ${formatDate(absence.endDate)} Ã s ${formatTime(absence.endTime)}`;
}

// FunÃ§Ã£o para enviar e-mail sobre nova ausÃªncia
async function sendNewAbsenceNotification(absence, creator) {
  try {
    // Verificar se as configuraÃ§Ãµes SMTP estÃ£o definidas
    if (!config.SMTP || !config.SMTP.auth || !config.SMTP.auth.user) {
      console.log('ConfiguraÃ§Ãµes SMTP nÃ£o encontradas. E-mail nÃ£o enviado.');
      return null;
    }

    // Buscar todos os administradores
    const admins = await getAdminUsers();
    
    if (admins.length === 0) {
      console.log('Nenhum administrador encontrado para enviar notificaÃ§Ã£o');
      return null;
    }
    
    // EndereÃ§os de e-mail dos administradores
    const adminEmails = admins.map(admin => admin.email);
    
    // Obter texto do perÃ­odo formatado
    const periodText = formatPeriod(absence);
    
    // Badge para tipo de perÃ­odo (dia inteiro ou parcial)
    const periodBadge = absence.isFullDay
      ? '<span style="background-color: #f0ad4e; color: white; padding: 2px 8px; border-radius: 10px; font-size: 12px; margin-left: 5px;">Dia inteiro</span>'
      : '<span style="background-color: #5bc0de; color: white; padding: 2px 8px; border-radius: 10px; font-size: 12px; margin-left: 5px;">PerÃ­odo parcial</span>';
    
    // Montar o conteÃºdo do e-mail
    const mailOptions = {
      from: config.SMTP.from,
      to: adminEmails.join(', '),
      subject: 'Nova AusÃªncia Registrada - CalendÃ¡rio de AusÃªncias',
      html: `
        <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
          <h2 style="color: #3498db;">Nova AusÃªncia Registrada</h2>
          <p>Uma nova ausÃªncia foi registrada no sistema:</p>
          
          <div style="background-color: #f8f9fa; padding: 15px; border-radius: 5px; margin: 20px 0;">
            <p><strong>Colaborador:</strong> ${absence.collaborator}</p>
            <p><strong>Departamento:</strong> ${absence.department || 'NÃ£o informado'}</p>
            <p><strong>Tipo de AusÃªncia:</strong> ${getAbsenceTypeText(absence.type)}</p>
            <p><strong>PerÃ­odo:</strong> ${periodText} ${periodBadge}</p>
            <p><strong>Justificativa:</strong> ${absence.reason || 'NÃ£o informada'}</p>
            <p><strong>Registrado por:</strong> ${creator || 'Sistema'}</p>
          </div>
          
          <p>Para mais detalhes, acesse o <a href="${appUrl}" style="color: #3498db;">CalendÃ¡rio de AusÃªncias</a>.</p>
          
          <p style="font-size: 12px; color: #777; margin-top: 30px;">
            Este Ã© um e-mail automÃ¡tico, por favor nÃ£o responda.
          </p>
        </div>
      `
    };
    
    // Enviar e-mail
    const info = await transporter.sendMail(mailOptions);
    console.log('E-mail de notificaÃ§Ã£o enviado:', info.messageId);
    
    return info;
  } catch (error) {
    console.error('Erro ao enviar e-mail de notificaÃ§Ã£o:', error);
    // NÃ£o interromper o fluxo principal se falhar o envio de e-mail
    return null;
  }
}

module.exports = {
  sendNewAbsenceNotification
};


