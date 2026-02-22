<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exercise 1 - JSP Tags</title>
</head>
<body>

    <h1>User Information</h1>
    <p>Current Date and Time: <%= new java.util.Date() %></p>

    <%  
        String name = "John Doe";
        int age = 25;
        String address = "123 Java Street, Casablanca";
    %>
    
    <p><strong>Name:</strong> <%= name %></p>
    <p><strong>Age:</strong> <%= age %> years old</p>
    <p><strong>Address:</strong> <%= address %></p>

</body>
</html>