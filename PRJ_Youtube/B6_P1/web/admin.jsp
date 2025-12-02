<%-- 
    Document   : admin
    Created on : Nov 28, 2025, 11:51:47 AM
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
        <h1>Hello admin ${sessionScope.account.userName}</h1>
        <c:forEach var="i" items="${pageScope.request.cookies}">
            ${i.name}-${i.value}
        </c:forEach>
    </body>
</html>
