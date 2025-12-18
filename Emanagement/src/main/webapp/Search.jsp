<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Employee</title>
    <!-- Add Bootstrap CSS (you can get it from https://getbootstrap.com/) -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: Arial, sans-serif;
        }

        .container {
            background-color: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            margin-top: 50px;
        }

        h2 {
            background-color: green;;
            color: #ffffff;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .search-form {
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
        }

        select, input, button {
            margin-bottom: 10px;
        }

        button {
            background-color: green;
            color: #ffffff;
        }
        .navbar {
            background-color: #333;
            overflow: hidden;
            padding: 15px;
        }

        .navbar a {
            float: left;
            display: block;
            color: #f2f2f2;
            text-align: center;
            padding: 25px 26px;
            text-decoration: none;
            font-size:20px;
        }

        .navbar a:hover {
            background-color: #ddd;
            color: black;
        }

        .navbar h1 {
            float: left;
            margin: 0;
            padding: 14px 16px;
            color: #f2f2f2;
        }

        .navbar-right {
            float: right;
        }

        table {
            margin-top: 20px;
        }
    </style>
</head>
<body>
   <div class="navbar">
    <h1>Search Employee</h1>
    <div class="navbar-right">
       
        
        
       <a href="Admin_Dashbord.html">Back to Dashboard</a>
       <a href="Login.html">Log Out</a>
       
    </div>
    </div>

    <div class="container">
        <h2 class="text-center">Select Search Type</h2>
        <form class="search-form" method="post" action="">
            <div class="form-group">
                <select class="form-control" name="searchType">
                    <option value="Employee_id">Employee ID</option>
                    <option value="name">Name</option>
                    <option value="contact_number">Contact Number</option>
                    <option value="job_title">Job Title</option>
                    <option value="Department">Department</option>
                </select>
            </div>
            <div class="form-group">
                <input type="text" class="form-control" name="searchTerm" placeholder="Enter search term">
            </div>
            <button type="submit" class="btn btn-primary" name="searchButton">Search</button>
        </form>

        <%-- Java code for handling the form submission --%>
        <%
            if (request.getParameter("searchButton") != null) {
                String searchType = request.getParameter("searchType");
                String searchTerm = request.getParameter("searchTerm");

                try {
                    // Load the JDBC driver
                    Class.forName("com.mysql.cj.jdbc.Driver");

                    // Connect to the database
                    String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
                    String jdbcUser = "root";
                    String jdbcPassword = "Thakur";
                    Connection connection = DriverManager.getConnection(jdbcUrl, jdbcUser, jdbcPassword);

                    // Execute the SQL query
                    String sql = "SELECT * FROM Employee WHERE " + searchType + " LIKE ?";
                    try (PreparedStatement statement = connection.prepareStatement(sql)) {
                        statement.setString(1, "%" + searchTerm + "%");

                        // Process the result set
                        try (ResultSet resultSet = statement.executeQuery()) {
                            if (resultSet.next()) {
        %>
                                <h2 class="text-center">Search Results</h2>
                                <table class="table table-bordered table-striped">
                                    <thead>
                                        <tr>
                                            <th>Employee ID</th>
                                            <th>Name</th>
                                            <th>Contact Number</th>
                                            <th>Job Title</th>
                                            <th>Department</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% do { %>
                                            <tr>
                                                <td><%= resultSet.getInt("employee_id") %></td>
                                                <td><%= resultSet.getString("name") %></td>
                                                <td><%= resultSet.getString("contact_number") %></td>
                                                <td><%= resultSet.getString("job_title") %></td>
                                                <td><%= resultSet.getString("department") %></td>
                                            </tr>
                                        <% } while (resultSet.next()); %>
                                    </tbody>
                                </table>
        <%
                            } else {
        %>
                                <p class="text-center">No results found.</p>
        <%
                            }
                        }
                    }

                    // Close the database connection
                    connection.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        %>
    </div>

    <!-- Add Bootstrap JS (optional) -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
