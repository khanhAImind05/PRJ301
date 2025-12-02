<%-- 
    Document   : addCategory
    Created on : Nov 25, 2025, 11:00:32 PM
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
        <div style="text-align: center">
            <h1>Add new Category</h1>
            <form action="addCategoryServlet" method="get">
                enter ID: <input type="text" name="id"></br>
                enter Name: <input type="text" name="name"></br>
                enter Describe: <input type="text" name="describe"><br></br>
                <input type="submit" value="Save"/>
            </form>
            <h1 style="color: red">${error}</h1>
        </div>
    </body>
</html>
