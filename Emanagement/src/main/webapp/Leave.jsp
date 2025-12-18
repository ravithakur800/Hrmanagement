<%@ page import="java.sql.*" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<!-- ... rest of your code ... -->

<head>
    <title>Leave Application</title>
    <style>
        body {
            background-color: #f5f5f5;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        .header {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 20px;
            margin-bottom: 20px;
			display:flex;
			justify-content: space-between;
        }
		.header>div{
			margin:25px 50px;
		}
        .leave-form {
            width: 60%;
            margin: 20px auto;
            background-color: white;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            padding: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #555555;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 8px;
            box-sizing: border-box;
            border: 1px solid #cccccc;
            border-radius: 4px;
        }

        .button {
            padding: 10px;
            cursor: pointer;
            background-color: #4caf50;
            color: white;
            border: none;
            border-radius: 4px;
        }

        .button:hover {
            background-color: #45a049;
        }

        table {
            width: 60%;
            margin: 20px auto;
            background-color: white;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        th, td {
            border: 1px solid #dddddd;
            text-align: left;
            padding: 8px;
        }

        th {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <div class="header">
        <h2>Leave Application</h2>
		<div onclick="location='employee_dashboard22.jsp'"> Back-to-dashboard</div>
    </div>

    <%-- Leave application form --%>
    <div class="leave-form">
        <form action="LeaveServlet" method="post" id="leaveForm">
            <div class="form-group">
                <label for="startDate">Start Date:</label>
                <input type="date" id="startDate" name="startDate" required>
            </div>
            <div class="form-group">
                <label for="endDate">End Date:</label>
                <input type="date" id="endDate" name="endDate" required>
            </div>
            <div class="form-group">
                <label for="comments">Comments:</label>
                <textarea id="comments" name="comments" rows="4" required></textarea>
            </div>
            <button type="submit" class="button" onclick="submitForm()">Send</button>
        </form>
    </div>

    <%-- Display leave history table --%>
    <%
		String id=(String)session.getAttribute("id");
		session.setAttribute("id",id);
        Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String jdbcUrl = "jdbc:mysql://localhost:3306/ems";
            String username = "root";
            String password = "Thakur";

            connection = DriverManager.getConnection(jdbcUrl, username, password);
            statement = connection.createStatement();

            String query = "SELECT * FROM leaves where employee_id="+id;
            resultSet = statement.executeQuery(query);
    %>

    <table>
        <tr>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Status</th>
            <th>Comments</th>
        </tr>
        <% while (resultSet.next()) { %>
            <tr>
                <td><%= resultSet.getDate("start_date") %></td>
                <td><%= resultSet.getDate("end_date") %></td>
                <td><%= resultSet.getString("status") %></td>
                <td><%= resultSet.getString("comments") %></td>
            </tr>
        <% } %>
    </table>

    <%-- Close database resources --%>
    <%
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (resultSet != null) {
                    resultSet.close();
                }
                if (statement != null) {
                    statement.close();
                }
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    %>

    <script>
        function submitForm() {
            // Add logic to submit the form data (e.g., use AJAX to send data to a servlet)
            // For now, let's just alert the form data
            var startDate = document.getElementById("startDate").value;
            var endDate = document.getElementById("endDate").value;
            var comments = document.getElementById("comments").value;

            alert("Start Date: " + startDate + "\nEnd Date: " + endDate + "\nComments: " + comments);
        }
    </script>
</body>
</html>