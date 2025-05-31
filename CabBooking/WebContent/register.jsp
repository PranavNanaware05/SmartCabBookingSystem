<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page language="java" %>
<html>
<head>
<meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" href="style.css" />
    <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
    </style>
</head>
<body style="background-image: url('images/cab.jpg');">
	<%@ include file="Header.jsp" %>
    <div class="container">
        <h2>Register</h2>
        <form action="register" method="post">
            <input type="text" name="username" placeholder="Username" required /><br>
            <input type="text" name="contact" placeholder="contact" required /><br>
            <input type="email" name="email" placeholder="email" required /><br>
            <input type="password" name="password" placeholder="Password" required /><br>
            <button type="submit">Register</button>
            <div>
            have an account? <a href="login.jsp">Login here</a>
        </div>
        </form>
    </div>
	<%@ include file="Footer.jsp" %>
</body>
</html>
