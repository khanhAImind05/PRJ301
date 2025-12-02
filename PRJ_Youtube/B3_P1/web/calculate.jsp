<%-- 
    Document   : calculate
    Created on : Nov 24, 2025, 10:43:03 PM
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
        <h1>Calculate</h1>
        <form>
            Enter first number: <input type='text' name='num1' value='${param.num1}'></br>
            Enter second number: <input type='text' name='num2' value='${param.num2}'></br>
            <input type='submit' value="Calculate">
            <h2>Sum: ${param.num1 + param.num2}</h2>
            <h2>AVG: ${(param.num1 + param.num2) / 2}</h2>
            <h2>Hello ${requestScope.name} </h2>
            <h2 style='color:blue'>Hello student ${requestScope.student}
            </h2>
                
        </form>
    </body>
</html>
