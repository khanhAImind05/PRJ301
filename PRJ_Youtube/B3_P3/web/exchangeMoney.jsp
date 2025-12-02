<%-- 
    Document   : exchangeMoney
    Created on : Nov 25, 2025, 6:14:28 PM
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Exchange Money</h1>
        <form action='ExchangeServlet' method='post'>
            enter money(VND): <input type='text' name='vnd'></br>
            <input type="radio" name='exchange' value='usd'> to USD <input type="radio" name='exchange' value='yen'> to Yen </br>
            <input style='border:3px black solid; margin-left: 20px; width: 80px' type='submit' value='Change'>
        </form>
        <c:if test="${empty result}"><h1 style="color: red">${result}</h1></c:if>
        <c:if test="${not empty result}"><h1 style="color: green">${result}</h1></c:if>
    </body>
</html>
