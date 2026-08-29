const mongoose = require('mongoose');

const userScema = new mongoose.Schema({
  username: {
    type: String,
    required: true,
    unique: true,
  },
  email: {
    type: String,
    required: true,
    unique: true,
  },
  password: { 
    type: String,
    required: true,
    },
  department: {
    type: String,
    required: true,
    default: "Not Specified",
  },
  year: {
    type: String,
    required: true,
    default: "Not Specified",
  },
  usn: {
    type: String,
    required: true,
    default: "Not Specified",
  },  
  phone: {
    type: String,
    required: true,
    default: "Not Specified",
  },
  gender: {
    type: String,
    required: true,
    default: "Not Specified",
  },
  imageUrl: {
    type: String,
  },
  clubs: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Club'
  }],
  memberOfClubs: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Club'
  }],
  registeredEvents: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Event'
  }],
});

const User = mongoose.model('User', userScema);
module.exports = User;