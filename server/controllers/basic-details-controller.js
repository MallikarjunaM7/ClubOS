const User = require('../models/user-model');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');

const updateBasicDetails = async(req, res) => {
    const { department, year, usn, phone, gender, email, imageUrl } = req.body;
    console.log("Updating basic details for:", email);
    console.log("Department:", department);
    console.log("Year:", year);
    console.log("USN:", usn);
    console.log("Phone:", phone);
    console.log("gender:", gender);
    try {
        const user = await User.findOneAndUpdate(
            { email: email },
            { department, year, usn, phone, gender, imageUrl },
            {new: true}
        );

        if (!user) {
            return res.status(404).json({ message: "User not found", success: false });
        }
        const updatedUser =  await user.save();
        
        const token = jwt.sign({ userId: user._id, email: user.email }, process.env.JWT_SECRET_KEY, { expiresIn: '1d' });
        console.log("Token generated successfully:", updatedUser);
        const userWithToken = {
            ...updatedUser.toObject(),
            token
        };
        console.log("User details updated successfully:", user);
        res.status(200).json({ message: "Details updated successfully", success: true, user: userWithToken });
    } catch (error) {
        console.error("Error updating details:", error);
        res.status(500).json({ message: "Internal server error", success: false });
    }
}

module.exports = { updateBasicDetails };