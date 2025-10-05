<!DOCTYPE html>
<html lang="ar">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Maya Fox</title>
  <style>
    /* واجهة الاستقبال */
    #welcome-screen {
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      height: 100vh;
      background: linear-gradient(135deg, #fdd835, #ff7043);
      color: white;
      text-align: center;
    }

    #enter-btn {
      margin-top: 20px;
      padding: 10px 20px;
      font-size: 18px;
      background-color: #4CAF50;
      color: white;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: transform 0.3s;
    }

    #enter-btn:hover { transform: scale(1.1); }

    .animated-title { font-size: 48px; animation: bounce 1.5s infinite; }
    .animated-subtitle { font-size: 20px; margin-top: 10px; animation: fadeIn 2s ease-in-out; }

    @keyframes bounce { 0%,20%,50%,80%,100% { transform: translateY(0); } 40% { transform: translateY(-20px); } 60% { transform: translateY(-10px); } }
    @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }

    /* التطبيق الداخلي */
    #main-app { display: none; padding: 20px; font-family: sans-serif; transition: background 5s; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
    th { background-color: #f0f0f0; }
    .done-btn { padding: 5px 10px; cursor: pointer; }
    .add-btn { margin-top: 15px; padding: 10px 15px; cursor: pointer; background-color:#2196F3;color:white;border:none;border-radius:8px; }
    .counter { margin-top: 20px; font-size: 18px; }
    #gift { display:none; margin-top:20px; font-size:20px; color:#4CAF50; animation: fadeIn 2s ease-in-out; }
    .completed { background-color: #c8e6c9; font-weight: bold; transition: background 0.5s; box-shadow: 0 0 10px #4CAF50; }
  </style>
</head>
<body>

  <!-- واجهة استقبال -->
  <div id="welcome-screen">
    <h1 class="animated-title">🐾 Maya Fox 🐾</h1>
    <p class="animated-subtitle">مرحباً بك في تطبيقك لتنظيم الدراسة!</p>
    <button id="enter-btn">ابدأ</button>
  </div>

  <!-- التطبيق الداخلي -->
  <div id="main-app">
    <h1>📚 Maya Focus</h1>
    <table>
      <thead>
        <tr>
          <th>الوقت</th>
          <th>المادة</th>
          <th>المهمة</th>
          <th>تمت ✅</th>
        </tr>
      </thead>
      <tbody id="tasks">
        <tr>
          <td>8:00 - 9:00</td>
          <td>رياضيات</td>
          <td>حل تمارين</td>
          <td><button class="done-btn">تمت</button></td>
        </tr>
        <tr>
          <td>9:00 - 10:00</td>
          <td>عربي</td>
          <td>حفظ نص</td>
          <td><button class="done-btn">تمت</button></td>
        </tr>
      </tbody>
    </table>
    <button class="add-btn" id="add-task-btn">➕ إضافة مهمة جديدة</button>
    <div class="counter">
      إنجازاتك هذا الأسبوع: <span id="counter">0</span> مهمة 🎉
    </div>
    <div id="gift">🎁 أحسنت! كل المهام مكتملة اليوم! استمر على هذا الأداء الرائع 💪</div>

    <!-- أصوات -->
    <audio id="task-sound" src="https://www.soundjay.com/buttons/sounds/button-16.mp3"></audio>
    <audio id="gift-sound" src="https://www.soundjay.com/misc/sounds/bell-ringing-05.mp3"></audio>
  </div>

  <!-- مكتبة Confetti -->
  <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.6.0/dist/confetti.browser.min.js"></script>

  <script>
    // واجهة استقبال
    const welcomeScreen = document.getElementById('welcome-screen');
    const mainApp = document.getElementById('main-app');
    const enterBtn = document.getElementById('enter-btn');

    enterBtn.addEventListener('click', () => {
      welcomeScreen.style.display = 'none';
      mainApp.style.display = 'block';
    });

    // عداد الإنجازات
    let counter = 0;
    const counterDisplay = document.getElementById('counter');
    const gift = document.getElementById('gift');

    const taskSound = document.getElementById('task-sound');
    const giftSound = document.getElementById('gift-sound');

    function checkGift() {
      const totalTasks = document.querySelectorAll('#tasks tr').length;
      if (counter === totalTasks) {
        gift.style.display = 'block';
        giftSound.play();
        // Confetti effect
        confetti({ particleCount: 150, spread: 70, origin: { y: 0.6 } });
      }
    }

    // إتمام مهمة
    function markDone(btn) {
      btn.disabled = true;
      btn.style.backgroundColor = "#4CAF50";
      const row = btn.parentElement.parentElement;
      row.classList.add('completed');
      counter++;
      counterDisplay.textContent = counter;
      taskSound.play();
      checkGift();
    }

    document.querySelectorAll('.done-btn').forEach(btn => {
      btn.addEventListener('click', () => markDone(btn));
    });

    // إضافة مهمة جديدة
    const addTaskBtn = document.getElementById('add-task-btn');
    addTaskBtn.addEventListener('click', () => {
      const subject = prompt("ادخل اسم المادة:");
      if (!subject) return;
      const taskName = prompt("ادخل اسم المهمة:");
      if (!taskName) return;
      const time = prompt("ادخل الموعد (اختياري):");

      const tbody = document.getElementById('tasks');
      const tr = document.createElement('tr');

      tr.innerHTML = `
        <td>${time || ""}</td>
        <td>${subject}</td>
        <td>${taskName}</td>
        <td><button class="done-btn">تمت</button></td>
      `;

      tbody.appendChild(tr);
      const newBtn = tr.querySelector('.done-btn');
      newBtn.addEventListener('click', () => markDone(newBtn));
    });

    // تغيير خلفية التطبيق تدريجيًا
    const colors = ["#FFF3E0","#FFEBEE","#E8F5E9","#E3F2FD","#F3E5F5","#FFFDE7"];
    let colorIndex = 0;
    setInterval(() => {
      mainApp.style.background = colors[colorIndex];
      colorIndex = (colorIndex + 1) % colors.length;
    }, 5000);

  </script>

</body>
</html>
