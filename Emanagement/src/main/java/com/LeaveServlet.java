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
import javax.servlet.http.HttpSession;

import com.mysql.cj.Session;

@WebServlet("/LeaveServlet")
public class LeaveServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    	HttpSession session = request.getSession();
    	String employeeid = (String) session.getAttribute("id");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");
        String reason = request.getParameter("comments");

        try {
            // Replace these values with your actual database information
            String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
            String dbUser = "root";
            String dbPassword = "Thakur";

            // Load the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish a connection
            try (Connection connection = DriverManager.getConnection(jdbcUrl, dbUser, dbPassword)) {
                // Create a prepared statement for insertion
                String sqlInsert = "INSERT INTO leaves (employee_id, start_date, end_date, status,comments) VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement preparedStatement = connection.prepareStatement(sqlInsert)) {
                    preparedStatement.setString(1, employeeid);
                    preparedStatement.setString(2, startDate);
                    preparedStatement.setString(3, endDate);
                    preparedStatement.setString(4, "pending");
                    preparedStatement.setString(5, reason);

                    // Execute the insert statement
                    preparedStatement.executeUpdate();
                }
            }

            // Redirect back to the form with a success message
            response.sendRedirect("Leave.jsp?success=true");
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            // Redirect back to the form with an error message
            response.sendRedirect("Leave.jsp?success=false");
        }
    }
}
