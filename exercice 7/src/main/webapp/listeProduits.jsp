<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Management</title>
</head>
<body>
 <h2>Product List</h2>

    <c:if test="${not empty erreur}">
        <p style="color:red">${erreur}</p>
    </c:if>

    <table border="1">
        <tr>
            <th>ID</th><th>Name</th><th>Price</th><th>Action</th>
        </tr>
        <c:forEach items="${sessionScope.listeProduits}" var="p">
            <tr>
                <td>${p.id}</td>
                <td>${p.nom}</td>
                <td>${p.prix} DH</td>
                <td><a href="GestionProduits?action=delete&id=${p.id}">Delete</a></td>
            </tr>
        </c:forEach>
    </table>

    <hr>
    <h3>Add New Product</h3>
    <form action="GestionProduits" method="post">
        Name: <input type="text" name="nom" required><br>
        Price: <input type="number" step="0.01" name="prix" required><br>
        <button type="submit">Add Product</button>
    </form>
</body>
</html>