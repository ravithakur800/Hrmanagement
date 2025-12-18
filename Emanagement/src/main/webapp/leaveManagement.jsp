<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Leave Management</title>
         <style>
        body {
            font-family: Arial, sans-serif;
        }

        h2 {
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #4CAF50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        form {
            display: flex;
            align-items: center;
        }

        select {
            padding: 6px;
            margin-right: 10px;
        }

        input[type="submit"] {
            padding: 8px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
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
            padding: 25px 16px;
            text-decoration: none;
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
    </style>
    
     <script>
        function showPopup() {
            alert("Please check your email");
        }
    </script>
</head>
<body>
   
    
    <div class="navbar">
    <h1>Leave Management</h1>
    <div class="navbar-right">
       
        <a href="Leave.jsp">Apply Leave</a>
        <a href="Search.jsp">Search</a>
        <a href="Admin_Dashbord.html">Back to Dashbord</a>
         
       
    </div>
</div>
    <table border="1">
        <tr>
            <th>Leave ID</th>
            <th>Employee ID</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Status</th>
            <th>Comments</th>
            <th>Action</th>
        </tr>
        
        <%
            try {
                // Load the MySQL JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                // Replace "your_database_url", "your_username", and "your_password" with your MySQL connection details
                Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/ems", "root", "Thakur");
                
                Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery("SELECT * FROM leaves");

                while (resultSet.next()) {
                    int leaveId = resultSet.getInt("leave_id");
                    int employeeId = resultSet.getInt("employee_id");
                    String startDate = resultSet.getString("start_date");
                    String endDate = resultSet.getString("end_date");
                    String status = resultSet.getString("status");
                    String comments = resultSet.getString("comments");
        %>
                    <tr>
                        <td><%= leaveId %></td>
                        <td><%= employeeId %></td>
                        <td><%= startDate %></td>
                        <td><%= endDate %></td>
                        <td><%= status %></td>
                        <td><%= comments %></td>
                        <td>
                            <form action="update.jsp" method="post" onsubmit="showPopup()">
                                <select name="statusUpdate">
                                    <option value="approved">Approve</option>
                                    <option value="pending">Pending</option>
                                    <option value="rejected">Reject</option>
                                </select>
                                <input type="hidden" name="leaveId" value="<%= leaveId %>">
                                <input type="submit" value="Submit">
                            </form>
                        </td>
                    </tr>
        <%
                }
                resultSet.close();
                statement.close();
                connection.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
</body>
</html>
