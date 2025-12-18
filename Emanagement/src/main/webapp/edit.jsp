<%
    String employeeIdParam = request.getParameter("employeeId");

    // Check if employeeId is not present or empty
    if (employeeIdParam == null || employeeIdParam.isEmpty()) {
        // If not a valid edit request, redirect to index.jsp
        response.sendRedirect("EmployeeData.jsp");
        return; // Stop further processing
    }

    // You can also fetch other parameters if needed
    String name = request.getParameter("name");
    String contact = request.getParameter("contact");
    String jobTitle = request.getParameter("jobTitle");
    String department = request.getParameter("department");
%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Employee</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        form {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 300px;
            text-align: center; /* Center text within the form */
        }

        h1 {
            color: #333;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            text-align: left; /* Align labels to the left */
        }

        input {
            width: 100%;
            padding: 8px;
            margin-bottom: 16px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type="submit"] {
            background-color: #4caf50;
            color: #fff;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <form action="UpdateEmployee" method="post">
        <input type="hidden" name="employeeId" value="${param.employeeId}">
        <h1>Edit Employee</h1>
        <label for="name">Name:</label>
        <input type="text" name="name" value="${param.name}" required>
        <label for="contact">Contact:</label>
        <input type="text" name="contact" value="${param.contact}" required>
        <label for="jobTitle">Job Title:</label>
        <input type="text" name="jobTitle" value="${param.jobTitle}" required>
        <label for="department">Department:</label>
        <input type="text" name="department" value="${param.department}" required>
       
        <input type="submit" value="Update">
    </form>
</body>
</html>
