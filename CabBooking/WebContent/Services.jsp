<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>CabGo - Services</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" type="text/css" href="style.css" />
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

    body {
      background: #121212;
      color: #f5f5f5;
      font-family: 'Poppins', sans-serif;
      margin: 0;
      padding: 0;
    }

    .container {
      padding: 60px;
      text-align: center;
      max-width:100%;
    }
    h2 {
      color: #ffcc00;
      font-size: 32px;
      margin-bottom: 10px;
    }
    .services {
      display: flex;
      justify-content: center;
      gap: 30px;
      flex-wrap: wrap;
      margin-top: 40px;
    }
    .service-card {
      background: #2a2a2a;
      border-radius: 12px;
      padding: 30px;
      width: 250px;
      transition: 0.3s;
    }
    .service-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 10px 25px rgba(255, 204, 0, 0.2);
    }
    .service-card img {
      width: 70px;
      margin-bottom: 15px;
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
  <h2>Our Services</h2>
  <p>Choose from a wide range of services that suit your travel needs.</p>
  <div class="services">
    <div class="service-card">
      <img src="images/airport.png" />
      <h4>Airport Transfers</h4>
      <p>Hassle-free airport pickups and drop-offs, 24/7.</p>
    </div>
    <div class="service-card">
      <img src="images/road.png" />
      <h4>Outstation Rides</h4>
      <p>Plan weekend getaways and long trips at affordable prices.</p>
    </div>
    <div class="service-card">
      <img src="images/business.png" />
      <h4>Corporate Travel</h4>
      <p>Professional cabs for your business travel needs.</p>
    </div>
    <div class="service-card">
      <img src="images/family--v2.png" />
      <h4>Daily Commute</h4>
      <p>Safe and affordable daily rides to work or college.</p>
    </div>
    <div class="service-card">
      <img src="images/driver.png" />
      <h4>Hire a Driver</h4>
      <p>Hire verified drivers to drive your car for a day or more.</p>
    </div>
  </div>
</div>
<%@ include file="Footer.jsp" %> 
</body>
</html>
