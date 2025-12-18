<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Project Status</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f8f7; /* Light green */
            margin: 0;
            padding: 0;
        }
        .navbar {
            background-color: #333;
            overflow: hidden;
            padding: 15px;
            color: #f2f2f2;
        }
        .navbar h1 {
            float: left;
            margin: 0;
            padding: 14px 16px;
        }
        .navbar a {
            float: right;
            color: #f2f2f2;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
        }
        .navbar a:hover {
            background-color: #ddd;
            color: black;
        }
        form {
            width: 400px;
            background-color: #fff;
            padding: 30px;
            margin: 20px auto;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: Blue;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: green;
        }
        input[type="text"], select {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        select {
            appearance: none;
            -webkit-appearance: none;
            -moz-appearance: none;
            background-image: url('data:image/svg+xml;utf8,<svg fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path d="M6 9l6 6 6-6"/></svg>');
            background-repeat: no-repeat;
            background-position: right 10px top 50%;
            background-size: 24px auto;
        }
        input[type="submit"] {
            background-color: red;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
            transition: background-color 0.3s;
        }
        input[type="submit"]:hover {
            background-color: yellow;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>Project Status Dashboard</h1>
        <a href="Login.html">LogOut</a>
        <a href="employee_dashboard22.jsp">Back</a>
        <a href="ProjectedEmployee.jsp">Check Project Id </a>
       
        
    </div>

    <% 
        String employeeId = request.getParameter("projectid");
        String status = request.getParameter("status");
        
        if (status != null && employeeId != null) {
            // JDBC URL, username, and password of MySQL server
            String url = "jdbc:mysql://localhost:3306/ems";
            String user = "root";
            String password = "Thakur";

            // SQL query to update data in the table
            String sql = "UPDATE projectassign SET status = ? WHERE projectid = ?";

            try (Connection conn = DriverManager.getConnection(url, user, password);
                 PreparedStatement statement = conn.prepareStatement(sql)) {
                statement.setString(1, status);
                statement.setString(2, employeeId);

                // Execute the query
                int rowsAffected = statement.executeUpdate();

                if (rowsAffected > 0) {
                	out.println("<h2 style=\"color: green;\">Status updated successfully</h2>");

                } else {
                	out.println("<h2 style=\"color: red;\">Project ID not found or error updating status.</h2>");

                }
            } catch (SQLException ex) {
                ex.printStackTrace();
                out.println("<h3>Error updating status.</h3>");
            }
        }
    %>

    <form action="" method="post">
        <h2>Update Project Status</h2>
        <label for="employeeId">Project ID:</label>
        <input type="text" name="projectid" id="employeeId" required>
        <label for="status">Status:</label>
        <select name="status" id="status" required>
           
            <option value="incomplete">Incomplete</option>
            <option value="complete">Complete</option>
            <option value="workInProgress">Work in Progress</option>
        </select>
        <input type="submit" value="Update Status">
    </form>
</body>
</html>
