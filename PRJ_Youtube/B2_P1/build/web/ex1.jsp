<%-- 
    Document   : ex1
    Created on : Nov 23, 2025, 11:46:28 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Exercise 1</h1>
        <form>
            Enter radius: <input type="text" name="radius"><br></br>
            <input type="submit" value="Submit">
        </form>
        </br>

        <% String radiusRaw = request.getParameter("radius");
            DecimalFormat df = new DecimalFormat("##.##");
            if (radiusRaw != null) {
                try {
                    double radius = Double.parseDouble(radiusRaw);
                    double result = Math.PI * radius;
                    out.println("<h1 style='color: green'>Result: " + df.format(result) + "</h1");
                } catch (Exception e) {
                    System.out.println("Error input");
                }
            }

        %>
    </body>
</html>
