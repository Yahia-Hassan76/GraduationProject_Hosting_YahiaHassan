<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChatBot.aspx.cs" Inherits="Graduation_Project_Host.ChatBot" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Chat Bot</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(-45deg, #1e3c72, #2a5298, #2193b0, #6dd5ed);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
        }

        @keyframes gradientBG {
            0% {background-position:0% 50%;}
            50% {background-position:100% 50%;}
            100% {background-position:0% 50%;}
        }

        .logout-btn {
            position: fixed;
            top: 10px;
            right: 10px;
            padding: 10px 16px;
            border: none;
            border-radius: 8px;
            background: #ff4b5c;
            color: white;
            font-weight: bold;
            cursor: pointer;
            z-index: 100;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background: #c0392b;
        }

        #userNameOverlay {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 48px;
            font-weight: bold;
            color: #ffffff;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.5);
            z-index: 1;
            transition: opacity 0.5s ease;
        }

        .chat-messages {
            flex: 1;
            overflow-y: auto;
            padding: 15px;
            margin-bottom: 70px;
        }

        .message {
            margin: 5px 0;
            padding: 10px 14px;
            border-radius: 20px;
            max-width: 70%;
            word-wrap: break-word;
            opacity: 0;
            transform: translateY(10px);
            animation: fadeSlideIn 0.3s forwards;
        }

        .user { background: #6dd5ed; align-self: flex-end; color: black; border-bottom-right-radius: 0; }
        .bot { background: #2193b0; color: white; align-self: flex-start; border-bottom-left-radius: 0; }

        @keyframes fadeSlideIn {
            to { opacity: 1; transform: translateY(0); }
        }

        .chat-input {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            display: flex;
            padding: 10px;
            background: rgba(255,255,255,0.95);
            border-top: 1px solid #ccc;
            box-sizing: border-box;
            gap: 5px;
        }

        .chat-input input {
            flex: 1;
            padding: 10px 15px;
            border-radius: 25px;
            border: 1px solid #ccc;
            outline: none;
            font-size: 14px;
        }

        .chat-input button {
            border: none;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: 0.3s;
        }

        /* زر الميكروفون */
        .chat-input button.mic-btn {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #1a73e8;
            color: white;
            font-size: 16px;
        }

        .chat-input button.mic-btn:hover {
            background: #155ab6;
        }

        .chat-input button.mic-btn.recording {
            animation: pulse 1s infinite;
            background: #ff4b5c !important;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }

        /* زر Send */
        .chat-input button.send-btn {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #1a73e8;
            color: white;
            font-size: 16px;
        }

        .chat-input button.send-btn:hover {
            background: #155ab6;
        }

        /* Typing indicator */
        .typing {
            width: 50px;
            height: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 5px;
        }

        .typing span {
            width: 8px;
            height: 8px;
            background: #fff;
            border-radius: 50%;
            opacity: 0.4;
            animation: blink 1.2s infinite;
        }

        .typing span:nth-child(2) { animation-delay: 0.2s; }
        .typing span:nth-child(3) { animation-delay: 0.4s; }

        @keyframes blink {
            0%, 80%, 100% {opacity: 0.4;}
            40% {opacity: 1;}
        }

        @media (max-width: 500px) {
            #userNameOverlay { font-size: 36px; }
            .chat-input input { font-size: 12px; }
            .chat-input button.mic-btn, .chat-input button.send-btn { width: 32px; height: 32px; font-size: 14px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />

        <div id="userNameOverlay">Engineer.Yahia Hassan</div>

        <div class="chat-messages" id="chatMessages"></div>

        <div class="chat-input">
            <input type="text" id="txtMessage" placeholder="Type a message..." autocomplete="off" />
            <button type="button" class="mic-btn" onclick="recordVoice()">🎤</button>
            <button type="button" class="send-btn" onclick="sendMessage()">➤</button>
        </div>
    </form>

    <script type="text/javascript">
        var userNameVisible = true;
        var isRecording = false;
        var recordStartTime;
        var recordInterval;

        function sendMessage() {
            var input = document.getElementById("txtMessage");
            var msg = input.value.trim();
            if (msg === "") return;

            if (userNameVisible) {
                document.getElementById("userNameOverlay").style.opacity = 0;
                userNameVisible = false;
            }

            var chat = document.getElementById("chatMessages");

            var userMsg = document.createElement("div");
            userMsg.className = "message user";
            userMsg.innerText = msg;
            chat.appendChild(userMsg);

            var botMsg = document.createElement("div");
            botMsg.className = "message bot";
            var typing = document.createElement("div");
            typing.className = "typing";
            typing.innerHTML = "<span></span><span></span><span></span>";
            botMsg.appendChild(typing);
            chat.appendChild(botMsg);
            chat.scrollTop = chat.scrollHeight;

            setTimeout(function () {
                botMsg.innerHTML = "This is a bot reply to: " + msg;
            }, 1200);

            input.value = "";
        }

        function recordVoice() {
            var micBtn = event.currentTarget;

            if (!isRecording) {
                isRecording = true;
                micBtn.classList.add("recording");
                recordStartTime = 0;
                micBtn.innerText = recordStartTime + "s";

                recordInterval = setInterval(function () {
                    recordStartTime++;
                    micBtn.innerText = recordStartTime + "s";
                }, 1000);
            } else {
                isRecording = false;
                micBtn.classList.remove("recording");
                clearInterval(recordInterval);
                micBtn.innerText = "🎤";

                var chat = document.getElementById("chatMessages");
                var botMsg = document.createElement("div");
                botMsg.className = "message user";
                botMsg.innerText = "Recorded voice (" + recordStartTime + "s) [fake]";
                chat.appendChild(botMsg);
                chat.scrollTop = chat.scrollHeight;
            }
        }

        var input = document.getElementById("txtMessage");
        input.addEventListener("keypress", function (e) {
            if (e.key === "Enter") {
                e.preventDefault();
                sendMessage();
            }
        });
    </script>
</body>
</html>
