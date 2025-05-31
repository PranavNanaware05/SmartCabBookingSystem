<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>CabGo - Night Mode</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" type="text/css" href="style.css" />
 
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
    body { background: #121212; color: #f5f5f5; }
    a { text-decoration: none; color: inherit; }


    .hero {
      display: flex;
      justify-content: space-between;
      padding: 80px 60px;
      background: linear-gradient(to right, #1e1e1e, #2b2b2b);
    }
    .hero img { width: 450px; animation: float 3s ease-in-out infinite; }
    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }
    .hero-text { max-width: 500px; }
    .hero-text h2 { font-size: 40px; margin-bottom: 20px; }
    .hero-text p { font-size: 18px; margin-bottom: 30px; color: #bbb; }
    .hero-text button {
      padding: 12px 25px;
      font-size: 16px;
      background: #ffcc00;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      color: #000;
      font-weight: 600;
    }

    .section {
      padding: 60px;
      text-align: center;
    }
    .section h3 {
      font-size: 28px;
      margin-bottom: 20px;
      color: #ffcc00;
    }
    .section p { max-width: 700px; margin: 0 auto 40px; color: #aaa; }

    .features, .services, .drivers {
      display: flex;
      justify-content: center;
      gap: 30px;
      flex-wrap: wrap;
    }
    .card {
      background: #2a2a2a;
      padding: 30px;
      border-radius: 16px;
      width: 260px;
      transition: 0.3s;
      box-shadow: 0 0 0 transparent;
    }
    .card:hover {
      transform: translateY(-10px);
      box-shadow: 0 10px 25px rgba(255, 204, 0, 0.2);
    }
    .card img { width: 70px; margin-bottom: 15px; }
    .card h4 { color: #ffcc00; margin-bottom: 10px; }

    .booking-form input {
      padding: 12px;
      border: 1px solid #444;
      background: #111;
      color: #fff;
      border-radius: 6px;
      width: 220px;
      margin: 5px;
    }
    .booking-form input::placeholder { color: #888; }
    .booking-form button {
      background: #ffcc00;
      border: none;
      padding: 12px 25px;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      font-weight: 600;
      color: #000;
    }

    .newsletter {
      background: #181818;
      padding: 40px;
    }
    .newsletter input {
      padding: 10px;
      border-radius: 6px;
      border: none;
      width: 250px;
      margin-right: 10px;
      background: #222;
      color: #fff;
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
  <!--  <header>
    <h1>CabGo</h1>
    <nav>
      <a href="#">Home</a>
      <a href="#">Book</a>
      <a href="Services.jsp">Services</a>
      <a href="#">Drivers</a>
      <a href="Contact.jsp">Contact</a>
    </nav>
  </header>

   Hero -->
  <section class="hero">
    <div class="hero-text">
      <h2>Book a Cab Instantly</h2>
      <p>Reliable, affordable rides at your fingertips. Anytime. Anywhere.</p>
      <button onclick="document.querySelector('.booking-form').scrollIntoView({behavior:'smooth'})">Book Now</button>
    </div>
    <img src="images/cab.jpg" alt="Cab Graphic">
  </section>

  <!-- How it works -->
  <section class="section">
    <h3>How It Works</h3>
    <p>Booking a ride with CabGo is quick and easy. Just enter your pickup and drop details, select your ride type, and go!</p>
    <div class="features">
      <div class="card">
        <img src="images/Location.png" />
        <h4>Select Location</h4>
        <p>Enter your pickup and destination location.</p>
      </div>
      <div class="card">
        <img src="images/car--v1.png" />
        <h4>Choose Ride</h4>
        <p>Select cab type - sedan, mini, SUV or luxury.</p>
      </div>
      <div class="card">
        <img src="images/checked--v1.png" />
        <h4>Confirm & Ride</h4>
        <p>Confirm your booking and enjoy the ride!</p>
      </div>
    </div>
  </section>

  <!-- Services -->
  <section class="section" style="background:#1c1c1c;">
    <h3>Our Services</h3>
    <div class="services">
      <div class="card">
        <img src="images/airport.png" />
        <h4>Airport Rides</h4>
        <p>On-time pickups and drop to all major airports.</p>
      </div>
      <div class="card">
        <img src="images/road.png" />
        <h4>Outstation Trips</h4>
        <p>Comfortable long-distance rides at low fares.</p>
      </div>
      <div class="card">
        <img src="images/businesswoman.png" />
        <h4>Corporate Travel</h4>
        <p>Professional cabs for business meetings & more.</p>
      </div>
    </div>
  </section>

  <!-- Driver Benefits -->
  <section class="section">
    <h3>Drive With CabGo</h3>
    <p>Join thousands of drivers who earn with CabGo every day. Flexible hours, fast payments, and 24/7 support.</p>
    <div class="drivers">
      <div class="card">
        <img src="images/money.png" />
        <h4>Weekly Earnings</h4>
        <p>Get paid weekly with bonuses and incentives.</p>
      </div>
      <div class="card">
        <img src="images/clock--v1.png" />
        <h4>Flexible Hours</h4>
        <p>Drive when you want, set your own schedule.</p>
      </div>
      <div class="card">
        <img src="images/customer-support.png" />
        <h4>24/7 Support</h4>
        <p>We're here anytime you need help on the road.</p>
      </div>
    </div>
  </section>

  <!-- Booking Section -->
  <section class="section booking-form" style="background:#222;">
    <h3>Book Your Ride</h3>
    <input type="text" placeholder="Pickup Location" id="pickup">
    <input type="text" placeholder="Drop Location" id="drop">
    <input type="datetime-local" id="time">
    <button onclick="confirmBooking()">Confirm Ride</button>
  </section>

<%@ include file="Footer.jsp" %> 
  <!-- JS -->
  <script>
    function confirmBooking() {
      const pickup = document.getElementById('pickup').value;
      const drop = document.getElementById('drop').value;
      const time = document.getElementById('time').value;

      if (pickup && drop && time) {
        alert(`🚖 Cab booked from "${pickup}" to "${drop}" at ${time}.`);
      } else {
        alert("Please fill all the booking details!");
      }
    }
  </script>

</body>
</html>
