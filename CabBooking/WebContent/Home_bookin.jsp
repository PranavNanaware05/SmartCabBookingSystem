<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">

  <title>Cab Booking Dashboard</title>
   <link rel="stylesheet" href="style.css" />
     
</head>
<body style="margin:0; padding:0; font-family:Arial, sans-serif; background-image: url('https://cdn.pixabay.com/photo/2016/06/01/18/43/taxi-1429571_1280.png'); background-size: cover; background-repeat: no-repeat; background-position: center; height: 100vh; display: flex; justify-content: center; align-items: center;">
 <%@ include file="Header.jsp" %>
  <div style="background-color: rgba(255, 255, 255, 0.9); padding: 40px; border-radius: 20px; text-align: center; box-shadow: 0 0 20px rgba(0,0,0,0.3);">
    <h1 style="margin-bottom: 30px; color: #333;">Welcome to Cab Booking</h1>
    
    <button onclick="window.location.href='bookCab.jsp'" style="padding: 15px 30px; margin: 10px; font-size: 16px; background-color: #ffcc00; border: none; border-radius: 10px; cursor: pointer; box-shadow: 2px 2px 5px rgba(0,0,0,0.2);">
      🚕 Book Cab
    </button>

    <button onclick="window.location.href='viewBooking.jsp'" style="padding: 15px 30px; margin: 10px; font-size: 16px; background-color: #00ccff; border: none; border-radius: 10px; cursor: pointer; box-shadow: 2px 2px 5px rgba(0,0,0,0.2);">
      📄 View Booking
    </button>
  </div>

</body>
</html>
