const User = require('../models/user-model');
const Club = require('../models/club-model');
const {getIo, usersConnectedToSockets} = require("../utils/socket")

const getCreateUserDetails = async (req, res) => {
    const id = req.id;
    console.log("Fetching user details for ID:", id);
    try {
        const user = await User.findOne({ _id: id }).select('username email usn');
        console.log("User details retrieved successfully:", user);
        if (!user) {
            return res.status(404).json({ message: 'User not found' });
        }
        console.log("User details retrieved successfully:", user);
        return res.status(200).json({ user, success: true });
    } catch (error) {
        return res.status(500).json({ message: 'Server error' });
    }
}

const createClub = async (req, res) => {
    const { clubname, description, category } = req.body;
    const creatorId = req.id;

    try {
        const newClub = new Club({
            clubname,
            description,
            category,
            creatorId: creatorId
        });

        await newClub.save();
        console.log("Club created successfully:", newClub);

        // Update the user's clubs array
        const user = await User.findById(creatorId);
        if (!user) {
            return res.status(404).json({ message: 'User not found' });
        }
        user.clubs.push(newClub._id);
        await user.save();
        
        return res.status(201).json({ message: 'Club created successfully', club: newClub, success: true });
    } catch (error) {
        console.error("Error creating club:", error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}

const getAllClubs = async (req, res) => {
    try {
        console.log(usersConnectedToSockets)
       const clubs = await Club.find().select('clubname description category creatorId members')
        .populate({
            path: 'creatorId',
            select: 'username email usn year imageUrl department',
        })
        .populate('members.user', 'username imageUrl') // Populate members with user details
        

        return res.status(200).json({
            clubs,
            message: 'Clubs retrieved successfully',
            success: true,
        });
    } catch (error) {
        console.error("Error retrieving clubs:", error);
        return res.status(500).json({ message: 'Server error' });
    }
};




const getMyClubs = async (req, res) => {
    try {

        const clubs = await Club.find({creatorId: req.id}).select('clubname category creatorId')
        .populate({
            path: 'creatorId',
            select: 'username'
        });
        console.log("All clubs retrieved successfully:", clubs);
        return res.status(200).json({ clubs, message: 'Clubs retrieved successfully', success: true, });
    } catch (error) {
        console.error("Error retrieving clubs:", error);
        return res.status(500).json({ message: 'Server error' });
    }
}

const searchMember = async (req, res) => {
    const { searchKey } = req.body;
    const io = getIo();
    console.log(searchKey);
    console.log(usersConnectedToSockets)
    try {
        const myUser = await User.findById(req.id);
        const user = await User.findOne({
            $or: [
                { username: searchKey },
                { email: searchKey }
            ]
        });
        console.log(usersConnectedToSockets)
        

        if (!user || user.id == req.id) {
            return res.status(404).json({ message: 'User not found', success: false });
        }

        io.to(usersConnectedToSockets[user.username]).emit('search', `You were searched by ${myUser.username}`);
        console.log("EMITTED");
        console.log("Members found:", user);
        
        return res.status(200).json({ user: user, message: 'Members retrieved successfully', success: true });
    } catch (error) {
        console.error("Error searching for members:", error);
        return res.status(500).json({ message: 'Server error', success: false });
    }

}

// const getClubById = async (req, res) => {
//     const { clubId } = req.params;
//     try {
//         const club = await Club.findById(clubId)
//             .populate({
//                 path: 'creatorId',
//                 populate: { path: 'memberOfClubs' } // optional deep population
//             })
//             .populate('members.user')
//             .populate({
//                 path: 'events',
//                 populate: {
//                     path : 'contactmember' ,
//                     populate: {
//                         model: 'User'
//                     }
//                 }
//             })
        
//         if (!club) {
//             return res.status(404).json({ message: 'Club not found', success: false });
//         }
//         console.log("Club details retrieved successfully:", club);
//         return res.status(200).json({ club, message: 'Club retrieved successfully', success: true });
//     } catch (error) {
//         console.error("Error retrieving club:", error);
//         return res.status(500).json({ message: 'Server error', success: false });
//     }
// }

const getClubById = async (req, res) => {
  const { clubId } = req.params;
  try {
    const club = await Club.findById(clubId)
    //   .populate({
    //         path: 'creatorId',
    //         select: 'username email usn year imageUrl department',
    //     })
        .populate({
            path: 'members.user',
            select: 'username imageUrl',
        })
        .populate({
            path: 'events',
            populate: [
            {
                path: 'contactmember',
                model: 'User',
            },
            {
                path: 'club',
                model: 'Club',
                select: 'clubid clubname category', // Select only the fields you need
            },
            ],
        });

    if (!club) {
      return res.status(404).json({ message: 'Club not found', success: false });
    }

    // console.log("Club details retrieved successfully:", club);
    return res.status(200).json({ club, message: 'Club retrieved successfully', success: true });
  } catch (error) {
    console.error("Error retrieving club:", error);
    return res.status(500).json({ message: 'Server error', success: false });
  }
};


const addMember = async (req, res) => {
    const { clubId, memberId, role } = req.body;
    console.log("Adding member to club:", clubId, "Member ID:", memberId);

    try {
        const club = await Club.findById(clubId).populate('members').populate('creatorId');
        if (!club) {
            return res.status(404).json({ message: 'Club not found', success: false });
        }
        const user = await User.findById(memberId).populate('clubs').populate('memberOfClubs');
        if (!user) {
            return res.status(404).json({ message: 'User not found', success: false });
        }

        const alreadyMember = club.members.some(member => member.user._id.toString() === memberId);
        if (alreadyMember) {
            return res.status(400).json({ message: 'User is already a member of this club', success: false });
        }

        // Add the user to the club's members array
        club.members.push({
            user: memberId,
            role: role // Default to "Member" if no role is provided
        });
        await club.save();  

        // Optionally, you can also add the club to the user's clubs array
        if(user.memberOfClubs.indexOf(clubId) === -1) {
            user.memberOfClubs.push(clubId);
            await user.save();
        }
        console.log("Member added successfully:", user);

        return res.status(200).json({ message: 'Member added successfully', success: true,
        });
    } catch (error) {
        console.error("Error adding member:", error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}

const removeMember = async (req, res) => {
    const { clubId, memberId } = req.body;
    console.log("Removing member from club:", clubId, "Member ID:", memberId);

    try {
        const club = await Club.findById(clubId);
        if (!club) {
            return res.status(404).json({ message: 'Club not found', success: false });
        }

        // Check if the user is a member of the club
        const memberIndex = club.members.findIndex(member => member.user.toString() === memberId);
        if (memberIndex === -1) {
            return res.status(400).json({ message: 'User is not a member of this club', success: false });
        }

        // Remove the user from the club's members array
        club.members.splice(memberIndex, 1);
        await club.save();

        // Optionally, you can also remove the club from the user's clubs array
        const user = await User.findById(memberId);
        if (user) {
            user.memberOfClubs.pull(clubId);
            await user.save();
        }

        console.log("Member removed successfully:", memberId);
        return res.status(200).json({ message: 'Member removed successfully', success: true });
    } catch (error) {
        console.error("Error removing member:", error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}

const editClubDetails = async(req, res) => {
    const {clubid, newclubname, newclubdescription, newclubcategory, newcreator, currentcreatorrole} =  req.body;
    console.log("Editing club details for club ID:", newclubcategory);
    try {
        const club = await Club.findById(clubid);
        if (!club) {
            return res.status(404).json({ message: 'Club not found', success: false });
        }
        club.clubname = newclubname || club.clubname;
        club.description = newclubdescription || club.description;
        club.category = newclubcategory || club.category;
        
        if(newcreator && newcreator !== club.creatorId.toString()) {
            const oldcreator = await User.findById(club.creatorId);
            if (oldcreator) {
                oldcreator.clubs.pull(club._id);
                oldcreator.memberOfClubs.push(club._id);
                await oldcreator.save();
            }
            club.members.push({
                user: club.creatorId,
                role: currentcreatorrole// Default to "President" if no role is provided
            });

            club.creatorId = newcreator;
            club.members = club.members.filter(
                (member) => member.user.toString() !== newcreator.toString()
                );


            const newCreatorUser = await User.findById(newcreator);
            if (newCreatorUser) {
                newCreatorUser.clubs.push(club._id);
                newCreatorUser.memberOfClubs.pull(club._id);
                await newCreatorUser.save();
            }
        }
        await club.save();
        console.log("Club details updated successfully:", club);
        return res.status(200).json({ message: 'Club details updated successfully', club, success: true });
    } catch (error) {
        console.error("Error editing club details:", error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
        

}

module.exports = {
    getCreateUserDetails,
    createClub,
    getAllClubs,
    getMyClubs,
    searchMember,
    addMember,
    removeMember,
    getClubById,
    editClubDetails
};


