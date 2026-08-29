import 'package:clubos_flutter/components/customflushbar.dart';
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

IO.Socket? socket;

IO.Socket initSocket(String username) {
//   socket!.disconnect();
  socket = IO.io("http://10.174.41.243:5000", <String, dynamic>{
    'transports': ['websocket'],
    'autoConnect': true, // will connect automatically
  });

  socket!.on('connect', (_) {
    print("✅ Connected to Web Socket");
    socket!.emit("connect_to_socket", username);
  });

  socket!.on("welcome", (msg) {
    print("📩 Welcome message from server: $msg");
    showCustomFlushbar("📩 Welcome message from server: $msg", Colors.green,
        Icons.check_rounded);
  });

  socket!.on("new_event", (msg) {
    print("📩 New event notification: $msg");
    showCustomFlushbar(
        "📩 New event notification from ${msg["clubname"]}: ${msg["eventname"]}",
        Colors.green,
        Icons.check_rounded);
  });

  socket!.on('disconnect', (_) {
    socket!.dispose(); // <- close transport cleanly
    socket = null;
    print("❌ Disconnected from Web Socket");
  });

//   socket!.on("logout_success", (username) {
//     print("✅ User $username logged out successfully");
//     socket!.disconnect();
//   });
  socket!.on("search", (msg) {
    showCustomFlushbar(msg, Colors.green, Icons.check_rounded);
  });

  return socket!;
}

void emitEvent(String event, dynamic data) {
  if (socket != null && socket!.connected) {
    socket!.emit(event, data);
    print("📤 Emitted event: $event with data: $data");
  } else {
    print("⚠️ Socket not connected, cannot emit $event");
  }
}

void disconnectSocket(String username) {
  print(username);
  if (socket != null) {
    socket!.emit("logout", username); // tell server
    socket!.dispose(); // <- close transport cleanly
    socket = null;
  }
}
