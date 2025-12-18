<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <title>Employee List</title>
  <!-- Include your CSS styles if needed -->
  <style>
    table {
      border-collapse: collapse;
      width: 100%;
      margin-top: 40px;
      background-color: gold;
      text-align: center;
    }

    th, td {
      border: 1px solid black;
      padding: 10px;
    }

    th {
      background-color: red;
      text-align:center;
    }

    .actions {
      text-align: center;
    }

    .add-new-employee-button {
      color: dark red;
      float: left;
      padding:15px;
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
        
        .emp{
            border: 1px solid;
            background-color: gainsboro;
            margin: 30px 600px 0px 600px;
            padding: 20px; 
            text-align:center;           
        }
  </style>
</head>
<body>

	<div class="navbar">
    <h1>Employee Management</h1>
    <div class="navbar-right">
       
        <a href="#">Employee Management</a>
        <a href="leaveManagement.jsp">Leaves Management</a>
       <!--   <a href="Search.jsp">Search</a> -->
       <a href="Admin_Dashbord.html">Back to Dashboard</a>
       
    </div>
</div>
 

  <div class="emp" onclick="location='Addemp.html'" name="addEmployee" value="ADD NEW EMPLOYEE">
    
       Add New Employee
    
  </div>

  <table>
    <thead>
      <tr>
        <th>Employee_id</th>
        <th>Name</th>
        <th>Contact</th>
        <th>Job_Title</th>
        <th>Department</th>
       
        <th>Action</th>
        <th> Update</th>
      </tr>
    </thead>

    <%
      PreparedStatement ps;
      Connection conn;

      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/ems";
        String username = "root";
        String password = "Thakur";
        conn = DriverManager.getConnection(url, username, password);

        ps = conn.prepareStatement("select * from employee");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
    %>
          <tr>
            <td><%= rs.getInt("employee_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("contact_number") %></td>
            <td><%= rs.getString("job_title") %></td>
            <td><%= rs.getString("department") %></td>
             
            <td class='actions'>
            
              <form action='DeleteModifyEmp' method='post'>
                <input type='hidden' name='employeeId' value='<%= rs.getInt("employee_id") %>'>
                <input type='hidden' name='name' value='<%= rs.getString("name") %>'>
                <input type='hidden' name='contact' value='<%= rs.getString("contact_number") %>'>
                <input type='hidden' name='jobTitle' value='<%= rs.getString("job_title") %>'>
                <input type='hidden' name='department' value='<%= rs.getString("department") %>'>
                 
                
                <input type='submit' name='delete' value='Delete'>
              </form>
            </td>
            <td class='actions'>
              <a href='edit.jsp?employeeId=<%= rs.getInt("employee_id") %>&name=<%= rs.getString("name") %>&contact=<%= rs.getString("contact_number") %>&jobTitle=<%= rs.getString("job_title") %>&department=<%= rs.getString("department") %>'>Edit</a>
            </td>
          </tr>
    <%
        }
      } catch (Exception ae) {
        ae.printStackTrace();
      }
    %>
  </table>
</body>
</html>
