<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSTL Loops</title>
</head>
<body>
 <h2>Add a Name to the List</h2>
 <%
        ArrayList<String> nameList = (ArrayList<String>) session.getAttribute("myNames");
        if (nameList == null) {
            nameList = new ArrayList<String>();
            session.setAttribute("myNames", nameList);
        }
        String nameToAdd = request.getParameter("newName");
        if (nameToAdd != null && !nameToAdd.trim().isEmpty()) {
            nameList.add(nameToAdd);
        }
    %>

    <form action="names.jsp" method="post">
        Name: <input type="text" name="newName" required>
        <input type="submit" value="Add to List">
    </form>

    <hr>

    <h3>Current List:</h3>
    <ul>
        <c:forEach items="${sessionScope.myNames}" var="n">
            <li><c:out value="${n}" /></li>
        </c:forEach>
    </ul>

    <form action="names.jsp" method="get">
        <input type="hidden" name="clear" value="true">
        <% 
           if(request.getParameter("clear") != null) { 
               session.removeAttribute("myNames"); 
               response.sendRedirect("names.jsp");
           } 
        %>
        <input type="submit" value="Reset List" style="background-color: #ffcccc;">
    </form>
</body>
</html>