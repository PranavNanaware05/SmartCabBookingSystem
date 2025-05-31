<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Driver Profile - Cab Booking</title>
  <link rel="stylesheet" href="style.css" />
</head>

<body style="margin: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(to right, #000000, #333333); color: #222;">


 <%
try {
	String user = request.getParameter("username");
	String pass = request.getParameter("password");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db","root","pranav@123");
       System.out.println("connection created");
    PreparedStatement pstmt = con.prepareStatement("select * from driver_registration where user_name=? and password=?");
    System.out.println("Driver Loaded");
    pstmt.setString(1, user);
    pstmt.setString(2, pass);
        
    ResultSet rs = pstmt.executeQuery();

    if(rs.next()) {
%>
   
    
    <div style="max-width: 700px; margin: 60px auto; background: #fffbe6; padding: 40px 50px; border-radius: 14px; box-shadow: 0 8px 25px rgba(0,0,0,0.3);">
    <h2 style="text-align: center; color: #f1c40f; font-size: 28px;">👤 Driver Information</h2>
    
    <div style="margin-top: 30px;">
      <div style="display: flex; flex-wrap: wrap; gap: 20px;">

        <!-- Left Column -->
        <div style="flex: 1 1 45%;">
          <div style="margin-bottom: 18px;">
            <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Registration date:</strong>
            <div style="color: #000;"><%=rs.getString("registration_date")%></div>
          </div>
            <strong style="color: #333;">Driver Name:</strong>
            <div style="color: #000;"><%=rs.getString("user_name")%></div>
          </div>
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Address:</strong>
            <div style="color: #000;"><%=rs.getString("address")%></div>
          </div>
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Phone Number:</strong>
            <div style="color: #000;"><%=rs.getString("mnumber")%></div>
          </div>
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Email:</strong>
            <div style="color: #000;"><%=rs.getString("email")%></div>
          </div>
       

        <div style="margin-bottom: 18px;">
            <strong style="color: #333;">password:</strong>
            <div style="color: #000;"><%=rs.getString("password")%></div>
          </div>
        </div>
        <!-- Right Column -->
        <div style="flex: 1 1 45%;">
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Vehicle Number:</strong>
            <div style="color: #000;"><%=rs.getString("vehicle_no")%></div>
          </div>
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Vehicle Capacity:</strong>
            <div style="color: #000;"><%=rs.getString("capacity")%></div>
          </div>
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">License Number:</strong>
            <div style="color: #000;"><%=rs.getString("license_number")%></div>
          </div>
          <div style="margin-bottom: 18px;">
            <strong style="color: #333;">Experience (years):</strong>
            <div style="color: #000;"><%=rs.getString("experience")%></div>
          </div>
        </div>
      </div>
    </div>

    <div style="margin-top: 30px; text-align: center;">
      <a href="logout.jsp" style="background: #f1c40f; padding: 12px 20px; color: #000; border-radius: 8px; text-decoration: none; font-weight: bold;">Logout</a>
    </div>
  </div>
    
<%
    } else {
%>
    <h3 style="color: red; text-align: center;">Login failed! Incorrect username or password.</h3>
<%
    }
    con.close(); // Close connection
} catch(Exception e) {
    out.println("<h3 style='color: red;'>Error: " + e.getMessage() + "</h3>");
    e.printStackTrace();
}
%>
