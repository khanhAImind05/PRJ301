<%-- 
    Document   : calculator
    Created on : Nov 24, 2025, 7:56:15 PM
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
        <div action='calculate' method='post' style="background-color: #DDDDDD; width: 400px; height: 255px;text-align: center;">
            <h1 style="border-bottom: 1px gray solid; padding-bottom: 20px">A Simple Calculator</h1>

            <div>
                <form>
                    Enter operand1: <input type="text" name="num1"><br></br>
                    Enter operand2: <input type="text" name="num2"><br></br>
                    Select Operation:
                    <select name='op' style="margin-right: 135px">
                        <option value="+">+</option>
                        <option value="-">-</option>
                        <option value="*">*</option>
                        <option value="/">/</option>
                    </select>
                    <br></br>
                    <div style="border-bottom: 1px solid gray">                
                        <input type="submit" value="Calculate" style="margin-bottom: 20px; margin-right: 210px">
                    </div>
                    <jsp:useBean id="c" class="Model.Math"/>
                    <jsp:setProperty name="c" property="*"/>
                    <jsp:getProperty name="c" property="result"/>
                </form>
            </div>
        </div>
    </body>
</html>
