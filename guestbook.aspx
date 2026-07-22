<%@ Page Language="C#" ResponseEncoding="utf-8" %>
<%@ Import Namespace="System.Collections.Generic" %>
<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>สมุดเยี่ยมชม (Guestbook) | ภาคิน โภชนพาณิชย์</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Kanit:wght@500;600;700&family=IBM+Plex+Sans+Thai:wght@300;400;500;600&family=JetBrains+Mono:wght@400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
</head>
<script runat="server">
  void Page_Load(object sender, EventArgs e)
  {
    // จำลองการเก็บข้อมูลแบบไม่ใช้ฐานข้อมูล ด้วย List ที่เก็บไว้ระดับ Application
    // (คงอยู่ตลอดอายุของแอปพลิเคชัน ใช้ร่วมกันได้ทุกคนที่เข้าเว็บ)
    if (Application["GuestbookMessages"] == null)
    {
      List<string[]> seed = new List<string[]>();
      seed.Add(new string[] { "คุณ A", "เว็บไซต์สวยมาก! ดีไซน์อ่านง่ายและใช้สีเข้ากันดีครับ", "2 ก.ค. 2569 · 10:15" });
      seed.Add(new string[] { "คุณ B", "ขอชื่นชมผลงาน หน้า Portfolio ทำได้เป็นระเบียบมากค่ะ", "5 ก.ค. 2569 · 14:40" });
      Application["GuestbookMessages"] = seed;
    }

    // ประมวลผลฟอร์มฝั่งเซิร์ฟเวอร์ด้วย C#
    if (Request.HttpMethod == "POST")
    {
      string name = Request.Form["name"];
      string message = Request.Form["message"];

      if (!string.IsNullOrEmpty(name) && !string.IsNullOrEmpty(message))
      {
        List<string[]> list = (List<string[]>)Application["GuestbookMessages"];
        string timestamp = DateTime.Now.ToString("d MMM yyyy") + " · " + DateTime.Now.ToString("HH:mm");
        list.Insert(0, new string[] { Server.HtmlEncode(name), Server.HtmlEncode(message), timestamp + " · IP " + Request.UserHostAddress });
        Application["GuestbookMessages"] = list;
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
      <a href="contact.aspx">Contact</a>
      <a href="guestbook.aspx" class="active">Guestbook</a>
    </nav>
  </div>
</header>

<main>
  <section class="container" style="padding-top:3rem;">
    <span class="eyebrow">Guestbook</span>
    <h1>สมุดเยี่ยมชม</h1>
    <p class="lead" style="max-width:60ch;">
      ฝากข้อความถึงผมได้เลยครับ ข้อความของทุกคนจะแสดงอยู่ด้านล่างนี้ทันที
      (ประมวลผลด้วย ASP.NET ฝั่งเซิร์ฟเวอร์ ไม่ได้ใช้ฐานข้อมูลจริง)
    </p>
  </section>

  <section class="container">
    <div class="grid grid-2">

      <div>
        <h2>เขียนข้อความ</h2>
        <form class="contact-form" action="guestbook.aspx" method="post" onsubmit="return validateGuestbook()">
          <div class="field">
            <label for="gbName">ชื่อ</label>
            <input type="text" id="gbName" name="name" placeholder="ชื่อของคุณ">
          </div>
          <div class="field">
            <label for="gbMessage">ข้อความ</label>
            <textarea id="gbMessage" name="message" placeholder="ฝากข้อความถึงเจ้าของเว็บไซต์..."></textarea>
          </div>
          <button type="submit" class="btn btn-primary">ส่งข้อความ</button>
        </form>
      </div>

      <div>
        <h2>ข้อความทั้งหมด (<%= ((List<string[]>)Application["GuestbookMessages"]).Count %>)</h2>
        <div style="display:flex; flex-direction:column; gap:0.8rem; max-height:520px; overflow-y:auto; padding-right:0.4rem;">
          <% foreach (string[] entry in (List<string[]>)Application["GuestbookMessages"]) { %>
          <div class="card" style="padding:1rem 1.2rem;">
            <div style="display:flex; justify-content:space-between; align-items:baseline; gap:0.6rem;">
              <h3 style="margin-bottom:0.3rem;"><%= entry[0] %></h3>
              <span class="timeline-date" style="font-size:0.72rem;"><%= entry[2] %></span>
            </div>
            <p style="margin-bottom:0;"><%= entry[1] %></p>
          </div>
          <% } %>
        </div>
      </div>

    </div>
  </section>
</main>

<footer class="site-footer">
  <div class="container">
    <span><span class="status-dot"></span>ปรับปรุงล่าสุด <%= DateTime.Now.ToString("d MMM yyyy HH:mm") %></span>
    <span>&copy; ภาคิน โภชนพาณิชย์ · รหัสนักศึกษา 6850301004</span>
  </div>
</footer>

<script>
  // JavaScript: ตรวจสอบ input ก่อน submit
  function validateGuestbook() {
    var name = document.getElementById('gbName').value.trim();
    var message = document.getElementById('gbMessage').value.trim();

    if (name === "") {
      alert("กรุณากรอกชื่อ");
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
