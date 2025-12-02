<%-- 
    Document   : displayProduct
    Created on : Nov 26, 2025, 6:56:46 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <div style="text-align: center">
            <h1>Display Product</h1> 
            <table border="1px">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Release Date</th>
                    <th>Describe</th>
                    <th>Image</th>
                    <th>Name</th>
                </tr>
                <c:set var="list" value="${requestScope.productList}"></c:set>
                <c:if test="${empty list}">
                    <h1 style="color: red">No products</h1>
                </c:if>
                <c:forEach items="${requestScope.productList}" var="i">
                    <tr>
                        <td>${i.id}</td>
                        <td>${i.name}</td>
                        <td>${i.quantity}</td>
                        <td>${i.price}</td>
                        <td>${i.releaseDate}</td>
                        <td>${i.describe}</td>
                        <td><img src="${pageContext.request.contextPath}/image/${i.image}" width="50px" height="50px"></td>
                        <td>${i.category.name}</td>
                    </tr>
                </c:forEach>

            </table>
        </div>
    </body>
</html>
