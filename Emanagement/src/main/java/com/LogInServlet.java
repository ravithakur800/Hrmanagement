package com;

import java.io.IOException;
import java.sql.*;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.*;
import javax.servlet.http.*;

public class LogInServlet  extends HttpServlet {
	
	private static final long serialVersionUID = 1L;

	public void doPost(HttpServletRequest req, HttpServletResponse res)throws IOException, ServletException {
		
		PrintWriter out = res.getWriter();
		res.setContentType("text/html");
		//HttpSession session=req.getSession();
		// String x= (String)session.getAttribute("email");

         String mail = req.getParameter("username");
		
        String pas =  req.getParameter("pass");
	

        Connection conn = null;

        try {
            // Load the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connection URL and credentials
            String url = "jdbc:mysql://localhost:3306/ems";
            String username = "root";
            String password = "Thakur";

            // Establish the connection
            conn = DriverManager.getConnection(url, username, password);

            PreparedStatement ps = conn.prepareStatement("select employee_id,role from users where username=? and password =?");
  	      //System.out.println("3");
  	      ps.setString(1,mail);
  	      ps.setString(2,pas);
  	      
  	      ResultSet  rs = ps.executeQuery();
  	     if(rs.next())
  	     {
		  	      String role=rs.getString("role");
		  	      String id=rs.getString("employee_id");
		  	      //if(rs.next())
		  	      if(role.equals("admin"))
		  	      {
		  	    	
		  	    	 res.sendRedirect("Admin_Dashbord.html");
		  	    
		  	      }
		  	      else{
		  	    	 // out.println("");
		  	    
		  	    	  HttpSession session =req.getSession();
		  	    	  session.setAttribute("id", id);
		  	    	 res.sendRedirect("employee_dashboard22.jsp");
		  	    	  System.out.println(id);
		  	    	  
		  	      }
		            
		            // Perform database operations here...
  	     }else
  	     {
  	    	out.println("<a href=Login.html> TRY AGAIN </a");
  	     }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            out.println("Error: " + e.getMessage());
        } finally {
            try {
                // Close the connection in the finally block to ensure it's always closed
                if (conn != null && !conn.isClosed()) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }	
	
	}
	
}
