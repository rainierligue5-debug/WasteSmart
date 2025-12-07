const express = require('express');
const Pickup = require('../models/Pickup');

const router = express.Router();

// Create request
router.post('/request', async (req, res) => {
  try {
    const request = await Pickup.create(req.body);

    res.json({
      success: true,
      message: "Pickup Request Submitted",
      data: request
    });

  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

// Get all requests for a customer
router.get('/requests/:customerId', async (req, res) => {
  try {
    const requests = await Pickup.find({ customerId: req.params.customerId });

    res.json({ success: true, data: requests });

  } catch (err) {
    res.status(500).json({ success: false, error: err.message });
  }
});

module.exports = router;
