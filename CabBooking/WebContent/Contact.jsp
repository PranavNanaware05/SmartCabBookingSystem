<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>CabGo - Contact Us</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" type="text/css" href="style.css" />
 <style>
     * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
 
    body {
      background: #121212;
      color: #f5f5f5;
      font-family: 'Poppins', sans-serif;
      margin: 0;
    }
    .container {
	padding: 60px;
	max-width: 600px;
	margin: auto;
	margin-top: 40px !important;
}
    h2 {
      color: #ffcc00;
      font-size: 32px;
      margin-bottom: 20px;
      text-align: center;
    }
    form {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }
    input, textarea {
      padding: 12px;
      border-radius: 8px;
      background: #1a1a1a;
      border: 1px solid #444;
      color: #fff;
    }
    textarea {
      height: 150px;
      resize: none;
    }
    button {
      padding: 12px;
      background: #ffcc00;
      color: #000;
      font-weight: 600;
      border: none;
      border-radius: 8px;
      cursor: pointer;
    }
    button:hover {
      background: #e6b800;
    }
    .contact-info {
      text-align: center;
      margin-top: 40px;
      color: #bbb;
    }
        footer {
      text-align: center;
      background: #FFC300;
      color: #777;
      padding: 20px 10px;
      margin-top: 20px;
    }
    .socials img {
      width: 30px;
      margin: 0 10px;
      opacity: 0.7;
      transition: 0.3s;
    }
    .socials img:hover { opacity: 1; transform: scale(1.1); }
  </style>
</head>
<body>

<%@ include file="Header.jsp" %>

<div class="container">
  <h2>Contact Us</h2>
  <form onsubmit="sendMessage(event)">
    <input type="text" id="name" placeholder="Your Name" required />
    <input type="email" id="email" placeholder="Your Email" required />
    <textarea id="message" placeholder="Your Message..." required></textarea>
    <button type="submit">Send Message</button>
  </form>

  <div class="contact-info">
    <p>📍 YCIS, Pwoai Naka, Sadar Bazar, Satara 415 001</p>
    <p>📞 +91 9423260203</p>
    <p>✉️ support@cabgo.com</p>
  </div>
</div>

<%@ include file="Footer.jsp" %> 
<script>
  function sendMessage(e) {
    e.preventDefault();
    alert("📨 Thank you for contacting CabGo! We’ll get back to you shortly.");
    document.querySelector("form").reset();
  }
</script>

</body>
</html>
