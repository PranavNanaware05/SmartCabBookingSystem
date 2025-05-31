package com.cabbooking.servlet;
import com.cabbooking.util.DBConnection;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/book")
public class BookCabServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        //String user = (String) req.getSession().getAttribute("username");
		HttpSession session=req.getSession();
		 String date = req.getParameter("date");
		 String time = req.getParameter("time");
		 String pickup = req.getParameter("pickup");
		 String drop = req.getParameter("drop");
		 String person = req.getParameter("person");
        String distance = req.getParameter("distance");
        String user = (String) session.getAttribute("user");
        System.out.println("User = " + user);
        try { Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db","root","pranav@123");
            PreparedStatement ps = con.prepareStatement("INSERT INTO cab_booking(booking_date, booking_time, pickup_location,drop_location ,no_of_person,distance, user_name) VALUES(?,?, ?,?,?,?,?)");
            PrintWriter pw=res.getWriter();
            //ps.setString(1, user);
            ps.setString(1,date);
            ps.setString(2, time);
            ps.setString(3, pickup);
            ps.setString(4, drop);
            ps.setString(5, person);
            ps.setString(6, distance);
            ps.setString(7, user);
            int a=ps.executeUpdate();
            //res.sendRedirect("viewBooking.jsp");
            if(a==0)
            {
            	pw.print("<body>");
            	pw.print("<h2 style='color:red'>booking failed</h2>");
            	
            	pw.print("</body>");
            } 
            else
            {
            	pw.print("<body>");
            	pw.print("<h2 style='color:green'>booking successfull</h2>");
            	
            	pw.print("</body>");
            } 
            	con.close();
        } catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
    }
}
