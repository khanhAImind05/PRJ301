<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Account</title>
    <style>
        /* Reusing the same CSS for consistency */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        body {
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh; /* changed to min-height for longer forms */
            padding: 20px 0;
        }

        .register-container {
            background-color: white;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px; /* Slightly wider than login */
        }

        .header { text-align: center; margin-bottom: 25px; }
        .header h2 { color: #333; }
        
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #666; font-size: 14px; }
        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }
        .form-group input:focus { outline: none; border-color: #28a745; } /* Green focus for registration */

        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #28a745; /* Green button for "Go" action */
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s;
        }
        .btn-submit:hover { background-color: #218838; }

        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }
        .login-link a { text-decoration: none; color: #007bff; }
        .login-link a:hover { text-decoration: underline; }
        
        /* Simple client-side validation error styling */
        .error-msg {
            color: red;
            font-size: 12px;
            margin-top: 5px;
            display: none; 
        }
    </style>
    
    <script>
        // Basic JavaScript to check if passwords match before submitting
        function validateForm() {
            var pass = document.getElementById("password").value;
            var confirm = document.getElementById("confirm_password").value;
            var errorText = document.getElementById("pass-error");
            
            if (pass !== confirm) {
                errorText.style.display = "block";
                return false; // Prevent form submission
            }
            return true;
        }
    </script>
</head>
<body>

    <div class="register-container">
        <div class="header">
            <h2>Create Account</h2>
            <p>Join us today</p>
        </div>

        <form action="register" method="post" onsubmit="return validateForm()">
            
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" required>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <div class="form-group">
                <label for="confirm_password">Confirm Password</label>
                <input type="password" id="confirm_password" name="confirm_password" required>
                <span id="pass-error" class="error-msg">Passwords do not match!</span>
            </div>

            <button type="submit" class="btn-submit">Register</button>
        </form>

        <div class="login-link">
            <p>Already have an account? <a href="login.jsp">Login here</a></p>
        </div>
    </div>

</body>
</html>