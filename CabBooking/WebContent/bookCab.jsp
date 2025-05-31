<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page language="java" %>
<html>
<head>
    <title>Book Cab</title>
    <link rel="stylesheet" href="style.css" />
	<style>
	* { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
   	</style>

</head>
<body style="background-image: url('images/cab.jpg');">
	<%@ include file="Header.jsp" %>
    <div class="container">
        <h2>Book Your Cab</h2>
        <form action="book" method="post">
            <input type="date" name="date" placeholder="date" required /><br>
            <input type="time" name="time" placeholder="time" required /><br>
            <input type="text" name="pickup" placeholder="pickup Location" required /><br>
            <input type="text" name="drop" placeholder="Drop Location" required /><br>
            <input type="text" name="person" placeholder="No of Person" required /><br>
            <input type="text" name="distance" placeholder="distance" required /><br>
            <button type="submit">Book Now</button>
        </form>
    </div>
    <br><br><br><br><br><br><br>
<%@ include file="Footer.jsp" %>

</body>
</html>
