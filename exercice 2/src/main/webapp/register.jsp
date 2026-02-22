<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Contact Us</title>
</head>
<body>
    <h2>Contact Form</h2>
    
    <form action="ContactServlet" method="post">
        Name: <input type="text" name="nom"><br><br>
        Email: <input type="email" name="email"><br><br>
        Message: <br>
        <textarea name="message"></textarea><br><br>
        <input type="submit" value="Send">
    </form>
</body>
</html>