const express = require('express');
const router = express.Router();
const db = require('../db');

router.get('/', async (req, res) => {
  const [rows] = await db.query('SELECT * FROM users');
  res.json(rows);
});

router.post('/', async (req, res) => {
  const { name, email, password } = req.body;

  const [result] = await db.query(
    'INSERT INTO users (name, email, password) VALUES (?, ?, ?)',
    [name, email, password]
  );

  res.json({
    message: 'User created successfully',
    id: result.insertId
  });
});

router.put('/:id', async (req, res) => {
  const { name, email, password } = req.body;

  await db.query(
    'UPDATE users SET name=?, email=?, password=? WHERE id=?',
    [name, email, password, req.params.id]
  );

  res.json({ message: 'User updated successfully' });
});

router.delete('/:id', async (req, res) => {
  await db.query(
    'DELETE FROM users WHERE id=?',
    [req.params.id]
  );

  res.json({ message: 'User deleted successfully' });
});

module.exports = router;