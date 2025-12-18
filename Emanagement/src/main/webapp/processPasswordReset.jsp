<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.io.*,com.DatabaseConnection" %>

<%
    // Check if the user is logged in (email stored in the session)
    String userEmail = (String) session.getAttribute("email");

    if (userEmail == null || userEmail.isEmpty()) {
        response.sendRedirect("login.jsp"); // Redirect to login page if not logged in
    } else {
        // Get the new password from the form
        String newPassword = request.getParameter("newPassword");

        // Placeholder database connection details
       
       

        try {
            // Load the JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish the database connection
            Connection connection = DatabaseConnection.getConnection();

            // Update the password in the users table
            String updateQuery = "UPDATE users SET password = ? WHERE gmail = ?";
            try (PreparedStatement preparedStatement = connection.prepareStatement(updateQuery)) {
                preparedStatement.setString(1, newPassword);
                preparedStatement.setString(2, userEmail);
                preparedStatement.executeUpdate();
            }

            // Close the database connection
            connection.close();

            // Redirect to a success page or homepage
            response.sendRedirect("passwordResetSuccess.jsp");
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            out.println("Error updating password. Please try again later.");
        }
    }
%>
