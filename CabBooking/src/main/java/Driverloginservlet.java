import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/driverLogin")
public class Driverloginservlet extends HttpServlet{

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		
		String user = req.getParameter("username");
        String pass = req.getParameter("password");
    	RequestDispatcher rd;
        try {
        	Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cab_db","root","pranav@123");
           
            PreparedStatement ps = con.prepareStatement("SELECT * FROM driver_registration WHERE user_name=? AND password=?");
            ps.setString(1, user);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
            	HttpSession hs=req.getSession();
				hs.setAttribute("user", user);
            	
				rd=req.getRequestDispatcher("viewdriver.jsp");
				rd.forward(req, res);
            } else {
                res.getWriter().println("Invalid credentials");
            }
        } catch (Exception e) {
            res.getWriter().println("Error: " + e.getMessage());
        }
	}

}
