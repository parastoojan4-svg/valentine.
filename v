<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Valentine</title>
  <style>
    :root{
      --pink-1:#ffe3ee;
      --pink-2:#ffb6d1;
      --pink-3:#ff5aa5;
      --red:#ff2a2a;
      --text:#3b0b22;
      --card:#ffffffcc;
      --shadow: 0 20px 60px rgba(0,0,0,.18);
    }
    *{box-sizing:border-box}
    body{
      margin:0;
      min-height:100vh;
      font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
      color:var(--text);
      overflow:hidden;
      background:
        radial-gradient(1200px 800px at 20% 10%, var(--pink-2), transparent 60%),
        radial-gradient(900px 700px at 90% 20%, #ffd1e2, transparent 60%),
        radial-gradient(1000px 800px at 40% 90%, #ffc0da, transparent 55%),
        linear-gradient(135deg, var(--pink-1), #fff);
    }

    .hearts{ position:fixed; inset:0; pointer-events:none; overflow:hidden; z-index:0; }
    .heart{
      position:absolute;
      width:14px; height:14px;
      transform: rotate(45deg);
      opacity:.22;
      animation: floatUp linear infinite;
      filter: drop-shadow(0 6px 10px rgba(0,0,0,.08));
      background: var(--red);
    }
    .heart::before, .heart::after{
      content:"";
      position:absolute;
      width:14px; height:14px;
      background: var(--red);
      border-radius:50%;
    }
    .heart::before{ left:-7px; top:0; }
    .heart::after{ left:0; top:-7px; }

    @keyframes floatUp{
      from { transform: translateY(110vh) rotate(45deg); }
      to   { transform: translateY(-20vh) rotate(45deg); }
    }

    .backdrop{
      position:fixed; inset:0;
      display:flex; align-items:center; justify-content:center;
      padding:24px;
      background: rgba(255, 111, 164, 0.18);
      backdrop-filter: blur(6px);
      z-index:5;
    }
    .modal{
      width:min(520px, 100%);
      background: var(--card);
      border: 1px solid rgba(255, 90, 165, .25);
      border-radius: 28px;
      box-shadow: var(--shadow);
      padding: 28px 22px 22px;
      text-align:center;
    }
    .badge{
      display:inline-flex; align-items:center; gap:10px;
      padding:10px 14px;
      border-radius:999px;
      background: rgba(255, 90, 165, .12);
      border: 1px solid rgba(255, 90, 165, .18);
      font-weight:600;
    }
    .badge .dot{
      width:10px;height:10px;border-radius:50%;
      background: var(--pink-3);
      box-shadow: 0 0 0 6px rgba(255,90,165,.12);
    }
    h1{ margin:16px 0 8px; font-size: clamp(28px, 4vw, 38px); }
    p{ margin:0 0 18px; opacity:.9; line-height:1.4; }

    .btnrow{ display:grid; grid-template-columns: 1fr 1fr 1fr; gap:10px; margin-top:14px; }
    button{
      border:0;
      border-radius: 16px;
      padding: 12px 12px;
      font-weight:700;
      cursor:pointer;
      transition: transform .12s ease;
      box-shadow: 0 10px 22px rgba(255, 90, 165, .20);
      user-select:none;
    }
    button:active{ transform: scale(.98); }
    .yes{ background: linear-gradient(135deg, #ff4fa1, #ff8bc0); color:white; }
    .no{ background: #fff; border:1px solid rgba(0,0,0,.08); color:#7a143d; box-shadow: 0 10px 18px rgba(0,0,0,.08); }
    .maybe{ background: linear-gradient(135deg, #ffd1e2, #fff); color:#7a143d; }

    .hint{ margin-top:14px; font-size: 12.5px; opacity:.7; }

    .celebrate{
      position:fixed; inset:0;
      display:none;
      align-items:center; justify-content:center;
      z-index:10;
      text-align:center;
      padding:24px;
    }
    .celebrate.show{ display:flex; }
    .celebrate .card{
      background: rgba(255,255,255,.75);
      border: 1px solid rgba(255, 90, 165, .25);
      border-radius: 30px;
      padding: 26px 22px;
      box-shadow: var(--shadow);
      backdrop-filter: blur(8px);
    }
    .big{ font-size: clamp(34px, 5vw, 52px); margin: 0 0 8px; }
    .sub{ margin: 0; font-size: 16px; opacity:.9; }

    .actions{
      margin-top: 16px;
      display:flex;
      gap:10px;
      justify-content:center;
      flex-wrap:wrap;
    }
    .secondary{
      background:#fff;
      border:1px solid rgba(0,0,0,.08);
      box-shadow: 0 10px 18px rgba(0,0,0,.08);
      color:#7a143d;
    }

    canvas#confetti{
      position:fixed; inset:0;
      z-index:9;
      pointer-events:none;
      display:none;
    }
    canvas#confetti.show{ display:block; }
  </style>
</head>

<body>
  <div class="hearts" id="hearts"></div>

  <div class="backdrop" id="backdrop" role="dialog" aria-modal="true">
    <div class="modal">
      <div class="badge"><span class="dot"></span> Valentine Popup</div>
      <h1>Will you be my Valentine?</h1>
      <p>Choose one option 💗</p>

      <div class="btnrow">
        <button class="yes" id="btnYes">A) Yes</button>
        <button class="no" id="btnNo">B) No</button>
        <button class="maybe" id="btnMaybe">C) Maybe</button>
      </div>

      <div class="hint" id="hint"></div>
    </div>
  </div>

  <canvas id="confetti"></canvas>

  <div class="celebrate" id="celebrate">
    <div class="card">
      <div class="big">YAAAY! 🎉💖</div>
      <p class="sub">Best Valentine ever. Confetti time!</p>

      <div class="actions">
        <button class="secondary" id="btnMusic">🔊 Play music</button>
        <button class="secondary" id="btnToggle">⏸️ Pause</button>
        <button class="secondary" id="btnAgain">Open popup again</button>
      </div>
    </div>
  </div>

  <!-- ✅ Put your audio file next to this HTML and name it love.mp3 (or change src) -->
  <audio id="bgMusic" preload="auto" loop>
    <source src="love.mp3" type="audio/mpeg" />
    Your browser does not support the audio element.
  </audio>

  <script>
    // --- Hearts ---
    const heartsEl = document.getElementById("hearts");
    const HEARTS_COUNT = 36;
    const rand = (min, max) => Math.random() * (max - min) + min;

    for(let i=0;i<HEARTS_COUNT;i++){
      const h = document.createElement("div");
      h.className = "heart";
      const size = rand(10, 20);
      h.style.width = size + "px";
      h.style.height = size + "px";
      h.style.left = rand(0, 100) + "vw";
      h.style.animationDuration = rand(7, 15) + "s";
      h.style.animationDelay = rand(-15, 0) + "s";
      h.style.opacity = rand(0.12, 0.28);
      heartsEl.appendChild(h);
    }

    // --- Elements ---
    const backdrop = document.getElementById("backdrop");
    const hint = document.getElementById("hint");
    const celebrate = document.getElementById("celebrate");

    const btnYes = document.getElementById("btnYes");
    const btnNo = document.getElementById("btnNo");
    const btnMaybe = document.getElementById("btnMaybe");
    const btnAgain = document.getElementById("btnAgain");

    // Music controls
    const bgMusic = document.getElementById("bgMusic");
    const btnMusic = document.getElementById("btnMusic");
    const btnToggle = document.getElementById("btnToggle");

    function tryPlayMusic(){
      // Autoplay is allowed after a click (user gesture), but still handle failures gracefully.
      bgMusic.volume = 0.75;
      const p = bgMusic.play();
      if (p && typeof p.catch === "function") {
        p.catch(() => {
          // If blocked for any reason, user can press Play music button
          btnMusic.textContent = "🔊 Tap to play music";
        });
      }
    }

    btnMusic.addEventListener("click", () => {
      tryPlayMusic();
    });

    btnToggle.addEventListener("click", () => {
      if (bgMusic.paused) {
        tryPlayMusic();
        btnToggle.textContent = "⏸️ Pause";
      } else {
        bgMusic.pause();
        btnToggle.textContent = "▶️ Play";
      }
    });

    // --- Popup logic ---
    btnNo.addEventListener("click", () => {
      hint.textContent = "Ouch 😭 Try again?";
      backdrop.querySelector(".modal").animate(
        [{transform:"translateX(0)"},{transform:"translateX(-8px)"},{transform:"translateX(8px)"},{transform:"translateX(0)"}],
        {duration:260}
      );
    });

    btnMaybe.addEventListener("click", () => {
      hint.textContent = "Maybe? I’ll take that as a ‘soon’ 😉";
    });

    btnYes.addEventListener("click", () => {
      backdrop.style.display = "none";
      celebrate.classList.add("show");
      startConfetti(2600);
      tryPlayMusic(); // ✅ starts music when user clicks "Yes"
      btnToggle.textContent = "⏸️ Pause";
    });

    btnAgain.addEventListener("click", () => {
      celebrate.classList.remove("show");
      hint.textContent = "";
      backdrop.style.display = "flex";
      // optionally keep music playing; if you want it to stop when reopening popup:
      // bgMusic.pause(); bgMusic.currentTime = 0; btnToggle.textContent = "▶️ Play";
    });

    // --- Confetti ---
    const canvas = document.getElementById("confetti");
    const ctx = canvas.getContext("2d");

    function resize(){
      canvas.width = window.innerWidth * devicePixelRatio;
      canvas.height = window.innerHeight * devicePixelRatio;
    }
    window.addEventListener("resize", resize);
    resize();

    let confettiPieces = [];
    let confettiRAF = null;

    function makeConfetti(n=180){
      const w = canvas.width;
      const h = canvas.height;
      confettiPieces = Array.from({length:n}).map(() => {
        const isHeart = Math.random() < 0.22;
        return {
          x: Math.random()*w,
          y: -Math.random()*h*0.6,
          vx: (Math.random()-0.5)*2.0*devicePixelRatio,
          vy: (2.0 + Math.random()*5.0)*devicePixelRatio,
          rot: Math.random()*Math.PI*2,
          vr: (Math.random()-0.5)*0.2,
          s: (6 + Math.random()*10)*devicePixelRatio,
          a: 0.8 + Math.random()*0.2,
          isHeart
        };
      });
    }

    function drawHeart(x,y,size){
      ctx.save();
      ctx.translate(x,y);
      ctx.rotate(Math.PI/4);
      ctx.beginPath();
      const r = size/2;
      ctx.moveTo(0, 0);
      ctx.arc(-r, 0, r, 0, Math.PI, true);
      ctx.arc(0, -r, r, 0, Math.PI, true);
      ctx.closePath();
      ctx.fill();
      ctx.restore();
    }

    function tick(){
      const w = canvas.width, h = canvas.height;
      ctx.clearRect(0,0,w,h);

      for(const p of confettiPieces){
        p.x += p.vx;
        p.y += p.vy;
        p.rot += p.vr;

        if(p.y > h + 40*devicePixelRatio){
          p.y = -20*devicePixelRatio;
          p.x = Math.random()*w;
        }
        if(p.x < -50*devicePixelRatio) p.x = w + 50*devicePixelRatio;
        if(p.x > w + 50*devicePixelRatio) p.x = -50*devicePixelRatio;

        ctx.globalAlpha = p.a;

        // pink-ish HSL (no fixed palette)
        const hue = 330 + (Math.random()*20 - 10);
        ctx.fillStyle = `hsl(${hue} 90% ${55 + (Math.random()*10)}%)`;

        ctx.save();
        ctx.translate(p.x, p.y);
        ctx.rotate(p.rot);

        if(p.isHeart) drawHeart(0,0,p.s);
        else ctx.fillRect(-p.s/2, -p.s/3, p.s, p.s/1.5);

        ctx.restore();
      }

      ctx.globalAlpha = 1;
      confettiRAF = requestAnimationFrame(tick);
    }

    function startConfetti(ms=2000){
      canvas.classList.add("show");
      makeConfetti(190);
      if(confettiRAF) cancelAnimationFrame(confettiRAF);
      tick();

      setTimeout(() => stopConfetti(), ms);
    }

    function stopConfetti(){
      if(confettiRAF) cancelAnimationFrame(confettiRAF);
      confettiRAF = null;
      ctx.clearRect(0,0,canvas.width,canvas.height);
      canvas.classList.remove("show");
    }
  </script>
</body>
</html>

