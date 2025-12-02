<%-- 
    Document   : update
    Created on : Nov 26, 2025, 11:33:05 AM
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
        <div style="text-align: center">
            <h1>Update Category</h1>
            <c:set var="c" value="${requestScope.category}"></c:set>
                <form action="updateServlet" method="post">
                    Enter ID: <input type="number" readonly name="id" value="${c.id}"></br>
                Enter new name: <input type="text" name="name" value="${c.name}"></br>
                Enter new describe: <input type="text" name="describe" value="${c.describe}"></br>
                <input type="submit" value="UPDATE"/>
            </form>
        </div>
    </body>
</html>
