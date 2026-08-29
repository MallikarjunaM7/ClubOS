const dotenv = require('dotenv');
dotenv.config();
const express = require('express');
const bodyParser = require('body-parser');
const http = require('http');
// const cors = require('cors');

const app = express();
const server = http.createServer(app);

// const io = socketIO(server, {
//   cors: {
//     origin: "*", // or specific domains like ["http://localhost:3000"]
//     methods: ["GET", "POST"]
//   }
// });

// const usersConnectedToSockets = {};

// io.on('connection', (socket) => {
//    socket.on('connect_to_socket', (userId) => {
//     usersConnectedToSockets[userId] = socket.id;
//     console.log(`${userId} connected with socket ${socket.id}`);
//   })
// })


const {initSocket, getIo} = require("./utils/socket");
const authRouter = require('./routers/auth-router');
const basicDetailsRouter = require('./routers/basic-details-router');
const clubRouter = require('./routers/club-router');
const eventRouter = require('./routers/event-router');

const connectDB = require('./utils/database');



const PORT = process.env.PORT || 5000;

// Middleware to parse JSON bodies
app.use(bodyParser.json());

// Use the auth router for authentication routes
app.use('/auth', authRouter);
app.use('/basic-details', basicDetailsRouter);
app.use('/club', clubRouter);
app.use('/event', eventRouter);

initSocket(server);


const startServer = async () => {
  try {
    await connectDB();

    server.listen(PORT, '0.0.0.0', () => {
      console.log(`Server is running on port ${PORT}`);
    });
  } catch (error) {
    console.error('Server startup failed:', error);
  }
};

startServer();

// module.exports = {io, usersConnectedToSockets};
