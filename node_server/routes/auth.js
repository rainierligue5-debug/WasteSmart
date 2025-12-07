const express = require('express');
const bcrypt = require('bcryptjs');
const { v4: uuidv4 } = require('uuid');
const User = require('../models/user');

const router = express.Router();

// REGISTER
router.post('/register', async (req, res) => {
  try {
    const { fullName, email, password } = req.body;

    const exists = await User.findOne({ email });
    if (exists)
      return res.status(400).json({ success: false, message: "Email already used" });

    const hashedPass = await bcrypt.hash(password, 10);
    const customerId = uuidv4();

    const newUser = await User.create({
      fullName,
      email,
      password: hashedPass,
      customerId
    });

    res.json({
      success: true,
      message: "Registered successfully",
      customerId: newUser.customerId
    });

  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

// LOGIN
router.post('/login', async (req, res) => {
  try {
    const { email, password } = req.body;

    const user = await User.findOne({ email });
    if (!user)
      return res.status(400).json({ success: false, message: "Invalid email" });

    const match = await bcrypt.compare(password, user.password);
    if (!match)
      return res.status(400).json({ success: false, message: "Wrong password" });

    res.json({
      success: true,
      message: "Login successful",
      customerId: user.customerId,
      fullName: user.fullName
    });

  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

