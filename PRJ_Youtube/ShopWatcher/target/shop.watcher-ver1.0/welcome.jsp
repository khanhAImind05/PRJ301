<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    /*
     * SECURITY CHECK
     * Check if the user has a valid session.
     * If "username" is null, it means they are not logged in.
     */
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return; // Stop loading the rest of the page
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <style>
        /* Consistent styling with your previous forms */
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        body {
            background-color: #f0f2f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .dashboard-container {
            background-color: white;
            padding: 50px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 500px;
            text-align: center;
        }

        .welcome-text { margin-bottom: 20px; color: #333; }
        .welcome-text h1 { font-size: 28px; margin-bottom: 10px; }
        .welcome-text p { color: #666; }

        .user-highlight {
            color: #007bff;
            font-weight: bold;
        }

        .btn-logout {
            display: inline-block;
            padding: 10px 25px;
            background-color: #dc3545; /* Red for logout */
            color: white;
            text-decoration: none;
            border-radius: 4px;
            transition: background 0.3s;
            margin-top: 20px;
        }
        .btn-logout:hover { background-color: #c82333; }
    </style>
</head>
<body>

    <div class="dashboard-container">
        <div class="welcome-text">
            <h1>Hello, <span class="user-highlight">${username}</span>!</h1>
            <p>You have successfully logged into the system.</p>
        </div>

        <hr style="margin: 20px 0; border: 0; border-top: 1px solid #eee;">

        <p>This is a protected area. Only authenticated users can see this.</p>

        <a href="LogoutServlet" class="btn-logout">Logout</a>
    </div>

</body>
</html>