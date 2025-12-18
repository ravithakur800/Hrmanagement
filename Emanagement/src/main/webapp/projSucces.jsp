<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Success</title>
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
        .success-message {
            margin-top: 50px;
            text-align: center;
            font-size: 24px;
            color: red;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="projectAss.jsp">Back</a>
    </div>

    <div class="success-message">
        <h1>Project assigned successfully to  ID :<%= request.getParameter("employeename") %><br></h1>
         <h2> Name: <%= request.getParameter("employeeid") %></h2>
    </div>
</body>
</html>
