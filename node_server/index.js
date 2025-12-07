require('dotenv').config();
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');

const authRoutes = require('./routes/auth');
const pickupRoutes = require('./routes/pickup');

const app = express();

app.use(cors());
app.use(express.json());

// Connect MongoDB
mongoose.connect(process.env.MONGO_URI)
  .then(() => console.log("MongoDB Connected"))
  .catch(err => console.log(err));

// Routes
app.use('/auth', authRoutes);
app.use('/pickup', pickupRoutes);

app.listen(3000, () => {
  console.log('Server is running on port 3000');
});

