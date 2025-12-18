<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Leave Result</title>
</head>
<body>

<%
    
    String employeeid = (String) session.getAttribute("id");
    String startDate = request.getParameter("startDate");
    String endDate = request.getParameter("endDate");
    String reason = request.getParameter("reason");

    String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
    String dbUser = "root";
    String dbPassword = "Thakur";

    Connection connection = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        connection = DriverManager.getConnection(jdbcUrl, dbUser, dbPassword);

        String sqlInsert = "INSERT INTO leaves (employee_id, start_date, end_date, status, comments) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement preparedStatement = connection.prepareStatement(sqlInsert)) {
            preparedStatement.setString(1, employeeid);
            preparedStatement.setString(2, startDate);
            preparedStatement.setString(3, endDate);
            preparedStatement.setString(4, "pending");
            preparedStatement.setString(5, reason);

            preparedStatement.executeUpdate();
        }

        // Redirect back to the form with a success message
        response.sendRedirect("Leave.jsp?success=true");
    } catch (ClassNotFoundException | SQLException e) {
        e.printStackTrace();
        // Redirect back to the form with an error message
        response.sendRedirect("Leave.jsp?success=false");
    } finally {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
%>

</body>
</html>
