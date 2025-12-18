package com;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateEmployee")
public class UpdateEmployee extends HttpServlet {
 private static final long serialVersionUID = 1L;

 protected void doPost(HttpServletRequest request, HttpServletResponse response)
         throws ServletException, IOException {
     int employeeId = Integer.parseInt(request.getParameter("employeeId"));
     String name = request.getParameter("name");
     String contact = request.getParameter("contact");
     String jobTitle = request.getParameter("jobTitle");
     String department = request.getParameter("department");

     // Database update logic
     if (updateEmployeeInDatabase(employeeId, name, contact, jobTitle, department)) {
         // Redirect to the appropriate page after successful update
         response.sendRedirect("EmployeeData.jsp");
     } else {
         // Redirect to an error page if update fails
         response.sendRedirect("admin.jsp");
     }
 }

 private boolean updateEmployeeInDatabase(int employeeId, String name, String contact, String jobTitle, String department) {
     String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
     String username = "root";
     String password = "Thakur";

     try {
         Class.forName("com.mysql.cj.jdbc.Driver");
         Connection conn = DriverManager.getConnection(jdbcUrl, username, password);

         // Update the employee record in the database
         String sql = "UPDATE employee SET name=?, contact_number=?, job_title=?, department=? WHERE employee_id=?";
         try (PreparedStatement ps = conn.prepareStatement(sql)) {
             ps.setString(1, name);
             ps.setString(2, contact);
             ps.setString(3, jobTitle);
             ps.setString(4, department);
             ps.setInt(5, employeeId);

             int rowsAffected = ps.executeUpdate();

             // Close resources
             ps.close();
             conn.close();

             // Check if update was successful
             return rowsAffected > 0;
         }
     } catch (ClassNotFoundException | SQLException e) {
         e.printStackTrace(); // Handle exceptions appropriately in your application
         return false;
     }
 }
}

