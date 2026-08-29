const mongoose = require('mongoose');

const eventSchema = new mongoose.Schema({
  club: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Club',
    required: true,
  },
  eventname: {
    type: String,
    required: true,
    trim: true,
  },
    eventdescription: {
    type: String,
    required: true,
    trim: true,
    },

    eventcategory: {
    type: String,
    required: true,
    trim: true,
  },
    datetime: {
    type: Date,
    required: true,
    },
    eventvenue: {
    type: String,
    required: true,
    trim: true,
  },
    contactmember: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',

    },
    registeredmembers: [{
    type: mongoose.Schema.Types.ObjectId,
    ref: 'User',
  }],
});

const Event = mongoose.model('Event', eventSchema);
module.exports = Event;