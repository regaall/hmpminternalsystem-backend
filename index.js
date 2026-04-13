const express = require('express');
const cors = require('cors');
require('dotenv').config();

const personelRoutes = require('./routes/personel');
const brevetRoutes = require('./routes/brevet');
const authRoutes = require('./routes/auth');
const dataMasterRoutes = require('./routes/dataMaster');
const usersRoutes = require('./routes/users');

const app = express();
app.use(cors());
app.use(express.json());
app.use('/uploads', express.static('uploads'));
app.use('/api/personel', personelRoutes);
app.use('/api/brevet', brevetRoutes);
app.use('/api/auth', authRoutes);
app.use('/api/data-master', dataMasterRoutes);
app.use('/api/users', usersRoutes);


const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));