const express = require('express');
const router = express.Router();
const pool = require('../db');

// ===== MASTER BREVET =====

// GET semua master brevet
router.get('/brevet', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM master_brevet ORDER BY id ASC');
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST tambah master brevet
router.post('/brevet', async (req, res) => {
  try {
    const { nama_brevet, issued_by } = req.body;
    const result = await pool.query(
      'INSERT INTO master_brevet (nama_brevet, issued_by) VALUES ($1, $2) RETURNING *',
      [nama_brevet, issued_by]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// PUT edit master brevet
router.put('/brevet/:id', async (req, res) => {
  try {
    const { nama_brevet, issued_by } = req.body;
    const result = await pool.query(
      'UPDATE master_brevet SET nama_brevet=$1, issued_by=$2 WHERE id=$3 RETURNING *',
      [nama_brevet, issued_by, req.params.id]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// DELETE master brevet
router.delete('/brevet/:id', async (req, res) => {
  try {
    await pool.query('DELETE FROM master_brevet WHERE id=$1', [req.params.id]);
    res.json({ message: 'Deleted' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ===== MASTER OFFICE =====

// GET semua master office
router.get('/office', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT * FROM master_office ORDER BY 
       CASE WHEN location = 'Pusat' THEN 0 ELSE 1 END, 
       location ASC`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST tambah master office
router.post('/office', async (req, res) => {
  try {
    const { location, latitude, longitude, address } = req.body;
    const result = await pool.query(
      'INSERT INTO master_office (location, latitude, longitude, address) VALUES ($1, $2, $3, $4) RETURNING *',
      [location, latitude, longitude, address]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// PUT edit master office
router.put('/office/:id', async (req, res) => {
  try {
    const { location, latitude, longitude, address } = req.body;
    const result = await pool.query(
      'UPDATE master_office SET location=$1, latitude=$2, longitude=$3, address=$4 WHERE id=$5 RETURNING *',
      [location, latitude, longitude, address, req.params.id]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// DELETE master office
router.delete('/office/:id', async (req, res) => {
  try {
    await pool.query('DELETE FROM master_office WHERE id=$1', [req.params.id]);
    res.json({ message: 'Deleted' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;