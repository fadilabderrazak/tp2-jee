<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.tp2.beans.ContactBean" %>
<!DOCTYPE html>
<html>
<head>
<title>Confirmation</title>
</head>
<body>
    <h2>Message Received!</h2>
    <%
        ContactBean cb = (ContactBean) request.getAttribute("userContact");
    %>
    
    <p>Thank you <strong><%= cb.getName() %></strong>.</p>
    <p>We received your message: <em><%= cb.getMessage() %></em></p>
    <p>A reply will be sent to: <%= cb.getEmail() %></p>
    
    <a href="register.jsp">Back to form</a>
</body>
</html>