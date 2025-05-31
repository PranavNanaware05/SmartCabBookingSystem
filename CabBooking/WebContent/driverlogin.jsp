<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="Header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Driver Login - Cab Booking</title>
  <link rel="stylesheet" href="style.css" />
  
</head>

<body style="margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(to right, #000000, #333333); color: #222;">

  <div style="max-width: 420px; margin: 70px auto; background: #fffbe6; padding: 35px 45px; border-radius: 14px; box-shadow: 0 8px 25px rgba(0,0,0,0.3);">
    <h2 style="text-align: center; color: #f1c40f; font-size: 28px;">🚖 Driver Login</h2>

    <form action="driverLogin" method="post">
      <label style="display: block; margin-top: 25px; font-weight: bold; color: #333;">user_name</label>
      <input type="text" placeholder="Enter your name" name="username" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 6px; background: #fff;">

      <label style="display: block; margin-top: 20px; font-weight: bold; color: #333;">Password</label>
      <input type="password" placeholder="••••••" name="password" required style="width: 100%; padding: 12px; border-radius: 8px; border: 2px solid #f1c40f; margin-top: 6px; background: #fff;">

      <button type="submit" style="margin-top: 30px; width: 100%; background: #f1c40f; color: #000; padding: 14px; font-weight: bold; border: none; border-radius: 8px; font-size: 17px; cursor: pointer; transition: background 0.3s;">
        Login
      </button>
    </form>

    <p style="text-align: center; margin-top: 20px; font-size: 14px; color: #555;">
      Don't have an account? 
      <a href="driver_registration.jsp" style="color: #000; font-weight: bold; text-decoration: underline;">Register</a>
    </p>
  </div>
      
</body>
</html>
