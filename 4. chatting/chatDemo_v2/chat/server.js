const WebSocket = require("ws");

// Create WebSocket server on port 3000
const wss = new WebSocket.Server({ port: 3000 });

let nextId = 1;  // incremental ID for clients
const clients = new Map(); // Map of client ID -> WebSocket

// Broadcast he list of the current online users to all clients
function broadcastUsers() {
  const ids = Array.from(clients.keys());
  const payload = JSON.stringify({ type: "users", users: ids });
  for (const ws of clients.values()) {
    if (ws.readyState === WebSocket.OPEN) ws.send(payload);
  }
}

wss.on("connection", (ws) => {
  const id = nextId++;
  clients.set(id, ws); // store client
  ws._id = id;

  console.log(`User ${id} connected`);

  // Send welcome message + current online users
  ws.send(JSON.stringify({ type: "welcome", id, users: Array.from(clients.keys()) }));

  // Update all clients with new user list
  broadcastUsers();

  ws.on("message", (data) => {
    const msg = JSON.parse(data.toString()); // parse JSON message

    if (msg.type === "chat" && typeof msg.to === "number" && typeof msg.text === "string") {
      const text = msg.text.trim();
      if (!text) return;

      const target = clients.get(msg.to);

      if (target && target.readyState === WebSocket.OPEN) {
        // Deliver message to recipient
        target.send(JSON.stringify({ type: "chat", from: id, text }));
        // Echo back to sender
        if (ws.readyState === WebSocket.OPEN) {
          ws.send(JSON.stringify({ type: "sent", to: msg.to, text }));
        }
      } else {
        // Target not online
        if (ws.readyState === WebSocket.OPEN) {
          ws.send(JSON.stringify({ type: "error", message: `User ${msg.to} is not online.` }));
        }
      }
    }
  });

  ws.on("close", () => {
    clients.delete(id);
    console.log(`User ${id} disconnected`);
    broadcastUsers(); // update users list for everyone
  });
});

console.log("Single chat WebSocket server on ws://localhost:3000");
