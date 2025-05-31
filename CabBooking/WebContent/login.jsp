<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page language="java" %>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="style.css" />
    <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
    </style>
</head>
<body style="background-image: url('images/cab.jpg');">
	<%@ include file="Header.jsp" %>

    <div class="container">
        <h2>Login</h2>
        <form action="login" method="post">
            <input type="text" name="username" placeholder="Username" required /><br>
            <input type="password" name="password" placeholder="Password" required /><br>
            <button type="submit">Login</button>
            <div>
            Don't have an account? <a href="register.jsp">Register here</a>
        </div>
        </form>
    </div>
    <%@ include file="Footer.jsp" %>
    
</body>
</html>
