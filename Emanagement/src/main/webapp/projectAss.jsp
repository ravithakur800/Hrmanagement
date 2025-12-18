<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assign Project to Employee</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f8f7; /* Light green */
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .navbar {
            background-color: #333;
            overflow: hidden;
            width: 100%;
            padding: 15px 0;
        }
        .navbar a {
            float: right;
            display: block;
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
            width: 350px;
            background-color: #fff;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-top: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: blue;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: red;
        }
        input[type="text"], select, input[type="date"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        input[type="submit"], input[type="button"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            width: 100%;
        }
        input[type="submit"]:hover, input[type="button"]:hover {
            background-color: red;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="Admin_Dashbord.html">Back</a>
        <a href="Projectstatus_dashboard.jsp">Check Status</a>
        <a href="fetchEmpdet.jsp" onclick="checkEmployeeDetails()">Check Employee ID</a>
    </div>

    <form id="projSucces" action="" method="post">
        <h2>Assign Project to Employee</h2>
        <label for="employeename">Employee Name:</label>
        <input type="text" name="employeename" id="employeename" required >
        <label for="employeeid">Employee ID:</label>
        <input type="text" name="employeeid" id="employeeid" required>
        <label for="projectname">Project Name:</label>
        <input type="text" name="projectname" id="projectname" required>
        <label for="assigningdate">Assign on:</label>
        <input type="date" name="assigningdate" id="assigningdate" required>
        <label for="lastdate">Submit on:</label>
        <input type="date" name="lastdate" id="lastdate" required >
        <input type="submit" value="Assign Project">
    </form>

    <% 
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            // Retrieve form data
            String employeeName = request.getParameter("employeename");
            String employeeIdParam = request.getParameter("employeeid");
            int employeeId = 0; // default value

            if (employeeIdParam != null && !employeeIdParam.isEmpty()) {
                try {
                    employeeId = Integer.parseInt(employeeIdParam);
                } catch (NumberFormatException e) {
                    // Handle parsing error
                    out.println("<p>Error: Invalid employee ID format.</p>");
                    return; // Exit from processing further
                }
            } else {
                // Handle empty or null employee ID
                out.println("<p>Error: Employee ID cannot be empty.</p>");
                return; // Exit from processing further
            }

            String projectName = request.getParameter("projectname");
            String assigningDate = request.getParameter("assigningdate");
            String submissionDate = request.getParameter("lastdate");

            // Database connection parameters
            String url = "jdbc:mysql://localhost:3306/ems";
            String user = "root";
            String password = "Thakur";

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                // Load the MySQL JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Establish a connection to the database
                conn = DriverManager.getConnection(url, user, password);

                // SQL query to insert data into projectassign table
                String sql = "INSERT INTO projectassign(employeename, employeeid, projectname, assigningdate, submissiondate) VALUES (?, ?, ?, ?, ?)";

                // Create a prepared statement
                pstmt = conn.prepareStatement(sql);

                // Set parameters
                pstmt.setString(1, employeeName);
                pstmt.setInt(2, employeeId);
                pstmt.setString(3, projectName);
                pstmt.setString(4, assigningDate);
                pstmt.setString(5, submissionDate);

                // Execute the query
                pstmt.executeUpdate();

                // Provide feedback to the user
                response.sendRedirect("projSucces.jsp?employeename=" + employeeName + "&employeeid=" + employeeId);


            } catch (Exception e) {
                // Handle any errors
                out.println("<p>Error: " + e.getMessage() + "</p>");
            } finally {
                // Close resources
                try {
                    if (pstmt != null) {
                        pstmt.close();
                    }
                    if (conn != null) {
                        conn.close();
                    }
                } catch (SQLException ex) {
                    // Handle SQL exception
                    out.println("<p>Error closing database connection: " + ex.getMessage() + "</p>");
                }
            }
        }
    %>
</body>
</html>
