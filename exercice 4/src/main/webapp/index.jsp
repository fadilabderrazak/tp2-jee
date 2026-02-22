<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>age test</title>
</head>
<body>
 <form action="" method="get">
        Enter your age: <input type="number" name="age" required>
        <input type="submit" value="Check Status">
    </form>
<hr>
<c:if test="${not empty param.age}">
        
        <p>Your age is: <strong><c:out value="${param.age}" /></strong></p>
        <c:choose>
            <c:when test="${param.age >= 18}">
                <h3 style="color: green;">Result: Majeur</h3>
            </c:when>
            <c:otherwise>
                <h3 style="color: red;">Result: Mineur</h3>
            </c:otherwise>
        </c:choose>
        
    </c:if>

</body>
</html>