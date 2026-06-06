const mysql = require('mysql2');

const db = mysql.createPool({
  host: 'localhost',
  user: 'root',
  password: 'NewPassword123',
  database: 'blog_app'
});

module.exports = db.promise();