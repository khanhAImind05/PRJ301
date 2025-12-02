<%-- 
    Document   : home
    Created on : Nov 29, 2025, 11:03:31 AM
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
        <h1>Cookies List</h1>
        <c:forEach items="${pageContext.request.cookies}" var="i">
            ${i.name}-${i.value}<br/>
        </c:forEach>
    </body>
</html>
