<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Admin Dashboard - CabGo</title>
    <style>
        body { background: #121212; color: #fff; font-family: Arial, sans-serif; }
        h2 { color: #ffcc00; text-align: center; margin-top: 20px; }
        table {
            width: 90%; margin: 30px auto; border-collapse: collapse; background: #1e1e1e;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
        }
        th, td {
            padding: 12px; border: 1px solid #333; text-align: center;
        }
        th { background: #2c2c2c; color: #ffcc00; }
        a.button {
            padding: 6px 12px;
            border-radius: 6px;
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            margin: 0 4px;
        }
        .delete-btn { background: red; }
        .confirm-btn { background: green; }
    </style>
</head>
<body>
    <h2>Registered Drivers</h2>
    <table>
        <tr>
            <th>ID</th><th>Registration date</th><th>Name</th><th>Address</th><th>Mobile NO</th>
            <th>email</th><th>password</th><th>vehicle no</th><th>vehicle photo</th><th>vehicle type</th>
            <th>capacity</th>
             <th>License No</th><th>License photo</th><th>Experience  (in years)</th><th>status</th>
        
        </tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db", "root", "pranav@123");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM driververification");


                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
             <td><%= rs.getString("registration_date") %></td>
            <td><%= rs.getString("user_name") %></td>
            <td><%= rs.getString("address") %></td>
            <td><%= rs.getString("mnumber") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("password") %></td>
            <td><%= rs.getString("vehicle_no") %></td>
            <td><%= rs.getString("vehicle_photo") %></td>
            <td><%= rs.getString("vehicle_type") %></td>
            <td><%= rs.getString("capacity") %></td>
            <td><%= rs.getString("license_number") %></td>
            <td><%= rs.getString("license_photo") %></td>
            <td><%= rs.getString("experience") %></td>
            
            <td>
                <a href="confirmDriver.jsp?id=<%= rs.getInt("id") %>" class="button confirm-btn"onclick="return confirm('Are you sure to confirm this driver?')">Confirm</a>
                <a href="deleteDriver.jsp?id=<%= rs.getInt("id") %>" class="button delete-btn"
                   onclick="return confirm('Are you sure to delete this driver?')">Delete</a>
            </td>
        </tr>
        <% } con.close(); } catch(Exception e) { out.print(e); } %>
    </table>

    <h2>Registered Users</h2>
    <table>
        <tr>
           <th>Registration ID</th> <th>Name</th><th>number</th><th>Email</th><th>Password</th><th>Status</th>
        </tr>
        <%
        
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db", "root", "pranav@123");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM user");

                while(rs.next()) {
        %>
        <tr>
             <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getString("number") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("pass") %></td>
            
            <td>
                <a href="confirmUser.jsp?id=<%= rs.getInt("id") %>" class="button confirm-btn"onclick="return confirm('Are you sure to confirm this user?')">Confirm</a>
                <a href="deleteUser.jsp?id=<%= rs.getInt("id") %>" class="button delete-btn"
                   onclick="return confirm('Are you sure to delete this user?')">Delete</a>
            </td>
        </tr>
        <% } con.close(); } catch(Exception e) { out.print(e); } %>
    </table>
    <div style="margin-top: 30px; text-align: center;">
      <a href="logout.jsp" style="background: #f1c40f; padding: 12px 20px; color: #000; border-radius: 8px; text-decoration: none; font-weight: bold;">Logout</a>
    </div>
</body>
</html>
