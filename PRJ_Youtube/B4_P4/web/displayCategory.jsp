<%-- 
    Document   : displayProduct
    Created on : Nov 26, 2025, 9:14:06 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            #wrapper{
                margin-left: 10%;
                margin-right: 10%;
                font-family: arial;
            }
            h3{
                text-align: left;
                color: blue;
            }
            ul{
                list-style: none
            }
            li{
                width: 25%;
                text-align: center;
                float: left;
                margin: 25px;
                border: 2px solid chocolate;
                border-radius: 20px;
            }
            li img{
                width: 90%;
            }
            li a{
                text-decoration: none;
            }
            li:hover{
                background: bisque;
            }
            p{
                margin: 5px;
                color: blue;
                font-size: 12px;
            }
            .old{
                text-decoration: line-through;
                color: red;
            }
        </style>
        <script>
            function change() {
                document.getElementById("f1").submit();
            }
        </script>
    </head>
    <body>
        <div id="wrapper">
            <form id="f1" action="DisplayServlet">
                Type of Phone:
                <select name="key">
                    <option value="0">All</option>
                    <c:forEach var="i" items="${requestScope.categoryList}">
                        <option value="${i.id}">${i.name}</option>
                    </c:forEach>
                </select></br>
                <input type="text" name="key2" placeholder="name, describe."></br>
                From:<input type="number" name="lowPrice"> To:<input type="number" name="highPrice"></br>
                Date:<input type="date" name="lowDate"> To Date:<input type="date" name="highDate"></br>
                <input style="background-color: orange; border: 1px solid chocolate; border-radius: 10px; width: 30%; height: 50px; margin-top: 15px; margin-left: 50px" type="submit" value="SEARCH">
            </form>
            <h3>Phone Type: </h3>
            <ul>
                <c:forEach var="i" items="${requestScope.productsList}">
                    <li>
                        <a href="#">
                            <img src="image/${i.image}"/>
                            <p>${i.name}</p>
                            <p>Root Price: <span class="old">${i.price*3}</span></p>
                            <p>Sell Price: ${i.price}</p>
                        </a>
                    </li>
                </c:forEach>
            </ul>
        </div>
    </body>
</html>
