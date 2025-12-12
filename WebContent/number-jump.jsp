<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Number Jump</title>
    <style>
        body { 
            font-family: Arial; 
            text-align: center; 
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            min-height: 100vh;
        }
        .header { 
            background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
            padding: 20px; 
            font-size: 28px; 
            font-weight: bold;
            color: white;
        }
        .game-container {
            background: rgba(255,255,255,0.95);
            margin: 20px auto;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            max-width: 600px;
        }
        .target-display {
            font-size: 24px;
            background: linear-gradient(45deg, #ff9a9e, #fecfef);
            padding: 15px;
            border-radius: 15px;
            margin: 20px 0;
            color: #333;
        }
        .number-btn {
            margin: 8px;
            width: 80px;
            height: 80px;
            font-size: 32px;
            font-weight: bold;
            border-radius: 50%;
            border: 3px solid #fff;
            cursor: pointer;
            color: white;
            transition: all 0.3s;
        }
        .number-btn:hover { transform: scale(1.1); }
        .back-btn { 
            display: inline-block; 
            margin: 20px auto; 
            padding: 12px 20px; 
            background: linear-gradient(45deg, #ff6600, #ff8c00);
            color: #fff; 
            border-radius: 25px; 
            text-decoration: none;
        }
        #message { margin: 20px 0; font-size: 24px; font-weight: bold; min-height: 30px; }
        .correct { color: #27ae60; }
        .wrong { color: #e74c3c; }
        .stats-container { display: flex; justify-content: space-around; margin: 20px 0; }
        .stat-box { background: #667eea; color: white; padding: 15px; border-radius: 15px; min-width: 100px; }
        #stars { margin: 15px 0; font-size: 30px; }
        .progress-bar { width: 100%; height: 8px; background: rgba(0,0,0,0.1); border-radius: 10px; margin: 10px 0; }
        .progress-fill { height: 100%; background: linear-gradient(90deg, #ff6b6b, #4ecdc4); border-radius: 10px; width: 0%; transition: width 0.3s; }
    </style>
</head>
<body>
    <div class="header">🔢 Number Jump Adventure 🚀</div>
    <div class="game-container">
        <div class="target-display">
            🎯 Find the number: <b id="targetNumber"></b>
        </div>
        <div id="numberOptions"></div>
        <div id="message"></div>
        <div class="stats-container">
            <div class="stat-box">
                🏆 Score<br><span id="score">0</span>
            </div>
            <div class="stat-box">
                📊 Level<br><span id="levelDisplay">1</span>
            </div>
            <div class="stat-box">
                ⏰ Time<br><span id="timeLeft"></span>s
            </div>
        </div>
        <div class="progress-bar">
            <div class="progress-fill" id="progressFill"></div>
        </div>
        <div id="stars"></div>
    </div>
    <a href="dashboard.jsp" class="back-btn">⬅ Back to Dashboard 🏠</a>

    <script>
        let score = 0, level = 1, stars = 0, timer, timeLeft;

        function getLevel(score) {
            if(score < 5) return 1;
            else if(score < 15) return 2;
            else return 3;
            return 4;
        }

        function updateProgress() {
            const targets = [5,15,30];
            const prev = level > 1 ? targets[level-2] : 0;
            const curr = targets[level-1] || 30;
            const progress = ((score - prev)/(curr - prev))*100;
            document.getElementById("progressFill").style.width = Math.min(progress,100) + "%";
        }

        function showStars(count) {
            document.getElementById("stars").innerHTML = "⭐".repeat(count);
        }

        function startTimer(duration) {
            clearInterval(timer);
            timeLeft = duration;
            document.getElementById("timeLeft").innerText = timeLeft;
            timer = setInterval(() => {
                timeLeft--;
                document.getElementById("timeLeft").innerText = timeLeft;
                if(timeLeft <= 0){
                    clearInterval(timer);
                    document.getElementById("message").innerHTML = "⏰ Time's up! Try again!";
                    document.getElementById("message").className="wrong";
                    document.querySelectorAll("#numberOptions button").forEach(b=>b.disabled=true);
                    setTimeout(()=>startNumbers(),2000);
                }
            },1000);
        }

        function startNumbers() {
            level = getLevel(score);
            document.getElementById("levelDisplay").innerText = level;
            let maxNumber = level===1?9:level===2?19:29;
            let buttonCount = 4+level*2;
            const target = Math.floor(Math.random()*(maxNumber+1));
            document.getElementById("targetNumber").innerText = target;

            const container = document.getElementById("numberOptions");
            const message = document.getElementById("message");
            const scoreDiv = document.getElementById("score");
            container.innerHTML = "";
            message.innerHTML = "";

            let options = [target];
            while(options.length<buttonCount){
                let n = Math.floor(Math.random()*(maxNumber+1));
                if(!options.includes(n)) options.push(n);
            }
            options.sort(()=>Math.random()-0.5);

            const colors = ["#ff6b6b","#4ecdc4","#45b7d1","#f093fb","#4facfe","#43e97b","#fa709a","#a8edea"];

            options.forEach((n,i)=>{
                let btn = document.createElement("button");
                btn.className="number-btn";
                btn.innerText=n;
                btn.style.background=colors[i%colors.length];

                btn.onclick=()=>{
                    container.querySelectorAll("button").forEach(b=>b.disabled=true);
                    if(n===target){
                        score++;
                        scoreDiv.innerText=score;
                        message.innerHTML="✅ Correct!";
                        message.className="correct";
                        updateProgress();
                        if(score%5===0){stars++; showStars(stars);}
                        setTimeout(()=>startNumbers(),1000);
                    } else {
                        message.innerHTML=`❌ Wrong! The answer was ${target}.`;
                        message.className="wrong";
                        setTimeout(()=>startNumbers(),1500);
                    }
                };
                container.appendChild(btn);
            });

            let duration = Math.max(8, 15 - level*2);
            startTimer(duration);
            updateProgress();
        }

        showStars(stars);
        startNumbers();
    </script>
</body>
</html>
