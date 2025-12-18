<%@ page import="java.io.*" %>
<%@ page import="java.nio.file.Paths" %>
<%@ page import="java.nio.file.Path" %>
<%@ page import="java.nio.file.Files" %>
<%@ page import="java.nio.file.StandardCopyOption" %>
<%@ page import="java.nio.file.NoSuchFileException" %>

<%
    // Retrieve the image file name from the session attribute
    String imageFileName = (String) session.getAttribute("imageFileName");
    String imagePath = getServletContext().getRealPath("/") + "uploads/" + imageFileName;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Display Image</title>
</head>
<body>
    <img src="<%= request.getContextPath() %>/uploads/<%= imageFileName %>" alt="Employee Image" class="employee-image">
</body>
</html>
