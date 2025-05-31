<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%@ page import="java.sql.*" %>
<%
    HttpSession hs = request.getSession(false); // Fetch session if exists
    if (session != null) {
        session.invalidate(); // Destroy session
    }
    response.sendRedirect("login.jsp"); // Redirect to login page
%>
