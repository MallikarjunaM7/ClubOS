const mongoose = require('mongoose');

const memberSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: "User" },
  role: { type: String, default: "Member" } // e.g., President, Member, etc.
});

const clubSchema = new mongoose.Schema({
  clubname: {
    type: String,
    required: true,
  },
  description: {
    type: String,
  },
  category: {
    type: String,
    enum: ['Adventure', 'Acting', 'Dance', 'Technical'], // typo fixed from "Techincal"
  },
  creatorId: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
    required: true,
  },
  createdAt: {
    type: Date,
    default: Date.now,
  },
  members: [memberSchema],
  events: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Event'
  }],
});

module.exports = mongoose.model('Club', clubSchema);
