<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Send Notification</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
         #sign{
        	font-size: 25px;
        	padding: 10px 25px;
        	border-radius:20px;
           
            margin-right:40px;
            }

        header {
            background-color: #8B4513; /* Brown background color */
            color: #fff;
            padding: 10px;
            width: 100%;
            text-left: center;
            position: fixed;
            top: 0;
            left: 0;
            z-index: 1000;
        }

        .container {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            width: 300px;
            text-align: center;
            margin-top: 60px; /* Adjusted margin to make space for the fixed header */
        }

        h2 {
            color: #333;
        }

        form {
            display: flex;
            flex-direction: column;
        }

        label {
            margin-top: 10px;
            color: #555;
        }

        input,
        textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 16px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
            transition: border-color 0.3s ease;
        }

        input[type="submit"] {
            background-color: #4caf50;
            color: #fff;
            cursor: pointer;
            border: none;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: red;
        }

        .error-message {
            color: red;
        }

        .notification-message {
            color: green;
        }

        .back-to-dashboard {
            background-color: #8B4513; /* Brown background color */
            color: #fff;
           
            border: none;
          
            border-radius: 4px;
           
            margin-left: 1200px;
           
        }
    </style>
</head>
<body>

    <header>
        <h1>Notification</h1>
        <button id="sign" class="back-to-dashboard" onclick="location='Admin_Dashbord.html'">Back to Dashboard</button>
    </header>

    <div class="container">
        <h2>Send Notification</h2>

        <form action="sendNotification" method="post">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="4" required></textarea>
            <input type="submit" value="Send Notification">
        </form>

        <c:if test="${not empty requestScope.errorMessage}">
            <p class="error-message">${requestScope.errorMessage}</p>
        </c:if>
        
        <c:if test="${not empty requestScope.notificationMessage}">
            <p class="notification-message">${requestScope.notificationMessage}</p>
        </c:if>
    </div>

</body>
</html>
