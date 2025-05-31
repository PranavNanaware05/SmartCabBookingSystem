<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db", "root", "pranav@123");

        
        PreparedStatement ps1 = con.prepareStatement("UPDATE driververification SET status = 'confirmed' WHERE id = ?");
        ps1.setInt(1, id);
        ps1.executeUpdate();

        
        PreparedStatement ps2 = con.prepareStatement("SELECT * FROM driververification WHERE id = ?");
        ps2.setInt(1, id);
        ResultSet rs = ps2.executeQuery();

        
        if (rs.next()) {
            PreparedStatement ps3 = con.prepareStatement(
                "INSERT INTO driver_registration (id,registration_date,user_name,address,mnumber, email,password,vehicle_no,vehicle_photo,vehicle_type, capacity,license_number, license_photo,experience) VALUES (?, ?,?, ?, ?, ?, ?,?,?,?,?,?,?,?)"
            );
            ps3.setInt(1, rs.getInt("id"));
            ps3.setString(2,rs.getString( "registration_date"));
            ps3.setString(3,rs.getString( "user_name"));
            ps3.setString(4,rs.getString("address"));
            ps3.setString(5,rs.getString("mnumber"));
            ps3.setString(6,rs.getString("email"));
            ps3.setString(7,rs.getString("password"));
            ps3.setString(8,rs.getString("vehicle_no"));
            ps3.setString(9,rs.getString("vehicle_photo"));
            ps3.setString(10,rs.getString("vehicle_type"));
            ps3.setString(11,rs.getString("capacity"));
            ps3.setString(12,rs.getString("license_number"));
            ps3.setString(13,rs.getString("license_photo"));
            ps3.setString(14,rs.getString("experience"));
            
            ps3.executeUpdate();
        }

        con.close();
        response.sendRedirect("viewadmin.jsp"); // Replace with your actual dashboard file name
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
