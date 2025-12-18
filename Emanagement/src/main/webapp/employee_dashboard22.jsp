<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Base64" %>
<%@ page import="java.nio.file.Paths" %>
<%@ page import="java.nio.file.Files" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Details</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
        }
        .navbar {
            background-color: #333;
            padding: 20px 10px;
            margin: 0 0 10px 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
        }
        .navbar h1 {
            color: #fff;
            margin: 0;
            font-size: 30px;
        }
        .button-container {
            margin-right: 20px;
        }
        .button {
            background-color: transparent;
            color: #fff;
            border: none;
            font-size: 20px;
            cursor: pointer;
            transition: color 0.3s ease;
        }
        .button:hover {
            color: #ccc;
        }
        .action-button {
            position: relative;
            display: inline-block;
            margin-right: 10px;
        }
        .action-button:hover .dropdown-content {
            display: block;
        }
        .dropdown-content {
            display: none;
            position: absolute;
            background-color: #f9f9f9;
            min-width: 160px;
            box-shadow: 0 8px 16px 0 rgba(0,0,0,0.2);
            z-index: 1;
            right: 0;
            top: 100%;
            border-radius: 5px;
        }
        .dropdown-content button {
            background-color: black;
            color: white;
            border: none;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
            width: 100%;
            text-align: left;
            cursor: pointer;
        }
        .dropdown-content button:hover {
            background-color: #333;
        }

        /* Employee Details Section Styles */
        .employee-details {
            margin-top: 80px; /* Adjust according to navbar height */
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
        }
        .employee {
            background-color: #fff;
            padding: 20px;
            margin: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            max-width: 300px;
            text-align: center;
        }
        .employee img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            margin-bottom: 20px;
            border: 4px solid #fff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table th, table td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }
        table th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>Employee Details</h1>
        <div class="button-container">
            <div class="action-button">
                <button class="button"><i class="fas fa-bars"></i></button>
                <div class="dropdown-content">
                    <button onclick="window.location.href='Leave.jsp'"> Apply Leave</button>
                    <button onclick="window.location.href='Project_submit.jsp'"> Project Status</button>
                    <button onclick="window.location.href='Login.html'">Logout</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Employee Details Section -->
    <div class="employee-details">
        <div class="employee">
            <%
                String id = (String) session.getAttribute("id");
                String name = null, num = null, job = null, dept = null, im = null;
                Connection conn = null;
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    String url = "jdbc:mysql://localhost:3306/ems";
                    String username = "root";
                    String password = "Thakur";
                    conn = DriverManager.getConnection(url, username, password);
                    PreparedStatement ps = conn.prepareStatement("select * from employee where employee_id = ?");
                    ps.setString(1, id);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        name = rs.getString("name");
                        num = rs.getString("contact_number");
                        job = rs.getString("job_title");
                        dept = rs.getString("department");
                        im = rs.getString("image");
                    }
                } catch (ClassNotFoundException | SQLException e) {
                    e.printStackTrace();
                } finally {
                    try {
                        if (conn != null && !conn.isClosed()) {
                            conn.close();
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
            <%
                String imageSrc = "";
                if (im != null && !im.isEmpty()) {
                    imageSrc = "data:image/jpeg;base64," + Base64.getEncoder().encodeToString(Files.readAllBytes(Paths.get(im)));
                }
            %>
            <img src="<%=imageSrc%>" alt="Employee Image">
            <table>
                <tr>
                    <th>ID</th>
                    <td><%=id%></td>
                </tr>
                <tr>
                    <th>Name</th>
                    <td><%=name%></td>
                </tr>
                <tr>
                    <th>Phone Number</th>
                    <td><%=num%></td>
                </tr>
               
                <tr>
                    <th>Department</th>
                    <td><%=dept%></td>
                </tr>
            </table>
        </div>
    </div>
</body>
</html>
