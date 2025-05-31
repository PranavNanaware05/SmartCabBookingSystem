package com.cabbooking.servlet;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String user = req.getParameter("username");
        String number = req.getParameter("contact");
        String email = req.getParameter("email");
        String pass = req.getParameter("password");
        PrintWriter pw=res.getWriter();
      

        try {
        	Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db","root","pranav@123");
            PreparedStatement ps = con.prepareStatement("INSERT INTO user(username,number,email ,pass) VALUES(?, ?,?,?)");
            ps.setString(1, user);
            ps.setString(2, number);
            ps.setString(3, email);
            ps.setString(4, pass);
            int a=ps.executeUpdate();
            //res.sendRedirect("login.jsp");
            if(a>0)
            {    pw.print("<body>");
            	pw.print("<h3>Registration Successfull<h3>");
            	pw.print("</body>");
            }
            else
            {    pw.print("<body>");
            	pw.print("<h3>Registration failed<h3>");
            	pw.print("</body>");
            }
        } catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
