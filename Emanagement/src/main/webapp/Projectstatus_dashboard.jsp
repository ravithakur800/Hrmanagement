<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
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
            background-color: red;
            color: black;
            font-size:20px;
            
        }
        .success-message {
            margin-top: 50px;
            text-align: center;
            font-size: 24px;
            color: red;
        }

        .container {
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 20px;
            color: red;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #f2f2f2;
            color : blue;
        }

        tr:hover {
            background-color: green;
        }
    </style>
</head>
<body>
 <div class="navbar">
       
        <a href="projectAss.jsp">Back</a>
    </div>

<div class="container">
    <h1>Employee  Project List</h1>
    <table>
        <tr>
            <th>Project ID</th>
            <th>Project Name</th>
            <th>Employee ID</th>
            <th>Employee Name</th>
            <th>Submit Date</th>
            <th>Status</th>
        </tr>
        <% 
            try {
                // JDBC URL, username, and password for connecting to MySQL
                String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
                String username = "root";
                String password = "Thakur";

                // Load the MySQL JDBC driver
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Connect to the MySQL database
                Connection conn = DriverManager.getConnection(jdbcUrl, username, password);

                // SQL query to fetch all employee IDs and names
                String sql = "SELECT projectid,projectname, employeeid, employeename,submissiondate,status FROM projectassign";
                PreparedStatement statement = conn.prepareStatement(sql);
                ResultSet result = statement.executeQuery();

                // Iterate over the result set and display employee IDs and names in the table
                while (result.next()) {
                	 String proid = result.getString("projectid");
                	 String proname = result.getString("projectname");
                    String empid = result.getString("employeeid");
                    String name = result.getString("employeename");
                    String subdate = result.getString("submissiondate");
                    String status = result.getString("status");
        %>
                    <tr>
                        <td><%= proid %></td>
                        <td><%= proname %></td>
                        <td><%=  empid %></td>
                        <td><%=  name %></td>
                        <td><%=  subdate %></td>
                        <td><%=  status %></td>
                    </tr>
        <%
                }
                // Close the database connection
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
</div>

</body>
</html>
