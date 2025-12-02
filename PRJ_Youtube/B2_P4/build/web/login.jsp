<%-- 
    Document   : login
    Created on : Nov 24, 2025, 5:45:06 PM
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
        <h1>Login Form</h1>
        <%
            String error = "";
            if(request.getAttribute("error") != null){
                 error = (String) request.getAttribute("error");
            }
        %>
        <h1 style='color: red'><%= error %></h1>
        <form action='login' method='post'>
            User name: <input type="text" name="user"></br>
            Password: <input type="text" name="password" style='margin-left: 7px'></br>
            <input type="submit" value="Login">
        </form>
    </body>
</html>
