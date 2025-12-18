<%@ page import="javax.mail.MessagingException, javax.activation.DataHandler" %>
<%@ page import="com.OtpService" %>

<%
    try {
        String userEmail = (String) session.getAttribute("email");

        if (userEmail == null || userEmail.isEmpty()) {
            throw new RuntimeException("User email not found in the session.");
        }

        // Generate OTP
        String otp = OtpService.generateOTP();
        session.setAttribute("otp",otp);

        // Send OTP to user's email
        OtpService.sendOtpToEmail(userEmail, otp);

        // Forward to the verification page
        request.getRequestDispatcher("otp_Verification.jsp").forward(request, response);

    } catch (MessagingException e) {
        e.printStackTrace();
        out.println("Error sending OTP. Please try again later.");
    } catch (Exception e) {
        e.printStackTrace();
        out.println("Error: " + e.getMessage());
    }
%>
