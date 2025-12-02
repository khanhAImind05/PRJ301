<%-- 
    Document   : welcome
    Created on : Nov 28, 2025, 11:14:24 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello User ${sessionScope.account.userName}</h1>
    </body>
</html>
