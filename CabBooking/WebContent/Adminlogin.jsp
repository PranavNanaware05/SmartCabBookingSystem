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
	<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    String validUsername = "admin";
    String validPassword = "adminpass";

    if (username != null && password != null) {
        if (validUsername.equals(username) && validPassword.equals(password)) {
            response.sendRedirect("viewadmin.jsp");
        } else {
%>
            <script>
                alert("Invalid username or password!");
            </script>
<%
        }
    }
%>


    <div class="container">
        <h2> Admin Login</h2>
        <form  method="post">
            <input type="text" name="username" placeholder="username" required /><br>
            <input type="password" name="password" placeholder="password" required /><br>
            <button type="submit">Login</button>
        </form>
    </div>
    <%@ include file="Footer.jsp" %>
    
</body>
</html>
