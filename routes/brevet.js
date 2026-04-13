const express = require('express');
const router = express.Router();
const pool = require('../db');
const multer = require('multer');
const path = require('path');
const storage = multer.diskStorage({
  destination: (req, file, cb) => cb(null, 'uploads/'),
  filename: (req, file, cb) => cb(null, Date.now() + path.extname(file.originalname))
});
const upload = multer({ storage });

// GET semua brevet dengan data personel
router.get('/all', async (req, res) => {
  try {
    const { status, name } = req.query;
    let query = `SELECT b.*, p.name as personel_name, p.lokasi, p.no_telp FROM brevet b JOIN personel p ON b.personel_id = p.id WHERE 1=1 `;
    const params = [];
    if (name) {
      params.push(`%${name}%`);
      query += `AND b.name ILIKE $${params.length}`;
    }
    query += ' ORDER BY p.name ASC, b.name ASC';
    const result = await pool.query(query, params);
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// GET suggestions nama brevet
router.get('/suggestions', async (req, res) => {
  try {
    const { q } = req.query;
    const result = await pool.query(
      `SELECT DISTINCT name FROM brevet WHERE name ILIKE $1 LIMIT 10`,
      [`%${q}%`]
    );
    res.json(result.rows.map(r => r.name));
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// GET semua nama brevet unik
router.get('/all-names', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT DISTINCT name FROM brevet ORDER BY name ASC'
    );
    res.json(result.rows.map(r => r.name));
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// GET brevet by personel_id
router.get('/:personelId', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT * FROM brevet WHERE personel_id = $1 ORDER BY id ASC',
      [req.params.personelId]
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST tambah brevet
router.post('/', upload.single('file'), async (req, res) => {
  try {
    const { personelId, name, startDate, expiryDate } = req.body;
    const file = req.file?.filename || null;
    const result = await pool.query(
      `INSERT INTO brevet (personel_id, name, start_date, expiry_date, file) VALUES ($1, $2, $3, $4, $5) RETURNING *`,
      [personelId, name, startDate, expiryDate, file]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// DELETE brevet
router.delete('/:id', async (req, res) => {
  try {
    await pool.query('DELETE FROM brevet WHERE id = $1', [req.params.id]);
    res.json({ message: 'Deleted' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// PUT edit brevet
router.put('/:id', upload.single('file'), async (req, res) => {
  try {
    const { id } = req.params;
    const { name, startDate, expiryDate } = req.body;
    const file = req.file?.filename || req.body.existingFile || null;
    const result = await pool.query(
      `UPDATE brevet SET name=$1, start_date=$2, expiry_date=$3, file=$4 WHERE id=$5 RETURNING *`,
      [name, startDate, expiryDate, file, id]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;