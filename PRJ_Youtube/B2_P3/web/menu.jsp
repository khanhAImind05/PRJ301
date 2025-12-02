<%-- 
    Document   : menu
    Created on : Nov 24, 2025, 4:06:09 PM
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
        <ul id="menu-tab">
            <li><a href="home.html"><img src="img/home_icon.png" alt="home"/></a></li>
            <li><a href="#">News</a></li>
            <li><a href="#">Experience</a></li>
            <li><a href="#">Contact</a></li>
            <li> ATM Card
                <select class="ATM">
                    <option>AGRIBANK</option>
                    <option>VIETINBANK</option>
                    <option>TECHCOMBANK</option>
                </select>
            </li>
        </ul>
    </body>
</html>
