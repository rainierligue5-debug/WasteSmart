const mongoose = require("mongoose");

const pickupSchema = new mongoose.Schema({
  customerId: { type: String, required: true },

  typeOfWaste: {
    type: String,
    enum: ["recyclables", "non-recyclables", "hazardous", "organic"],
    required: true,
  },

  quantity: { type: Number, required: true },
  pickupAddress: { type: String, required: true },

  preferredDate: { type: Date, required: true },
  preferredTime: { type: String, required: true },

  notes: { type: String, default: "" },
  status: { type: String, default: "requested" },

}, { timestamps: true });

module.exports = mongoose.model("Pickup", pickupSchema);
