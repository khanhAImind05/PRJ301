<%-- 
    Document   : menu
    Created on : Nov 29, 2025, 10:07:36 PM
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>MENU</title>
    </head>
    <body>
        <h1>Menu</h1>
        <div>
            <a href="userTask">User Task</a> || <a href="sellerTask">Seller Task</a> || <a href="LoginServlet">Login</a> 
            <c:if test="${sessionScope.account != null}">
                || <a href="infor">User Info</a> || <a href="logout">Logout</a>
            </c:if>
            
        </div>
    </body>
</html>
