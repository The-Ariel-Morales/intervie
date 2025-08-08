const express = require('express');
const { Pool } = require('pg');

const app = express();
const port = 3000;

// PostgreSQL client setup
const pool = new Pool({
  user: process.env.POSTGRES_USER,
  host: process.env.POSTGRES_HOST, // This will be the service name in Docker Compose
  database: process.env.POSTGRES_DB,
  password: process.env.POSTGRES_PASSWORD,
  port: 5432,
});

app.get('/', async (req, res) => {
  try {
    const client = await pool.connect();
    const result = await client.query('SELECT NOW()');
    const time = result.rows[0].now;
    client.release();
    res.send(`<h1>Hello from the App!</h1><p>Connected to PostgreSQL. DB time is: ${time}</p>`);
  } catch (err) {
    console.error(err);
    res.status(500).send('<h1>Error connecting to the database</h1>');
  }
});

app.listen(port, () => {
  console.log(`App listening at http://localhost:${port}`);
});

