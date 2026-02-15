// Connect
const ws = new WebSocket("ws://localhost:3000");

// DOM
const me = document.getElementById("me");
const userList = document.getElementById("userList");
const chat = document.getElementById("chat");
const msgInput = document.getElementById("msg");
const sendBtn = document.getElementById("sendBtn");

// State
let myId = null;
let activeUser = null;
const messages = {}; // { userId: [ "msg1", "msg2" ] }
let onlineUsers = []; // keep full list of online users

// Render chat
function renderChat() {
  chat.innerHTML = "";
  if (!activeUser) {
    chat.innerHTML = "<p>[system] Select a user to chat</p>";
    return;
  }
  (messages[activeUser] || []).forEach((line) => {
    const p = document.createElement("p");
    p.textContent = line;
    chat.appendChild(p);
  });
  chat.scrollTop = chat.scrollHeight;
}

// Render users
function renderUsers() {
  userList.innerHTML = "";
  onlineUsers.forEach((id) => {
    if (id === myId) return; // skip self
    const div = document.createElement("div");
    div.textContent = "User " + id;
    div.className = "user" + (id === activeUser ? " active" : "");
    div.onclick = () => {
      activeUser = Number(id);
      renderUsers();
      renderChat();
    };
    userList.appendChild(div);
  });
}

// Add message
function addMessage(userId, line) {
  if (!messages[userId]) messages[userId] = [];
  messages[userId].push(line);
  if (userId === activeUser) renderChat();
}

// WebSocket events
ws.onopen = () => console.log("✅ Connected");
ws.onclose = () => addMessage(activeUser || myId, "[system] Disconnected");
ws.onerror = (err) => console.error("❌ WebSocket error:", err);

ws.onmessage = (event) => {
  const msg = JSON.parse(event.data);

  switch (msg.type) {
    case "welcome":
      myId = msg.id;
      me.textContent = `Your ID: ${myId}`;
      onlineUsers = msg.users || [];
      renderUsers();
      addMessage(myId, `[system] Welcome, User ${myId}!`);
      break;

    case "users":
      onlineUsers = msg.users || [];
      renderUsers();
      break;

    case "chat":
      addMessage(msg.from, `User ${msg.from}: ${msg.text}`);
      // auto-switch to sender if no active chat
      if (!activeUser) activeUser = msg.from;
      renderChat();
      break;

    case "sent":
      addMessage(msg.to, `You → User ${msg.to}: ${msg.text}`);
      break;

    case "error":
      addMessage(activeUser || myId, `[error] ${msg.message}`);
      break;
  }
};

// Send
function send() {
  if (!activeUser) {
    alert("Pick a user to chat with!");
    return;
  }
  const text = msgInput.value.trim();
  if (!text) return;

  ws.send(JSON.stringify({ type: "chat", to: Number(activeUser), text }));
  msgInput.value = "";
  msgInput.focus();
}

sendBtn.addEventListener("click", send);
msgInput.addEventListener("keypress", (e) => {
  if (e.key === "Enter") send();
});
