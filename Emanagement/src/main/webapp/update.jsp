<%@ page import="java.sql.*, java.io.*, java.util.*, javax.mail.*, javax.mail.internet.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8"%>

<%
String eid = (String) session.getAttribute("id");
      int id = Integer.parseInt(eid);
   System.out.println(eid);
   
   
try {
    // Load the MySQL JDBC driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Replace "your_database_url", "your_username", and "your_password" with your MySQL connection details
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/ems", "root", "Thakur");

    // Retrieve data from the form
    int leaveId = Integer.parseInt(request.getParameter("leaveId"));
   
    String updatedStatus = request.getParameter("statusUpdate");

    // Update the database
    String updateQuery = "UPDATE leaves SET status = ? WHERE leave_id = ?";
    try (PreparedStatement preparedStatement = connection.prepareStatement(updateQuery)) {
        preparedStatement.setString(1, updatedStatus);
        preparedStatement.setInt(2, leaveId);
        int rowsAffected = preparedStatement.executeUpdate();

        if (rowsAffected > 0) {
            // Update successful, proceed to send email
            String emailQuery = "SELECT gmail FROM users WHERE employee_id = ?";
            try (PreparedStatement emailStatement = connection.prepareStatement(emailQuery)) {
                int employeeId =id; // Replace with the actual source for employeeId

                emailStatement.setInt(1, employeeId);
                ResultSet emailResult = emailStatement.executeQuery();

                if (emailResult.next()) {
                    String toAddress = emailResult.getString("gmail");

                    // Replace with your email configuration
                    String host = "smtp.gmail.com";
                    String username = "javatecher@gmail.com";
                    String password = "xrki oaxq atsy bqmr";

                    Properties props = new Properties();
                    props.put("mail.smtp.auth", "true");
                    props.put("mail.smtp.starttls.enable", "true");
                    props.put("mail.smtp.host", host);
                    props.put("mail.smtp.port", "587");

                    Session session1 = Session.getInstance(props,
                            new javax.mail.Authenticator() {
                                protected PasswordAuthentication getPasswordAuthentication() {
                                    return new PasswordAuthentication(username, password);
                                }
                            });

                    try {
                        Message message = new MimeMessage(session1);
                        message.setFrom(new InternetAddress(username));
                        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toAddress));
                        message.setSubject("Leave Status Update");
                        message.setText("Your leave with ID " + leaveId + " has been " + updatedStatus);

                        // Send email only if the status is "approved," "rejected," or "pending"
                        if ("approved".equalsIgnoreCase(updatedStatus) || "rejected".equalsIgnoreCase(updatedStatus) || "pending".equalsIgnoreCase(updatedStatus)) {
                            Transport.send(message);

                            // Show a pop-up window after sending the email
                            %>
                            <script>
                                alert("Email sent successfully!");
                            </script>
                            <%
                        }

                        // Redirect back to the main page after the update
                        response.sendRedirect("leaveManagement.jsp");
                    } catch (MessagingException e) {
                        // Handle email sending exception
                        e.printStackTrace();
                        response.getWriter().println("Email sending failed: " + e.getMessage());
                    }
                } else {
                    // Handle the case where no email is found for the employee
                    response.getWriter().println("Employee email not found.");
                }
            }
        } else {
            // No rows were updated, handle this scenario (e.g., leave not found)
            response.getWriter().println("Leave not found or update failed.");
        }
    }

    connection.close();
} catch (SQLException e) {
    // Handle SQL exceptions
    e.printStackTrace();
    response.getWriter().println("SQL Exception: " + e.getMessage());
} catch (Exception e) {
    // Handle other exceptions
    e.printStackTrace();
    response.getWriter().println("An unexpected error occurred: " + e.getMessage());
}
%>
