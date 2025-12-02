<%-- 
    Document   : list
    Created on : Nov 24, 2025, 11:30:53 AM
    Author     : DELL
--%>

<%@page import="java.util.List"%>
<%@page import="Model.Student"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>List of students</h1>
        <table broder="1px">
            <tr>
                <th>ID</th>
                <th>NAME</th>
                <th>DOB</th>
                <th>GENDER</th>
            </tr>
            <%
                List<Student> studentList = (List<Student>) request.getAttribute("studentData");
                for (int i = 0; i < studentList.size(); i++) {
                    Student s = studentList.get(i);
            %>
            <tr>
                <td><%= s.getId()%></td>
                <td><%= s.getName()%></td>
                <td><%= s.getDob()%></td>
                <td>
                    <img src="<%= s.isGender() ? "img/R.png" : "img/R.png"%>" 
                         width="30px" height="30px"/>
                </td>

            </tr>
            <%
                }
            %>
        </table>
    </body>
</html>
