const express = require('express');
const cors = require('cors');

const app = express();

app.use(cors());
app.use(express.json());

app.use('/api/users', require('./routes/users'));
app.use('/api/posts', require('./routes/posts'));

app.get('/', (req, res) => {
  res.send('Blog App API is running!');
});

app.listen(3000, () => {
  console.log('Server running on http://localhost:3000');
});