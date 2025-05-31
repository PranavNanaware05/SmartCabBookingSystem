<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cab Booking - Home</title>
   <link rel="stylesheet" type="text/css" href="style.css" />

    <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
   
    body {
            background-image: url('images/cab.jpg');
			
        }
       
    </style>
</head>
<body>
<%@ include file="Header.jsp" %>

    <div class="container">
        <h1>Welcome to Cab Booking Service</h1>
        <a href="register.jsp"><button>Register</button></a>
        <a href="login.jsp"><button>Login</button></a>
    </div>
  <!--  <img src='images/p1.jpg' border=2px width=100 height=80>  -->   

<%@ include file="Footer.jsp" %>
</body>
</html>
