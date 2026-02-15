// Create WebSocket connection to server
const ws = new WebSocket("ws://localhost:3000");

// Grab DOM elements
const chat = document.getElementById("chat");
const me = document.getElementById("me");
const target = document.getElementById("target");
const msgInput = document.getElementById("msg");
const sendBtn = document.getElementById("sendBtn");

let myId = null; // store this client's unique ID

// Helper: add a line/message to chat div
function addLine(text) {
    const p = document.createElement("p");
    p.textContent = text;
    chat.appendChild(p);
    chat.scrollTop = chat.scrollHeight; // scroll to bottom automatically
}

// Helper: render the list of online users in the dropdown
function renderUsers(list) {
    const current = target.value || "";
    target.innerHTML = '<option value="">— pick a user —</option>'; // reset
    list.forEach((id) => {
    if (id === myId) return; // skip yourself
    const opt = document.createElement("option");
    opt.value = id;
    opt.textContent = `User ${id}`;
    target.appendChild(opt);
    });
    // Keep previous selection if still valid
    if ([...target.options].some(o => o.value === current)) target.value = current;
}

// WebSocket event: connection opened, connection closed, error occured
ws.onopen = () => console.log("Connected");
ws.onclose = () => addLine("[system] Disconnected from server");
ws.onerror = (err) => console.error("WebSocket error:", err);


// WebSocket event: receiving a message
ws.onmessage = (event) => {
    const msg = JSON.parse(event.data.toString());

    // Handle different message types
    if (msg.type === "welcome") {
    myId = msg.id; // store this client's ID
    me.textContent = `Your ID: ${myId}`;
    renderUsers(msg.users || []); // render current users
    addLine(`[system] Welcome, User ${myId}!`);
    } else if (msg.type === "users") {
    renderUsers(msg.users || []); // update user list
    } else if (msg.type === "chat") {
    addLine(`User ${msg.from}: ${msg.text}`); // received message from someone else
    } else if (msg.type === "sent") {
    addLine(`You → User ${msg.to}: ${msg.text}`); // echo your own message
    } else if (msg.type === "error") {
    addLine(`[error] ${msg.message}`); // show error if target offline
    }
};

// Send message function
function send() {
    const to = Number(target.value); // target user ID
    const text = msgInput.value.trim();
    if (!to) {
    addLine("[system] Pick a user to send to.");
    return;
    }
    if (!text) return;

    // Send JSON message to server
    ws.send(JSON.stringify({ type: "chat", to, text }));
    msgInput.value = ""; // clear input
    msgInput.focus();
}

// Event listeners: button click & Enter key
sendBtn.addEventListener("click", send);
msgInput.addEventListener("keypress", (e) => { if (e.key === "Enter") send(); });
