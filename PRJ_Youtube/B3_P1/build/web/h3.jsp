<%-- 
    Document   : h3
    Created on : Nov 25, 2025, 10:45:20 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Example of JSTL</h1>
        <c:set var="s" value="${requestScope.student}" />
        <h2>Hello ${s.name}</h2>
        <img src='${(s.gender) ? 'img/maleandfemale.jpg' : 'img/maleandfemale.jpg'}'>
        <c:if test="${s.mark >= 5}">
            <h2 style='color: green'>Congratulations! You've passed!</h2>
        </c:if>
        <c:if test="${s.mark < 5}">
            <h2 style='color: red'>You've Fail!</h2>
        </c:if>
        <h1>Student List</h1>
        <table border='1px'>
            <tr>
                <td>ID</td>
                <td>Name</td>
                <td>Gender</td>
                <td>Rank</td>
            </tr>
            <c:forEach var="i" items="${requestScope.studentList}">
                <tr>
                    <td>${i.id}</td>
                    <td>${i.name}</td>
                    <td>${i.gender}</td>
                    <td>${i.mark}</td>
                    <td>
                        <c:choose>
                            <c:when test="${i.mark < 5}">weak</c:when>
                            <c:when test="${i.mark >= 5 && i.mark < 8}">average</c:when>
                            <c:when test="${i.mark >= 8}">excellent</c:when>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </body>
</html>
