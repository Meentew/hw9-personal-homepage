<%@ Page Language="C#" ResponseEncoding="utf-8" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>เกี่ยวกับผม | ภาคิน โภชนพาณิชย์</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Kanit:wght@500;600;700&family=IBM+Plex+Sans+Thai:wght@300;400;500;600&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="site-header">
  <div class="header-inner">
    <a class="brand" href="index.html">
      <span class="brand-mark">ติว</span>
      ภาคิน โภชนพาณิชย์
    </a>
    <nav class="tabs" aria-label="เมนูหลัก">
      <a href="index.html">Home</a>
      <a href="about.aspx" class="active">About</a>
      <a href="cv.html">CV</a>
      <a href="portfolio.html">Portfolio</a>
      <a href="contact.aspx">Contact</a>
      <a href="guestbook.aspx">Guestbook</a>
    </nav>
  </div>
</header>

<main>
  <section class="container" style="padding-top:3rem;">
    <span class="eyebrow">About Me</span>
    <h1>รู้จักผมให้มากขึ้น</h1>
    <p class="lead" style="max-width:60ch;">
      ผมเป็นนักศึกษาที่สนุกกับการเรียนรู้เทคโนโลยีใหม่ ๆ (IIS / Cloud)
    </p>

    <!-- ข้อมูล Dynamic จากฝั่งเซิร์ฟเวอร์ (ASP.NET / C#) -->
    <div class="card" style="max-width:60ch;">
      <div class="tag-row">
        <span class="tag">ASP.NET</span>
        <span class="tag">Server-side</span>
      </div>
      <p style="margin-bottom:0.4rem;">
        🕒 เวลาที่เซิร์ฟเวอร์สร้างหน้านี้: <strong><%= DateTime.Now.ToString("d MMMM yyyy เวลา HH:mm:ss") %></strong>
      </p>
      <p style="margin-bottom:0;">
        🌐 IP ของคุณที่เซิร์ฟเวอร์มองเห็น: <strong><%= Request.UserHostAddress %></strong>
      </p>
    </div>
  </section>

  <section class="container">
    <img src="images/10023.jpg" alt="ภาพประกอบโต๊ะทำงานและการเรียนรู้" style="border-radius:16px; margin-bottom:1rem;">
  </section>

  <section class="container">
    <div class="grid grid-2">
      <div>
        <h2>เส้นทางการเรียน</h2>
        <div class="timeline">
          <div class="timeline-item">
            <span class="timeline-date">2024 – ปัจจุบัน</span>
            <h3>สถาบันเทคโนโลยีจิตรลดา</h3>
            <p>วิศวกรรมคอมพิวเตอร์</p>
          </div>
          <div class="timeline-item">
            <span class="timeline-date">2020 – 2024</span>
            <h3>จิตรลดาวิชาชีพ</h3>
            <p>IOT</p>
          </div>
        </div>
      </div>
      <div>
        <div style="display:flex; align-items:center; justify-content:space-between;">
          <h2 style="margin-bottom:0;">สิ่งที่สนใจ</h2>
          <button type="button" class="btn btn-ghost btn-small" onclick="toggleInterests()" id="toggleBtn">ซ่อนรายละเอียด</button>
        </div>
        <!-- JavaScript: แสดง/ซ่อนข้อมูล -->
        <div class="grid" id="interestGrid" style="grid-template-columns: repeat(2,1fr); gap:0.8rem; margin-top:0.8rem;">
          <div class="card"><h3>Web Development</h3><p class="interest-detail">HTML, CSS, JavaScript — ชอบลองทำเว็บไซต์เล็ก ๆ ตั้งแต่ออกแบบหน้าตาจนถึง deploy จริง</p></div>
          <div class="card"><h3>UI / UX</h3><p class="interest-detail">ออกแบบหน้าจอให้ใช้งานง่าย เน้นความเรียบและอ่านง่ายเป็นหลัก</p></div>
          <div class="card"><h3>Cloud</h3><p class="interest-detail">Deploy เว็บไซต์ขึ้นระบบคลาวด์ เช่น GitHub Pages และทดลองกับ Azure</p></div>
          <div class="card"><h3>Photography</h3><p class="interest-detail">ถ่ายภาพเป็นงานอดิเรก ชอบถ่ายภาพวิวและภาพขาวดำ</p></div>
        </div>
      </div>
    </div>
  </section>
</main>

<footer class="site-footer">
  <div class="container">
    <span><span class="status-dot"></span>เว็บไซต์นี้ทำงานปกติ</span>
    <span>&copy; 2026 ภาคิน โภชนพาณิชย์ · รหัสนักศึกษา 6850301004</span>
  </div>
</footer>

<script>
  // JavaScript: แสดง/ซ่อนข้อมูลรายละเอียดความสนใจ
  function toggleInterests() {
    var details = document.getElementsByClassName('interest-detail');
    var btn = document.getElementById('toggleBtn');
    var isHidden = details[0].style.display === 'none';
    for (var i = 0; i < details.length; i++) {
      details[i].style.display = isHidden ? 'block' : 'none';
    }
    btn.textContent = isHidden ? 'ซ่อนรายละเอียด' : 'แสดงรายละเอียด';
  }
</script>

</body>
</html>
