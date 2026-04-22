const express = require('express');
const router = express.Router();
const pool = require('../db');
const multer = require('multer');
const path = require('path');

// Setup multer untuk upload file
const storage = multer.diskStorage({
  destination: (req, file, cb) => cb(null, 'uploads/'),
  filename: (req, file, cb) => cb(null, Date.now() + path.extname(file.originalname))
});
const upload = multer({ storage });

// GET personel dengan filter brevet
router.get('/search', async (req, res) => {
  try {
    const { brevets } = req.query;
    
    if (!brevets) {
      const result = await pool.query('SELECT * FROM personel ORDER BY id ASC');
      return res.json(result.rows);
    }

    const brevetList = brevets.split(',').map(b => b.trim());
    
    const result = await pool.query(
      `SELECT DISTINCT p.* FROM personel p
       INNER JOIN brevet b ON b.personel_id = p.id
       WHERE b.name ILIKE ANY($1::text[])
       ORDER BY p.id ASC`,
      [brevetList.map(b => `%${b}%`)]
    );
    
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// GET semua personel
router.get('/', async (req, res) => {
  try {
    const result = await pool.query(
      'SELECT * FROM personel ORDER BY TRIM(LOWER(name)) ASC'
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// POST tambah personel
router.post('/', upload.fields([{ name: 'foto' }, { name: 'originalCV' }]), async (req, res) => {
  try {
    const {name, tanggalLahir, noTelp, email, namaCV, lokasi } = req.body;
    const foto = req.files?.foto?.[0]?.filename || null;
    const cvFile = req.files?.originalCV?.[0]?.filename || null;
    const cvName = req.files?.originalCV?.[0]?.originalname || null;

    const result = await pool.query(
      `INSERT INTO personel (name, foto, tanggal_lahir, no_telp, email, nama_cv, original_cv, cv_name, lokasi)
       VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9) RETURNING *`,
      [name, foto, tanggalLahir, noTelp, email, namaCV, cvFile, cvName, lokasi]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// PUT edit personel
router.put('/:id', upload.fields([{ name: 'foto' }, { name: 'originalCV' }]), async (req, res) => {
  try {
    const { id } = req.params;
    const { name, tanggalLahir, noTelp, email, namaCV, lokasi } = req.body;
    const foto = req.files?.foto?.[0]?.filename || req.body.existingFoto || null;
    const cvFile = req.files?.originalCV?.[0]?.filename || req.body.existingCV || null;
    const cvName = req.files?.originalCV?.[0]?.originalname || req.body.existingCVName || null;

    const result = await pool.query(
      `UPDATE personel SET name=$1, foto=$2, tanggal_lahir=$3, no_telp=$4, email=$5,
       nama_cv=$6, original_cv=$7, cv_name=$8, lokasi=$9 WHERE id=$10 RETURNING *`,
      [name, foto, tanggalLahir, noTelp, email, namaCV, cvFile, cvName, lokasi, id]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// DELETE personel
router.delete('/:id', async (req, res) => {
  try {
    await pool.query('DELETE FROM personel WHERE id=$1', [req.params.id]);
    res.json({ message: 'Deleted successfully' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;