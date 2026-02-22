// config/config.js
const parseBoolean = (value, defaultValue = false) => {
  if (typeof value === 'undefined') return defaultValue;
  return String(value).toLowerCase() === 'true';
};

const hasDatabaseUrl = Boolean(process.env.DATABASE_URL);
const useDbSsl = parseBoolean(process.env.DB_SSL, false);

const dbConfig = hasDatabaseUrl
  ? {
      connectionString: process.env.DATABASE_URL,
      ssl: useDbSsl
        ? {
            rejectUnauthorized: parseBoolean(process.env.DB_SSL_REJECT_UNAUTHORIZED, false)
          }
        : false
    }
  : {
      host: process.env.DB_HOST || 'postgres',
      port: process.env.DB_PORT || 5432,
      database: process.env.DB_NAME || 'calendario_ausencias',
      user: process.env.DB_USER || 'postgres',
      password: process.env.DB_PASSWORD || ''
    };

module.exports = {
  JWT_SECRET: process.env.JWT_SECRET || 'change-me-in-production',
  JWT_EXPIRES_IN: process.env.JWT_EXPIRES_IN || '24h',
  DB: dbConfig,
  PORT: process.env.PORT || 3001,
  APP_URL: process.env.APP_URL || 'https://calendario.ygom.net.br',
  SMTP: {
    host: process.env.SMTP_HOST || 'smtp.gmail.com',
    port: process.env.SMTP_PORT || 587,
    secure: parseBoolean(process.env.SMTP_SECURE, false),
    auth: {
      user: process.env.SMTP_USER || '',
      pass: process.env.SMTP_PASS || ''
    },
    from: process.env.SMTP_FROM || 'Calendario de Ausencias <noreply@example.com>'
  }
};

