<%@ page import="java.sql.*" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db", "root", "pranav@123");
        PreparedStatement ps = con.prepareStatement("UPDATE user SET status = 'confirmed' WHERE id = ?");
        ps.setInt(1, id);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("viewadmin.jsp");
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>