const express = require('express');
const authMiddleware = require('../middleware/auth-middleware');
const router = express.Router();

const { getCreateUserDetails, createClub, getAllClubs, getMyClubs, searchMember, addMember, removeMember, getClubById, editClubDetails} = require('../controllers/club-controller');

router.route('/get-create-user-details').get(authMiddleware, getCreateUserDetails);
router.route('/create-club').post(authMiddleware, createClub);
router.route('/get-all-clubs').get(authMiddleware, getAllClubs);
router.route('/get-my-clubs').get(authMiddleware, getMyClubs);
router.route("/search-member").post(authMiddleware, searchMember);
router.route("/add-member").post(authMiddleware, addMember);
router.route("/remove-member").post(authMiddleware, removeMember);
router.route("/get-club-by-id/:clubId").get(authMiddleware, getClubById);
router.route("/edit-club-details").post(authMiddleware, editClubDetails);    

module.exports = router;