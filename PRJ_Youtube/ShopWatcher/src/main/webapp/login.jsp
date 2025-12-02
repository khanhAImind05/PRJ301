<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>User Login</title>
        <style>
            /* Basic Reset */
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            /* Center the layout */
            body {
                background-color: #f0f2f5;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }

            /* Card container */
            .login-container {
                background-color: white;
                padding: 40px;
                border-radius: 8px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.1);
                width: 100%;
                max-width: 400px;
            }

            .login-header {
                text-align: center;
                margin-bottom: 25px;
            }
            .login-header h2 {
                color: #333;
            }

            /* Form Groups */
            .form-group {
                margin-bottom: 20px;
            }
            .form-group label {
                display: block;
                margin-bottom: 8px;
                color: #666;
                font-size: 14px;
            }
            .form-group input {
                width: 100%;
                padding: 10px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 16px;
            }
            .form-group input:focus {
                outline: none;
                border-color: #007bff;
            }

            /* Button Styling */
            .btn-submit {
                width: 100%;
                padding: 12px;
                background-color: #007bff;
                color: white;
                border: none;
                border-radius: 4px;
                font-size: 16px;
                cursor: pointer;
                transition: background 0.3s;
            }
            .btn-submit:hover {
                background-color: #0056b3;
            }

            /* Error Message Styling */
            .error-msg {
                background-color: #ffebee;
                color: #c62828;
                padding: 10px;
                border-radius: 4px;
                margin-bottom: 20px;
                text-align: center;
                font-size: 14px;
                border: 1px solid #ffcdd2;
            }
        </style>
    </head>
    <body>

        <div class="login-container">
            <div class="login-header">
                <h2>Welcome Back</h2>
                <p>Please enter your details</p>
            </div>

            <%
                String error = request.getParameter("error");
                if (error != null) {
            %>
            <div class="error-msg">
                Invalid Username or Password. Please try again.
            </div>
            <%
                }
            %>

            <form action="login" method="post">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="Enter username" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter password" required>
                </div>

                <button type="submit" class="btn-submit">Sign In</button>
            </form>
            <div style="text-align: center; margin-top: 20px;">
                <p>New here? <a href="register.jsp" style="text-decoration: none; color: #007bff;">Create an account</a></p>
            </div>
        </div>
    </body>
</html>