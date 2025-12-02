<%-- 
    Document   : welcome
    Created on : Nov 24, 2025, 6:06:13 PM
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
        <% String userName = (String) request.getAttribute("userName");%>
        <h1 style='color: green'>Hello <%= userName %>!</h1>
    </body>
</html>
