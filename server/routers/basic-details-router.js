const express = require('express');
const router = express.Router();

const {updateBasicDetails} = require("../controllers/basic-details-controller");

router.route('/update-basic-details').post(updateBasicDetails);

module.exports = router;