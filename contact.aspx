<%@ Page Language="C#" ResponseEncoding="utf-8" %>
<%@ Import Namespace="System" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ติดต่อผม | ภาคิน โภชนพาณิชย์</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Kanit:wght@500;600;700&family=IBM+Plex+Sans+Thai:wght@300;400;500;600&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<script runat="server">
  string statusName = "";
  string statusMessage = "";
  bool showStatus = false;

  void Page_Load(object sender, EventArgs e)
  {
    // ประมวลผลฟอร์มฝั่งเซิร์ฟเวอร์ด้วย C# (ไม่ใช้ฐานข้อมูล เก็บแค่แสดงผลยืนยัน)
    if (Request.HttpMethod == "POST")
    {
      string name = Request.Form["name"];
      string email = Request.Form["email"];
      string message = Request.Form["message"];

      if (!string.IsNullOrEmpty(name) && !string.IsNullOrEmpty(email) && !string.IsNullOrEmpty(message))
      {
        statusName = Server.HtmlEncode(name);
        statusMessage = "ขอบคุณครับคุณ " + Server.HtmlEncode(name) +
                         " เราได้รับข้อความของคุณเมื่อ " + DateTime.Now.ToString("d MMMM yyyy เวลา HH:mm:ss") +
                         " จาก IP " + Request.UserHostAddress + " แล้วครับ จะติดต่อกลับทางอีเมลโดยเร็วที่สุด";
        showStatus = true;
      }
    }
  }
</script>
<body>

<header class="site-header">
  <div class="header-inner">
    <a class="brand" href="index.html">
      <span class="brand-mark">ติว</span>
      ภาคิน โภชนพาณิชย์
    </a>
    <nav class="tabs" aria-label="เมนูหลัก">
      <a href="index.html">Home</a>
      <a href="about.aspx">About</a>
      <a href="cv.html">CV</a>
      <a href="portfolio.html">Portfolio</a>
      <a href="contact.aspx" class="active">Contact</a>
      <a href="guestbook.aspx">Guestbook</a>
    </nav>
  </div>
</header>

<main>
  <section class="container" style="padding-top:3rem;">
    <span class="eyebrow">Contact</span>
    <h1>ส่งข้อความถึงผม</h1>
    <p class="lead" style="max-width:60ch;">
      มีคำถามหรืออยากติดต่องานไหม กรอกแบบฟอร์มด้านล่างได้เลยครับ
      ข้อความจะถูกประมวลผลด้วย ASP.NET (C#) ฝั่งเซิร์ฟเวอร์
    </p>

    <% if (showStatus) { %>
    <div class="card" style="border-color:#7fbf8f; max-width:60ch;">
      <p style="margin-bottom:0;">✅ <%= statusMessage %></p>
    </div>
    <% } %>
  </section>

  <section class="container">
    <div class="grid grid-2">

      <form class="contact-form" action="contact.aspx" method="post" onsubmit="return validateContactForm()">
        <div class="field">
          <label for="name">ชื่อ-นามสกุล</label>
          <input type="text" id="name" name="name" placeholder="กรอกชื่อของคุณ">
        </div>
        <div class="field">
          <label for="email">อีเมล</label>
          <input type="email" id="email" name="email" placeholder="you@example.com">
        </div>
        <div class="field">
          <label for="message">ข้อความ</label>
          <textarea id="message" name="message" placeholder="พิมพ์ข้อความของคุณที่นี่..."></textarea>
        </div>
        <button type="submit" class="btn btn-primary">ส่งข้อความ</button>
      </form>

      <div class="card">
        <h3>ช่องทางอื่น ๆ</h3>
        <p>
            📧 <a href="mailto:palen2555@gmail.com">palen2555@gmail.com</a><br>
            📱 <a href="tel:+66929263904">092-926-3904</a><br>
            🔗 <a href="https://github.com/Meentew" target="_blank" rel="noopener">github.com/Meentew</a><br>
            🔗 <a href="https://www.linkedin.com/in/tew-egg-88a628328/" target="_blank" rel="noopener">linkedin.com/in/tew-egg</a>
        </p>
        <p style="color:var(--paper-dim); font-size:0.85rem;">
          หมายเหตุ: ฟอร์มนี้ประมวลผลด้วย ASP.NET ฝั่งเซิร์ฟเวอร์แล้ว แต่ยังไม่ได้เชื่อมต่อระบบส่งอีเมลจริง
          ข้อความจะถูกยืนยันบนหน้านี้เท่านั้น
        </p>
      </div>

    </div>
  </section>
</main>

<footer class="site-footer">
  <div class="container">
    <span><span class="status-dot"></span>เว็บไซต์นี้ทำงานปกติ</span>
    <span>&copy; ภาคิน โภชนพาณิชย์ · รหัสนักศึกษา 6850301004</span>
  </div>
</footer>

<script>
  // JavaScript: ตรวจสอบฟอร์มก่อน submit
  function validateContactForm() {
    var name = document.getElementById('name').value.trim();
    var email = document.getElementById('email').value.trim();
    var message = document.getElementById('message').value.trim();
    var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (name === "") {
      alert("กรุณากรอกชื่อ");
      return false;
    }
    if (email === "" || !emailPattern.test(email)) {
      alert("กรุณากรอกอีเมลให้ถูกต้อง");
      return false;
    }
    if (message === "") {
      alert("กรุณากรอกข้อความ");
      return false;
    }
    return true;
  }
</script>

</body>
</html>
