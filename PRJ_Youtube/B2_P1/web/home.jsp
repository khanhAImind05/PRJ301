<%-- 
    Document   : home
    Created on : Nov 23, 2025, 10:28:01 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <h2 style="color: green"> 
          <%
          String name = "Quoc Khanh";
          out.println("Hello I'm <br></br>" + name);
          out.println("123");
          double r = 2;
          DecimalFormat f = new DecimalFormat("##.##");
         %>   
         <!<!-- comment in html -->
        </h2>
        <h2 style="color: blue">
            PI number: <%= f.format(Math.PI*r) %>
        </h2>
    </body>
</html>
