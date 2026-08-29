const express = require('express');
const router = express.Router();
const {register, generateOtp, verifyOtp, login} = require('../controllers/auth-controller');

router.route('/register').post(register);
router.route('/generate-otp').post(generateOtp);
router.route('/verify-otp').post(verifyOtp);
router.route('/login').post(login);

module.exports = router;