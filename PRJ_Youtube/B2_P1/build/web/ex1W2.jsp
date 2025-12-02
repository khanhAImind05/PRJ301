<%-- 
    Document   : ex1W2
    Created on : Nov 24, 2025, 10:42:14 AM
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
         <h1>Exercise 1</h1>
         <form action="calculateServlet" method="post">
            Enter radius: <input type="text" name="radius"><br></br>
            <input type="submit" value="Submit">
        </form>
         <% if(request.getAttribute("result") != null){
                String printOut = request.getAttribute("result").toString();
                out.println("<h2 style='color: green'>" + printOut + "</h2>");
             }
         %>
        </br>
    </body>
</html>
