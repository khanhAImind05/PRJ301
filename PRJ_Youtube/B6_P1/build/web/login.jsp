<%-- 
    Document   : login
    Created on : Nov 27, 2025, 10:41:19 PM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <form action="LoginServlet" method='post' style="text-align: center; border: 1px gray solid ;border-radius: 5px; width: 350px; height: 500px">
            <h1 style="margin-top: 50px">Login</h1>
            <c:if test="${not empty requestScope.error}">
                <div style="color: white; background-color: #25171D; border: 1px solid #792E2E; border-radius: 5px;
                     height: 40px; width: 60%; font-size: 15px; margin-left: 70px; margin-bottom: 30px">
                    <div class='text' style='margin-top: 10px'>
                        ${requestScope.error}
                    </div>
                </div>
            </c:if>

            <input type="text" name="userName" placeholder="User Name" value="${cookie.cUserName.value}" style="border-radius: 5px; height: 20px"><br><br/>
            <input type="password" name="password" value="${cookie.cPassword.value}" placeholder="Password" style="border-radius: 5px; height: 20px"><br><br/><br/>
            <div style="font-size: 13px; margin-right: 100px">
                <input type="checkbox" name="rememberMe" ${cookie.cRememberMe!=null ? 'checked' : ''} value="ON">Remember me<br/>
            </div>
            <input type="submit" value="LOGIN" style="color: white; background-color: #D4408E; width: 200px; height: 50px; border: 1px solid #D4408E; border-radius: 5px">
        </form>
    </body>
</html>
