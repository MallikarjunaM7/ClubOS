const express = require('express');
const router = express.Router();
const authMiddleware = require('../middleware/auth-middleware');
const { addEvent, getUpcomingEvents, getAllEventsByClub, registerForEvent, checkForMemberOrCreator, getRegisteredStudentsForEvent } = require('../controllers/event-controller');

router.route('/add-event').post(authMiddleware, addEvent);
router.route('/get-all-upcoming-events').post( authMiddleware ,getUpcomingEvents);
router.route('/get-all-events-by-club').post(authMiddleware, getAllEventsByClub);
router.route('/register-for-event').post(authMiddleware, registerForEvent);
router.route('/check-if-member-or-creator-and-get-registered-members').post(authMiddleware, checkForMemberOrCreator);
router.route('/get-registered-students-for-event').post(authMiddleware, getRegisteredStudentsForEvent);
module.exports = router;