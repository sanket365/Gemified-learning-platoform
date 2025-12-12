<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Alphabet Hunt</title>
    <style>
        body { font-family: Arial, sans-serif; text-align:center; background:#f0f8ff; }
        .header { background: #ffcc00; padding:15px; font-size:24px; font-weight:bold; }
        .letter-btn {
            margin:10px;
            width:80px;
            height:80px;
            font-size:32px;
            font-weight:bold;
            border-radius:12px;
            border:none;
            cursor:pointer;
            color:white;
        }
        .back-btn { display:block; margin:20px auto; padding:10px 15px; background:#ff6600; color:#fff; border-radius:8px; text-decoration:none; }
        #message { margin-top:20px; font-size:20px; font-weight:bold; min-height:24px; }
        .correct { color: green; animation: flash 0.3s; }
        .wrong { color: red; }
        @keyframes flash { 0% { transform: scale(1); } 50% { transform: scale(1.2); } 100% { transform: scale(1); } }
        #score, #levelDisplay, #timer { font-size:18px; margin-top:10px; }
        #stars { margin-top:10px; font-size:24px; color: gold; }
    </style>
</head>
<body>
    <div class="header">🔤 Alphabet Hunt</div>
    <p>Find the letter: <b id="targetLetter"></b></p>
    <div id="letters"></div>
    <div id="message"></div>
    <div id="score">Score: 0</div>
    <div id="levelDisplay">Level: 1</div>
    <div id="timer">Time Left: <span id="timeLeft"></span> seconds</div>
    <div id="stars"></div>

    <a href="dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

    <script>
        let score = 0;
        let level = 1;
        let stars = 0;
        let timer;
        let timeLeft;

        function getLevel(letterScore) {
            if(letterScore < 5) return 1;
            else if(letterScore < 10) return 2;
            else return 3;
        }

        function showStars(count) {
            const starsDiv = document.getElementById("stars");
            starsDiv.innerHTML = "⭐".repeat(count);
        }

        function startTimer(duration) {
            clearInterval(timer);
            timeLeft = duration;
            document.getElementById("timeLeft").innerText = timeLeft;
            const messageDiv = document.getElementById("message");

            timer = setInterval(() => {
                timeLeft--;
                document.getElementById("timeLeft").innerText = timeLeft;
                if(timeLeft <= 0) {
                    clearInterval(timer);

                    // Display message in #message div
                    messageDiv.innerHTML = "⏰ Your time is up! Try again.";
                    messageDiv.className = "wrong";

                    // Disable all buttons
                    document.querySelectorAll("#letters button").forEach(b => b.disabled = true);

                    // Restart level after 2 seconds
                    setTimeout(() => {
                        startAlphabet();
                    }, 2000);
                }
            }, 1000);
        }

        function startAlphabet() {
            level = getLevel(score);
            document.getElementById("levelDisplay").innerText = "Level: " + level;

            const letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".split("");
            const target = letters[Math.floor(Math.random() * letters.length)];
            document.getElementById("targetLetter").innerText = target;

            const container = document.getElementById("letters");
            const messageDiv = document.getElementById("message");
            const scoreDiv = document.getElementById("score");
            container.innerHTML = "";
            messageDiv.innerHTML = "";

            // Determine number of options based on level (tougher for higher levels)
            let numOptions = 5 + (level - 1) * 2; // Level1=5, Level2=7, Level3=9
            const otherLetters = letters.filter(l => l !== target);
            const randomLetters = [];
            while(randomLetters.length < numOptions-1) {
                const idx = Math.floor(Math.random() * otherLetters.length);
                randomLetters.push(otherLetters.splice(idx,1)[0]);
            }

            const options = [...randomLetters, target].sort(() => Math.random() - 0.5);
            const colors = ["#66ccff","#ff6666","#66ff66","#ffcc66","#cc66ff","#ff9966"];

            options.forEach(l => {
                let btn = document.createElement("button");
                btn.className = "letter-btn";
                btn.innerText = l;
                btn.style.background = colors[Math.floor(Math.random() * colors.length)];

                btn.onclick = () => {
                    container.querySelectorAll("button").forEach(b => b.disabled = true);

                    if(l === target) {
                        score++;
                        scoreDiv.innerText = "Score: " + score;
                        messageDiv.innerHTML = `✅ Correct! You found "${target}" 🎉`;
                        messageDiv.className = "correct";

                        // Give a star when level completes
                        if(score % 5 === 0) {
                            stars++;
                            showStars(stars);
                            messageDiv.innerHTML += " 🌟 Level Completed!";
                        }

                        startAlphabet(); // Next letter
                    } else {
                        messageDiv.innerHTML = "❌ Wrong! Try again.";
                        messageDiv.className = "wrong";

                        setTimeout(() => {
                            container.querySelectorAll("button").forEach(b => b.disabled = false);
                        }, 500);
                    }
                };
                container.appendChild(btn);
            });

            // Start timer: shorter for higher levels
            let duration = 15; // Level 1
            if(level === 2) duration = 12;
            if(level === 3) duration = 10;
            startTimer(duration);
        }

        showStars(stars);
        startAlphabet();
    </script>
</body>
</html>
