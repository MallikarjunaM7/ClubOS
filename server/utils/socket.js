let io;
let usersConnectedToSockets = {};

function initSocket(server) {
    console.log("Initializing socket.io...");
    const socketIO = require("socket.io");
    io = socketIO(server, {
        cors: {
            origin: "*",
            methods: ["GET", "POST"],
            pingInterval: 10000, // ping every 10 seconds
            pingTimeout: 5000,
        },
    });

    io.on('connection', (socket) => {
        console.log(`New socket connected: ${socket.id}`);
        
        socket.on('connect_to_socket', (userId) => {
            // Store username on socket for cleanup
            socket.username = userId;
            console.log(`User ${userId} connected with socket ${socket.id}`);
            usersConnectedToSockets[userId] = socket.id;
            console.log(`${userId} connected with socket ${socket.id}`);
            console.log('Current users:', usersConnectedToSockets);
        });

        socket.on("logout", (username) => {
            delete usersConnectedToSockets[username];
            socket.emit("logout_success", username);
            console.log(`User ${username} logged out`);
            console.log('Current users:', usersConnectedToSockets);
        });

        socket.on('disconnect', () => {
            console.log(`Socket ${socket.id} disconnected`);
            if (socket.username) {
                delete usersConnectedToSockets[socket.username];
                console.log(`User ${socket.username} with socket ${socket.id} disconnected`);
            }
            console.log('Current users:', usersConnectedToSockets);
        });
    });
}

function getIo() {
    if (!io) {
        throw new Error("Socket.io not initialized. Call initSocket first.");
    }
    return io;
}

module.exports = {getIo, initSocket, usersConnectedToSockets};
