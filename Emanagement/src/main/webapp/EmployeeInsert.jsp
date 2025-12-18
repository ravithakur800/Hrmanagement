<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*,com.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
		String contact=(String)session.getAttribute("contact");
		String email=(String)session.getAttribute("email");
		String empuser=(String)session.getAttribute("user");
		String emppass=(String)session.getAttribute("pass");
		String emprole=(String)session.getAttribute("role");
		
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection conn=DatabaseConnection.getConnection();
		 ResultSet resultset;
		 int employeeId;
		String query = "select * from employee where contact_number=?";
         try {
        	 PreparedStatement preparedStatement = conn.prepareStatement(query);
        	 
            // preparedStatement.setString(1, empid);
             preparedStatement.setString(1, contact);
             
            resultset= preparedStatement.executeQuery();
            if(resultset.next()){
            	employeeId=resultset.getInt("employee_id");
            	
            	String insertUserQuery = "INSERT INTO users (gmail, username, password, role, employee_id) VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement pst = conn.prepareStatement(insertUserQuery)) {
                	pst.setString(1, email);
                	pst.setString(2, empuser);
                	pst.setString(3, emppass);
                	pst.setString(4, emprole);
                	pst.setInt(5, employeeId);

                	pst.executeUpdate();
                }
            }
            response.sendRedirect("EmployeeData.jsp");
         }
         catch(Exception e)
         {
        	 e.printStackTrace();
        	 out.print(e.getMessage());
         }
         
%>

</body>
</html>