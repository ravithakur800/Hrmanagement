package com;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.mysql.cj.Session;

@WebServlet("/EmployeeInsertServlet")
@MultipartConfig
public class EmployeeInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	String email = request.getParameter("mail");
        String empid = request.getParameter("employeeid");
        String empname = request.getParameter("name");
        String empcont = request.getParameter("contact");
        String empjob = request.getParameter("jobtitle");
        String empdept = request.getParameter("department");
        //String empuserid = request.getParameter("userid");
        String empuser = request.getParameter("username");
        String emppass = request.getParameter("password");
        String emprole = request.getParameter("role");

        Part filePart = request.getPart("image");
        String fileName = extractFileName(filePart);

        try (InputStream fileContent = filePart.getInputStream()) {
            Path tempFile = Files.createTempFile("temp-image", ".jpg");
            Files.copy(fileContent, tempFile, StandardCopyOption.REPLACE_EXISTING);

            // Store the image file name in the session attribute
            request.getSession().setAttribute("imageFileName", tempFile.getFileName().toString());

            try (Connection connection = getConnection()) {
                String insertEmployeeQuery = "INSERT INTO employee ( name, contact_number, job_title, department, image) VALUES ( ?, ?, ?, ?, ?)";
                try (PreparedStatement preparedStatement = connection.prepareStatement(insertEmployeeQuery)) {
                   // preparedStatement.setString(1, empid);
                    preparedStatement.setString(1, empname);
                    preparedStatement.setString(2, empcont);
                    preparedStatement.setString(3, empjob);
                    preparedStatement.setString(4, empdept);
                    preparedStatement.setString(5, tempFile.toString());

                    preparedStatement.executeUpdate();
                }
                HttpSession session=request.getSession();
                	session.setAttribute("contact", empcont);
                	session.setAttribute("email", email);
                	session.setAttribute("user", empuser);
                	session.setAttribute("pass", emppass);
                	session.setAttribute("role", emprole);
                response.sendRedirect("EmployeeInsert.jsp?contact=");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().println("Error inserting data into the database.");
        }
    }

    private String extractFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] items = contentDisposition.split(";");
        for (String item : items) {
            if (item.trim().startsWith("filename")) {
                return item.substring(item.indexOf("=") + 2, item.length() - 1);
            }
        }
        return "";
    }

    protected Connection getConnection() throws SQLException {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/ems";
            String username = "root";
            String password = "Thakur";
            connection = DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return connection;
    }
}
