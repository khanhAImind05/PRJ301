<%-- 
    Document   : home
    Created on : Nov 27, 2025, 8:15:37 PM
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
        <h1>This is request: ${requestScope.name}</h1>
        <h1>This is session: ${sessionScope.fu}</h1>
    </body>
</html>
