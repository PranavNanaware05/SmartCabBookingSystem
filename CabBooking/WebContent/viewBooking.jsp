<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cab Bookings</title>
    <link rel="stylesheet" href="style.css" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body {
            background-image: url('images/cab.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-attachment: fixed;
             
        }
        .container {
            background: rgba(255, 255, 255, 0.9);
            width: 90%;
            margin: 50px auto;
            padding: 30px;
            border-radius: 10px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
           
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
           color:black;
        }
        th {
            background-color: #f4f4f4;
            color: #333;
            
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>
<%@ include file="Header.jsp" %>

<div class="container">
    <h2 >Your Cab Bookings</h2>
    <table>
        <tr>
            <th>id</th>
            <th>Date</th>
            <th>Time</th>
            <th>Pickup</th>
            <th>Drop</th>
            <th>No. of Persons</th>
            <th>Distance</th>
            
        
        	<% 
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db", "root", "pranav@123");
                    System.out.print("driver loaded");       			                
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM cab_booking where user_name=?");
                    HttpSession hs = request.getSession();
                    String User = (String) hs.getAttribute("user");
                    ps.setString(1,User);
                    ResultSet rs = ps.executeQuery();
                    System.out.print("Query Executed");  
                    boolean hasData = false;
                    while (rs.next()) 
                    {
                        //System.out.println("Satara");  
                        hasData = true;
        	%>
				        <tr>
				            <td><%= rs.getInt(1)    %></td>
				            <td><%= rs.getString(2) %></td>
				            <td><%= rs.getString(3) %></td>
				            <td><%= rs.getString(4) %></td>
				            <td><%= rs.getString(5) %></td>
				            <td><%= rs.getString(6) %></td>
				            <td><%= rs.getString(7) %></td>				            
				        </tr>
				    <%
                    }
                    if (!hasData) 
                    {
        			%>
        			<tr><td colspan="8">No bookings found.</td></tr>
        			<%
                    }
                    rs.close();
                    ps.close();
                    con.close();
                } catch (Exception e) { %> 	<tr><td colspan="8">Error: <%= e.getMessage() %></td></tr>
       		 <%
                }
             %>
    </table>
</div>

<%@ include file="Footer.jsp" %>
</body>
</html>
