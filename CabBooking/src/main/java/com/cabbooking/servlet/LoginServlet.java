package com.cabbooking.servlet;

import com.cabbooking.util.DBConnection;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String user = req.getParameter("username");
        String pass = req.getParameter("password");
    	RequestDispatcher rd;
        try {
        	Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db","root","pranav@123");
           
            PreparedStatement ps = con.prepareStatement("SELECT * FROM user WHERE username=? AND pass=?");
            ps.setString(1, user);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
            	HttpSession hs=req.getSession();
				hs.setAttribute("user", user);
            	
				rd=req.getRequestDispatcher("/Home_bookin.jsp");
				rd.forward(req, res);
            } else {
                res.getWriter().println("Invalid credentials");
            }
        } catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
