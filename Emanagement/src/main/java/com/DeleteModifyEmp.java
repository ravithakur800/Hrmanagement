package com;

//DeleteModifyEmp.jav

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

@WebServlet("/DeleteModifyEmp")
public class DeleteModifyEmp extends HttpServlet {
 private static final long serialVersionUID = 1L;

 protected void doPost(HttpServletRequest request, HttpServletResponse response)
         throws ServletException, IOException {
     String deleteKey = request.getParameter("delete");
     String employeeIdStr = request.getParameter("employeeId");
     String name = request.getParameter("name");

     if (deleteKey != null && deleteKey.equals("Delete")) {
         int employeeId = Integer.parseInt(employeeIdStr);

         // Database deletion logic
         if (deleteEmployeeFromDatabase(employeeId)) {
             // Redirect to the appropriate page after successful deletion
             response.sendRedirect("EmployeeData.jsp");
         } else {
             // Redirect to an error page if deletion fails
             response.sendRedirect("admin.html");
         }
     } else {
         // Handle other actions (e.g., Edit) or redirect to an error page
         response.sendRedirect("admin.html");
     }
 }

 private boolean deleteEmployeeFromDatabase(int employeeId) {
     String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
     String username = "root";
     String password = "Thakur";

     try {
         Class.forName("com.mysql.cj.jdbc.Driver");
         Connection conn = DriverManager.getConnection(jdbcUrl, username, password);

         // Delete the employee record from the database
         String sql = "DELETE FROM employee WHERE employee_id = ?";
         try (PreparedStatement ps = conn.prepareStatement(sql)) {
             ps.setInt(1, employeeId);
             int rowsAffected = ps.executeUpdate();

             // Close resources
             ps.close();
             conn.close();

             // Check if deletion was successful
             return rowsAffected > 0;
         }
     } catch (ClassNotFoundException | SQLException e) {
         e.printStackTrace(); // Handle exceptions appropriately in your application
         return false;
     }
 }
}
