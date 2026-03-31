/**
 * Conexión MySQL para WAMP / PHPMyAdmin
 * Requiere: npm install mysql2
 */
const mysql = require('mysql2/promise');

const dbConfig = {
  host: process.env.DB_HOST || '127.0.0.1',
  port: process.env.DB_PORT || 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'tienda_productos',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0,
  charset: 'utf8mb4'
};

let pool = null;

function getPool() {
  if (!pool) {
    pool = mysql.createPool(dbConfig);
  }
  return pool;
}

async function query(sql, params = []) {
  const connection = getPool();
  const [rows] = await connection.execute(sql, params);
  return rows;
}

async function testConnection() {
  try {
    const conn = getPool();
    await conn.getConnection();
    console.log('✓ Conexión MySQL correcta (tienda_productos)');
    return true;
  } catch (err) {
    console.error('✗ Error conectando a MySQL:', err.message);
    return false;
  }
}

module.exports = {
  getPool,
  query,
  testConnection,
  dbConfig
};
