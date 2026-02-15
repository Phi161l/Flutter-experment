// // 1. multi-chat braodcast server:

// const WebSocket = require("ws");

// const wss = new WebSocket.Server({ port: 3000 });

// let clientId = 0; // counter for clients

// wss.on("connection", ws => {
//   clientId += 1;          // increment for each new client
//   const thisClientId = clientId;
//   console.log(`Client ${thisClientId} connected`);

//   ws.on("message", message => {
//     const text = message.toString();
//     console.log(`Client ${thisClientId}: ${text}`);

//     // Broadcast with client number
//     wss.clients.forEach(client => {
//       if (client.readyState === WebSocket.OPEN) {
//         client.send(`User ${thisClientId}: ${text}`);
//       }
//     });
//   });

//   ws.on("close", () => console.log(`Client ${thisClientId} disconnected`));
// });

// console.log("WebSocket server running on ws://localhost:3000");






//// 2. single chat server:
const WebSocket = require("ws");

const wss = new WebSocket.Server({ port: 3000 });

let clients = [];     // store exactly two clients

wss.on("connection", ws => {
  if (clients.length >= 2) {
    ws.send("Chat full! Only 2 users allowed.");
    ws.close();
    return;
  }

  clients.push(ws); // add new client
  const clientIndex = clients.indexOf(ws) + 1; // 1 or 2
  console.log(`Client ${clientIndex} connected`);

  ws.on("message", message => {
    const text = message.toString();
    console.log(`Client ${clientIndex}: ${text}`);

    // Send message only to the other client
    clients.forEach((client, index) => {
      if (client.readyState === WebSocket.OPEN && client !== ws) {
        client.send(`User ${clientIndex}: ${text}`);
      }
    });
  });

  ws.on("close", () => {
    console.log(`Client ${clientIndex} disconnected`);
    clients = clients.filter(c => c !== ws); // remove from list
  });
});

console.log("Single chat WebSocket server running on ws://localhost:3000");
