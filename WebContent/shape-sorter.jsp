<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Shape Sorter</title>
    <style>
        body { font-family: Arial; text-align:center; background:#ffffe0; }
        .header { background:#ffcc66; padding:15px; font-size:24px; font-weight:bold; }

        /* Shape styles */
        .shape {
            margin: 10px;
            display: inline-block;
            cursor: pointer;
        }
        .circle { width:80px; height:80px; border-radius:50%; background:#66ccff; }
        .square { width:80px; height:80px; background:#ff6666; }
        .triangle {
            width: 0; height: 0;
            border-left:40px solid transparent;
            border-right:40px solid transparent;
            border-bottom:80px solid #66ff66;
        }
        .star {
            width:0; height:0;
            border-left:20px solid transparent;
            border-right:20px solid transparent;
            border-bottom:35px solid yellow;
            position: relative;
            display:inline-block;
        }
        .star:after {
            content:"";
            position: absolute;
            left:-20px; top:12px;
            width:0; height:0;
            border-left:20px solid transparent;
            border-right:20px solid transparent;
            border-top:35px solid yellow;
        }
        .diamond {
            width:0; height:0;
            border:40px solid transparent;
            border-bottom-color:#ffcc00;
            position:relative; top:-40px;
        }
        .diamond:after {
            content:"";
            position:absolute; left:-40px; top:40px;
            width:0; height:0;
            border:40px solid transparent; border-top-color:#ffcc00;
        }
        .pentagon {
            width:54px; border-width:0 20px 35px; border-style:solid; border-color:transparent transparent #ff6699 transparent; position:relative;
        }
        .pentagon:before {
            content:""; position:absolute; top:-28px; left:-20px; width:0; border-width:0 27px 28px; border-style:solid; border-color:transparent transparent #ff6699 transparent;
        }
        .hexagon {
            width:60px; height:34.64px; background:#66ffcc; position:relative; margin:25px 0;
        }
        .hexagon:before, .hexagon:after {
            content:""; position:absolute; width:0; border-left:30px solid transparent; border-right:30px solid transparent;
        }
        .hexagon:before { bottom:100%; border-bottom:17.32px solid #66ffcc; }
        .hexagon:after { top:100%; border-top:17.32px solid #66ffcc; }

        .back-btn { display:block; margin:20px auto; padding:10px 15px; background:#ff6600; color:#fff; border-radius:8px; text-decoration:none; }
        #message { margin-top:20px; font-size:20px; font-weight:bold; min-height:24px; }
        .correct { color:green; animation:flash 0.3s; }
        .wrong { color:red; }
        @keyframes flash { 0%{transform:scale(1);}50%{transform:scale(1.2);}100%{transform:scale(1);} }
        #score, #levelDisplay, #timer { font-size:18px; margin-top:10px; }
        #stars { margin-top:10px; font-size:24px; color:gold; }
    </style>
</head>
<body>
    <div class="header">🔷 Shape Sorter</div>
    <p>Find the <b id="targetShape"></b>!</p>
    <div id="shapeOptions"></div>
    <div id="message"></div>
    <div id="score">Score: 0</div>
    <div id="levelDisplay">Level: 1</div>
    <div id="timer">Time Left: <span id="timeLeft"></span> seconds</div>
    <div id="stars"></div>

    <a href="dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

    <script>
        let score=0, level=1, stars=0, timer, timeLeft;

        const shapesLevel1=[
            {name:"Circle", class:"circle"},
            {name:"Square", class:"square"},
            {name:"Triangle", class:"triangle"}
        ];
        const shapesLevel2=[...shapesLevel1, {name:"Star", class:"star"}, {name:"Diamond", class:"diamond"}];
        const shapesLevel3=[...shapesLevel2, {name:"Pentagon", class:"pentagon"}, {name:"Hexagon", class:"hexagon"}];

        function getLevel(score){ return score<5?1:score<10?2:3; }
        function showStars(count){ document.getElementById("stars").innerHTML="⭐".repeat(count); }

        function startTimer(duration){
            clearInterval(timer);
            timeLeft=duration;
            document.getElementById("timeLeft").innerText=timeLeft;
            const messageDiv=document.getElementById("message");

            timer=setInterval(()=>{
                timeLeft--;
                document.getElementById("timeLeft").innerText=timeLeft;
                if(timeLeft<=0){
                    clearInterval(timer);
                    messageDiv.innerHTML="⏰ Your time is up! Try again.";
                    messageDiv.className="wrong";
                    document.querySelectorAll("#shapeOptions .shape").forEach(s=>s.onclick=null);
                    setTimeout(()=>startShapes(),2000);
                }
            },1000);
        }

        function startShapes(){
            level=getLevel(score);
            document.getElementById("levelDisplay").innerText="Level: "+level;

            let shapes = level===1?shapesLevel1:level===2?shapesLevel2:shapesLevel3;
            const targetShape = shapes[Math.floor(Math.random()*shapes.length)];
            document.getElementById("targetShape").innerText=targetShape.name;

            const container=document.getElementById("shapeOptions");
            const message=document.getElementById("message");
            const scoreDiv=document.getElementById("score");
            container.innerHTML=""; message.innerHTML="";

            // Shuffle
            const options=[...shapes].sort(()=>Math.random()-0.5);

            options.forEach(s=>{
                let div=document.createElement("div");
                div.className="shape "+s.class;

                div.onclick=()=>{
                    options.forEach(sh=>sh.onclick=null);
                    if(s.name===targetShape.name){
                        score++; scoreDiv.innerText="Score: "+score;
                        message.innerHTML=`✅ Correct! You found ${targetShape.name}! 🎉`;
                        message.className="correct";
                        if(score%5===0){ stars++; showStars(stars); message.innerHTML+=" 🌟 Level Completed!"; }
                        startShapes();
                    } else{
                        message.innerHTML="❌ Try again!";
                        message.className="wrong";
                        setTimeout(()=>{ startShapes(); },500);
                    }
                };

                container.appendChild(div);
            });

            let duration=level===1?15:level===2?12:10;
            startTimer(duration);
        }

        showStars(stars);
        startShapes();
    </script>
</body>
</html>
