const WebSocket = require("ws");

const wss = new WebSocket.Server({ port: 3000 });

let nextId = 1;
const clients = new Map(); // clientId -> WebSocket

// Broadcast connected users
function broadcastUsers() {
  const ids = Array.from(clients.keys());
  const payload = JSON.stringify({ type: "users", users: ids });
  for (const ws of clients.values()) {
    if (ws.readyState === WebSocket.OPEN) {
      ws.send(payload);
    }
  }
}

wss.on("connection", (ws) => {
  const id = nextId++;
  clients.set(id, ws);
  ws._id = id;

  console.log(`✅ User ${id} connected`);

  // Send welcome + user list
  ws.send(
    JSON.stringify({ type: "welcome", id, users: Array.from(clients.keys()) })
  );
  broadcastUsers();

  ws.on("message", (data) => {
    let msg;
    try {
      msg = JSON.parse(data.toString());
    } catch {
      console.error("❌ Invalid JSON:", data.toString());
      return;
    }

    if (msg.type === "chat") {
      const to = Number(msg.to);
      const text = (msg.text || "").trim();
      if (!to || !text) return;

      const target = clients.get(to);
      if (target && target.readyState === WebSocket.OPEN) {
        // Deliver to recipient
        target.send(JSON.stringify({ type: "chat", from: id, text }));

        // Echo back to sender
        ws.send(JSON.stringify({ type: "sent", to, text }));
      } else {
        ws.send(
          JSON.stringify({
            type: "error",
            message: `User ${to} is not online.`,
          })
        );
      }
    }
  });

  ws.on("close", () => {
    clients.delete(id);
    console.log(`❌ User ${id} disconnected`);
    broadcastUsers();
  });
});

console.log("🚀 WebSocket server running at ws://localhost:3000");
