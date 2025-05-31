

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class driver
 */
@WebServlet("/registerDriver")
public class driver extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    

	
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		    String reg_date = req.getParameter("regdate");
	        String user_name = req.getParameter("name");
	        String address = req.getParameter("address");
	        String mnumber = req.getParameter("number");
	        String email = req.getParameter("email");
	        String password = req.getParameter("password");
	        String vehicle_no= req.getParameter("vehicle_no");
	        String vehicle_photo= req.getParameter("vehicle_photo");
	        String vehicle_type= req.getParameter("vehicle_type");
	        String capacity = req.getParameter("capacity");
	        String license_number = req.getParameter("lno");
	        String license_photo = req.getParameter("lphoto");
	        String experience = req.getParameter("exp");
	        
	        PrintWriter pw=resp.getWriter();
	      

	        try {
	        	Class.forName("com.mysql.cj.jdbc.Driver");
	            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db","root","pranav@123");
	            PreparedStatement ps = con.prepareStatement("INSERT INTO driververification(registration_date,user_name,address ,mnumber,email,password,vehicle_no,vehicle_photo,vehicle_type,capacity,license_number,license_photo,experience) VALUES(?, ?,?,?,?,?,?,?,?,?,?,?,?)");
	            ps.setString(1, reg_date);
	            ps.setString(2, user_name);
	            ps.setString(3, address);
	            ps.setString(4, mnumber);
	            ps.setString(5, email);
	            ps.setString(6, password );
	            ps.setString(7, vehicle_no);
	            ps.setString(8, vehicle_photo);
	            ps.setString(9, vehicle_type);
	            ps.setString(10, capacity );
	            ps.setString(11,license_number);
	            ps.setString(12,license_photo);
	            ps.setString(13, experience);
	            
	            
	            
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
	            resp.getWriter().println("Error: " + e.getMessage());
	        }

	}

}
