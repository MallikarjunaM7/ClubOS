const bcrypt = require('bcryptjs');
const User = require('../models/user-model');
const Otps = require('../models/otp-model');
const jwt = require('jsonwebtoken');
const nodemailer = require('nodemailer');

const register = async(req, res) => {
  
	const {username, email, password} = req.body;

	if (!username || !email || !password) {
		return res.status(400).json({ error: 'All fields are required' });
	}
	
	try {
		console.log('Registering user:', username, email);
		const user = await User.findOne({ email });
		console.log('User found:', user);
		if (user) {
			return res.status(400).json({ message: 'User already exists', success: false });
		}
		const hashedPassword = bcrypt.hashSync(password, 10);
		const newUser = new User({
			username,
			email,
			password: hashedPassword,
		});
		newUser.save();
		return res.status(201).json({ message: 'User registered successfully', success: true });

	} catch (error) {
		return res.status(500).json({ message: 'Server error' });
	}
}

const sendEmail = (username, email, otp) => {
	// Implementation for sending email with OTP
	

	let transporter = nodemailer.createTransport({
	service: 'gmail',
	auth: {
		user: process.env.MY_EMAIL,
		pass: process.env.MY_PASSWORD
	}
	});

	let mailOptions = {
	from: process.env.MY_EMAIL,
	to: email,
	subject: "🔐 Your Club OS OTP Code – Verify Your Email",
	text: `Hello ${username},

			Thank you for registering with **Club OS**!

			Your One-Time Password (OTP) for email verification is:

			🔑 ${otp}
 
			Please do not share this code with anyone.

			Welcome to the Club OS community! 🚀

			Best regards,  
			Team Club OS  
			`
	};

	transporter.sendMail(mailOptions, function(error, info){
	if (error) {
		console.log(error);
	} else {
		console.log('Email sent: ' + info.response);
	}
	});
	}

const generateOtp = async (req, res) => {
	// Implementation for generating OTP
	let username, hashedPassword, email = req.body.email, resend = req.body.resend || false;
	const otp = Math.floor(1000 + Math.random() * 9000); // Generate a 6-digit OTP
	try{

		const user = await User.findOne({ email });
		if (user) {
			return res.status(400).json({ message: 'User already exists', success: false });
		}
		
		if (resend) {
			const otpRecord = await Otps.find({ email });
			const lastOtp = otpRecord[otpRecord.length - 1];

			if (!lastOtp) {
				return res.status(400).json({ message: 'No OTP record found to resend', success: false });
			}

			username = lastOtp.username;
			hashedPassword = lastOtp.password;
		} else {
			if (!req.body.username || !req.body.email || !req.body.password) {
				return res.status(400).json({ message: 'Username, email, and password are required', success: false });
			}

			username = req.body.username;
			hashedPassword = bcrypt.hashSync(req.body.password, 10);
		}
		const newOtp = new Otps({
			username,
			email,
			password: hashedPassword, // Password can be set later
			otp
		});

		await newOtp.save();
		console.log('OTP generated:', newOtp);

		sendEmail(username, email, otp);
		return res.status(200).json({ message: 'OTP generated successfully', otp, success: true });
	
	} catch (error) {
		console.error('Error generating OTP:', error);
		return res.status(500).json({ message: 'Server error', success: false });
	}
};



const verifyOtp = async (req, res) => {
	const { email, otp } = req.body;
	if (!email || !otp) {
		return res.status(400).json({ message: 'Email and OTP are required', success: false });
	}
	try {
		const otpRecord = await Otps.find({ email });
		const otpData = otpRecord[otpRecord.length - 1]; // Get the most recent OTP record
		if (!otpData || otpData.otp !== otp) {
			return res.status(400).json({ message: 'Invalid OTP', success: false });
		}

		const newUser = new User({
			username: otpData.username,
			email: otpData.email,
			password: otpData.password
		});

		const token = jwt.sign({ userId: newUser._id, email: newUser.email }, process.env.JWT_SECRET_KEY, { expiresIn: '60s' });
		const userWithToken = {
			...newUser.toObject(),
			token
		};5

		await newUser.save();
		console.log('New user created:', newUser);
		await Otps.deleteMany({ email });

		return res.status(200).json({ message: 'OTP verified successfully', success: true, user: userWithToken });
	
	} catch (error) {
		console.error('Error verifying OTP:', error);
		return res.status(500).json({ message: 'Server error', success: false });
	}		
}



const login = async (req, res) => {
  const { email, password } = req.body;

  if (!email || !password) {
    return res.status(400).json({ message: 'Email and password are required', success: false });
  }

  try {
    const user = await User.findOne({ email }).select('username email phone imageUrl password usn');
	
	  
	
	// console.log(user.memberOfClubs[0].events);

    if (!user) {
      return res.status(404).json({ message: 'User not found', success: false });
    }

    const isPasswordValid = bcrypt.compareSync(password, user.password);
    if (!isPasswordValid) {
      return res.status(401).json({ message: 'Invalid password', success: false });
    }

    const token = jwt.sign(
      { userId: user._id, email: user.email },
      process.env.JWT_SECRET_KEY,
      { expiresIn: '1d' }
    );

    const userWithToken = {
      ...user.toObject(),
      token
    };

    return res.status(200).json({ message: 'Login successful', success: true, user: userWithToken });

  } catch (error) {
    console.error('Error logging in:', error);
    return res.status(500).json({ message: 'Server error', success: false });
  }
};


module.exports = { register, generateOtp, verifyOtp , login };