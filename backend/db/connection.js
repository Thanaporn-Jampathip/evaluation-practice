const mysql = require('mysql2/promise')
require('dotenv').config();

const pool = mysql.createPool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    port: process.env.DB_PORT,
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0,
    charset: 'utf8mb4'
})


// Test connection
const testConnection = async() => {
    try{
        const connection = await pool.getConnection();
        console.log('connected');
        connection.release();
    }
    catch(error){
        console.error('connection failed');
        process.exit(1);
    }
}


module.exports = {pool ,testConnection};