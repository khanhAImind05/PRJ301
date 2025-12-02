<%-- 
    Document   : displayCategory
    Created on : Nov 25, 2025, 10:35:04 PM
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <script type="text/javascript">
            function doDelete(id){
                if(confirm("are you sure to delete this category")){
                    window.location = "DeleteServlet?action=delete&id="+id;
                }
            }
        </script>
    </head>
    <body>
        <div style="text-align: center;">
            <h1>Category List</h1>
            <h3><a href="addCategoryServlet?action=add">Add New</a></h3>
            <table width="80%" style="margin-left: 100px" border="1px">
                <tr>
                    <th>ID</th>
                    <th>name</th>
                    <th>Describe</th>
                    <th>Action</th>
                </tr>
                <c:forEach items="${requestScope.categoryList}" var="i">
                    <c:set var="id" value="${i.id}" />
                    <tr >
                        <th>${id}</th>
                        <th>${i.name}</th>
                        <th>${i.describe}</th>
                        <th><a href="updateServlet?action=update&id=${id}">Update</a>&nbsp;&nbsp;&nbsp;
                            <a href="#" onclick="doDelete('${id}')">Delete</a></th>

                    </tr>
                </c:forEach>
            </table>
        </div>

    </body>
</html>
