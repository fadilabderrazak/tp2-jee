<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<title>Exercise 3 - JSTL</title>
</head>
<body>

    <c:set var="nom" value="Anakin Skywalker" />

    <h2>JSTL Display</h2>

    <p>The name is: <c:out value="${nom}" /></p>

</body>
</html>