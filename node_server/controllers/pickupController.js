const Pickup = require('../models/Pickup');

exports.createPickup = async (req, res) => {
  try {
    const { userId, address, wasteType } = req.body;

    const newPickup = await Pickup.create({
      userId,
      address,
      wasteType,
      status: "Pending"
    });

    res.json({ msg: "Pickup request created", request: newPickup });

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};


exports.getUserPickups = async (req, res) => {
  try {
    const result = await Pickup.find({ userId: req.params.userId });
    res.json(result);

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};
