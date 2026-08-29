const Event = require('../models/event-model');
const Club = require('../models/club-model') // Adjust the path as necessary
const User = require('../models/user-model'); // Adjust the path as necessary
const {getIo, usersConnectedToSockets} = require("../utils/socket");
const addEvent = async (req, res) => {
    const { clubid, eventname, eventdescription, eventcategory, datetime, eventvenue ,contactmemberId } = req.body;
    

    try {
        const newEvent = new Event({
            club: clubid, // Ensure clubid is provided
            eventname,
            eventdescription,
            eventcategory,
            datetime: new Date(datetime),
            eventvenue, // Ensure datetime is a Date object
            contactmember: contactmemberId // Assuming req.id contains the ID of the user creating the event
        });

        await newEvent.save();

        const club = await Club.findById(clubid);
        if (!club) {
            return res.status(404).json({ message: 'Club not found', success: false });
        }
        club.events.push(newEvent._id);
        await club.save();

        const clubMembersId = club.members.map(member => member.user.toString());

        const clubMemberUsernames = [];

        for (const memberId of clubMembersId) {
            const user = await User.findById(memberId).select('username email phone imageUrl');
            if (user) {
                clubMemberUsernames.push(user.username);
            }
        }
        console.log('Club Member Usernames:', clubMemberUsernames);
        for (const username of clubMemberUsernames ) {
            const io = getIo();
            io.to(usersConnectedToSockets[username]).emit('new_event', {clubname: club.clubname, eventname: newEvent.eventname});
        }
        const populatedEvent = await Event.findById(newEvent._id)
            .populate({
                path: 'contactmember',
                populate: {
                    path: 'memberOfClubs',
                    select: 'clubname' // Populate club details if needed
                }
            }).populate({
                path: 'club',
                select: 'clubid clubname category' // Select only the fields you need
            })// Populate contact member details

        console.log('Event created:', populatedEvent);
        return res.status(201).json({ message: 'Event created successfully', event: populatedEvent, success: true });

    } catch (error) {
        console.error('Error creating event:', error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}

const getUpcomingEvents = async (req, res) => {
    const {upcoming} = req.body;
    try {
        const io = getIo();
        
        if(upcoming){
            const upcomingevents = await Event.find({ datetime: { $gt: new Date() } })
            .populate('contactmember', 'username email phone imageUrl')
            .populate({
                path: 'club',
                select: 'clubid clubname category' // Select only the fields you need
            }) // Populate contact member details
            .sort({ datetime: 1 }); // Sort by date ascending
        // console.log('Upcoming events:', upcomingevents);
            return res.status(200).json({ upcomingevents, success: true });
        }else{
            const pastevents = await Event.find({ datetime: { $lte: new Date() } })
            .populate('contactmember', 'username email phone imageUrl')
            .populate({
                path: 'club',
                select: 'clubid clubname category' // Select only the fields you need
            }) // Populate contact member details
            .sort({ datetime: 1 }); // Sort by date ascending
        // console.log('Upcoming events:', upcomingevents);
            return res.status(200).json({ pastevents, success: true });
        }
    } catch (error) {
        console.error('Error fetching upcoming events:', error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}


const getAllEventsByClub = async (req, res) => {
    const {clubid} = req.body;
    // console.log('Club ID:', clubid);
    try {
            const upcomingevents = await Event.find({club: clubid ,datetime: { $gt: new Date() } })
            .populate('contactmember', 'username email phone imageUrl')
            .populate({
                path: 'club',
                select: 'clubid clubname category' // Select only the fields you need
            }) // Populate contact member details
            .sort({ datetime: 1 }); // Sort by date ascending
        // console.log('Upcoming events:', upcomingevents);

            const pastevents = await Event.find({club: clubid , datetime: { $lte: new Date() } })
            .populate('contactmember', 'username email phone imageUrl')
            .populate({
                path: 'club',
                select: 'clubid clubname category' // Select only the fields you need
            }) // Populate contact member details
            .sort({ datetime: 1 }); // Sort by date ascending

            return res.status(200).json({ pastevents, upcomingevents ,success: true });

    } catch (error) {
        console.error('Error fetching upcoming events:', error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}

const registerForEvent = async (req, res) => {
    const { eventId, userId } = req.body;
        console.log('Event ID:', eventId);  
    try {
        const event = await Event.findById(eventId).populate('club', 'members creatorId'); // Populate club details to check membership
        if (!event) {
            return res.status(404).json({ message: 'Event not found', success: false });
        }

        // const club = await Club.findById(event.club);
        const isMember = event.club.members.some(member => member.user.toString() === userId);
        const isCreator = event.club.creatorId.toString() === userId;

        if(isMember) {
            return res.status(400).json({ message: 'User is already a member of the club', success: false });
        }

        if(isCreator){
            return res.status(400).json({ message: 'User is creator of the club', success: false });
        }

        if (event.registeredmembers.includes(userId)) {
            return res.status(400).json({ message: 'User already registered for this event', success: false });
        }

        event.registeredmembers.push(userId);
        await event.save();


        const user = await User.findById(userId);
        if (!user) {
            return res.status(404).json({ message: 'User not found', success: false });
        }

        if(user.registeredEvents.includes(eventId)) {
            return res.status(400).json({ message: 'User already registered for this event', success: false });
        }

        user.registeredEvents.push(eventId);
        await user.save();

        console.log('User registered for event:', userId, 'Event:', eventId);
         // Optionally, you can also populate the event details in the response

        return res.status(200).json({ message: 'User registered for event successfully', success: true });
    } catch (error) {
        console.error('Error registering for event:', error);
        return res.status(500).json({ message: 'Server error', success: false });
    }
}   

const checkForMemberOrCreator = async(req, res) => {
    const {clubId, eventId} = req.body;
    try {
        const club = await Club.findById(clubId).populate('members');
        const isMember = club.members.some(member => member.user.toString() === req.id);
        const isCreator = club.creatorId.toString() === req.id;
        console.log('Is Member:', isMember, 'Is Creator:', isCreator);
        if(isMember || isCreator){
            const event = await Event.findById(eventId).select('registeredmembers').populate('registeredmembers', 'username email department year usn phone  imageUrl');
            const registeredmembers = event.registeredmembers;
            console.log("EVent:", event);
            return res.status(200).json({belongsToClub: true, success: true, registeredmembers, event})
        }

        return res.status(200).json({belongsToClub: false, success: true})
    } catch (error) {
        return res.status(200).json({success: false})
    }
}

const getRegisteredStudentsForEvent = async (req, res) => {
    const { eventId } = req.body; // or req.params.eventId if using URL params
    
    try {
        // Find the event and populate registered members with their details
        const event = await Event.findById(eventId)
            .populate({
                path: 'registeredmembers',
                select: 'username email department year usn phone gender imageUrl',
                
            })
            

        if (!event) {
            return res.status(404).json({ 
                message: 'Event not found', 
                success: false 
            });
        }

        const registeredStudents = event.registeredmembers;
        
        // Optional: Add additional metadata
        

        console.log(`Found ${registeredStudents.length} registered students for event: ${event.eventname}`);
        
        return res.status(200).json({success: true, registeredStudents});

    } catch (error) {
        console.error('Error fetching registered students:', error);
        return res.status(500).json({ 
            message: 'Server error while fetching registered students', 
            success: false 
        });
    }
};


module.exports = {
    addEvent,
    getUpcomingEvents,
    getAllEventsByClub,
    registerForEvent,
    checkForMemberOrCreator,
    getRegisteredStudentsForEvent
};