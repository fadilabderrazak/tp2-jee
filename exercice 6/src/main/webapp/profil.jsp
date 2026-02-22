<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>useBean and JSTL</title>
</head>
<body>

    <jsp:useBean id="person" class="com.tp2.PersonBean" scope="session" />
    
    <jsp:setProperty name="person" property="*" />

    <h2>User Registration</h2>
    
    <form action="profil.jsp" method="post">
        First Name: <input type="text" name="firstName"><br><br>
        Last Name: <input type="text" name="lastName"><br><br>
        Age: <input type="number" name="age"><br><br>
        <input type="submit" value="Update Profile">
    </form>

    <hr>

    <h3>Current Profile Information:</h3>
    <p>First Name: <strong><c:out value="${person.firstName}" /></strong></p>
    <p>Last Name: <strong><c:out value="${person.lastName}" /></strong></p>
    <p>Age: <strong><c:out value="${person.age}" /></strong></p>


</body>
</html>