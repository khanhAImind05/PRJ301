<%-- 
    Document   : input
    Created on : Nov 27, 2025, 8:23:15 PM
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
        <h1>Enter form</h1>
        <form action="inputServlet">
            Enter full name: <input type="text" name="name"><br/>
            <input type="submit" value="Submit">
        </form>
        <h2>Inputted List</h2>
        <h3 style="color: chocolate">${sessionScope.FU}</h3>
        <h3>
            <c:set var="c" value="0"></c:set>
            <c:forEach items="${sessionScope.names}" var="i">
                <c:set var="c" value="${c+1}"></c:set>
                ${c}. ${i}<br/>
            </c:forEach>
        </h3>
    </body>
</html>
