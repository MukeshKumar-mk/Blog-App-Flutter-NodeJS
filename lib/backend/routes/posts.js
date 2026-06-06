const express = require('express');
const router = express.Router();
const db = require('../db');

router.get('/', async (req, res) => {
  const [rows] = await db.query('SELECT * FROM posts');
  res.json(rows);
});

router.post('/', async (req, res) => {
  const { title, content, author } = req.body;

  const [result] = await db.query(
    'INSERT INTO posts (title, content, author) VALUES (?, ?, ?)',
    [title, content, author]
  );

  res.json({
    message: 'Post created successfully',
    id: result.insertId
  });
});

router.put('/:id', async (req, res) => {
  const { title, content, author } = req.body;

  await db.query(
    'UPDATE posts SET title=?, content=?, author=? WHERE id=?',
    [title, content, author, req.params.id]
  );

  res.json({ message: 'Post updated successfully' });
});

router.delete('/:id', async (req, res) => {
  await db.query(
    'DELETE FROM posts WHERE id=?',
    [req.params.id]
  );

  res.json({ message: 'Post deleted successfully' });
});

module.exports = router;