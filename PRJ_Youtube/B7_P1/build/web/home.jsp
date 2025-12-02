<%-- 
    Document   : home
    Created on : Nov 29, 2025, 5:59:22 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>HOME PAGE</title>
    </head>
    <body>
        <h1>THIS IS HOME PAGE!</h1>
        <h3><a href="add.jsp">Call file add.jsp</a></h3>
        <h3>Number of people access: ${sessionScope.count}</h3>
    </body>
</html>
