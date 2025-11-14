<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link rel="stylesheet"
 href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
 integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
 crossorigin="anonymous">

<style>
    body {
        background: linear-gradient(135deg, #C3A0E8, #6A0DAD);
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .login-container {
        background: #fff;
        border-radius: 15px;
        box-shadow: 0px 8px 25px rgba(0, 0, 0, 0.2);
        padding: 40px 50px;
        width: 400px;
        max-width: 90%;
        animation: fadeIn 0.6s ease;
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        font-weight: bold;
        color: #333;
    }

    .form-control {
        border-radius: 10px;
        padding: 12px;
    }

    .btn {
        width: 48%;
        border-radius: 10px;
        font-weight: 500;
        transition: 0.3s ease;
    }

    .btn-primary:hover {
        background-color: #3b55c5;
        transform: scale(1.05);
    }

    .btn-secondary:hover {
        background-color: #868e96;
        transform: scale(1.05);
    }

    .btn-container {
        display: flex;
        justify-content: space-between;
        margin-top: 20px;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>
</head>

<body>
    <div class="login-container">
        <h1>Login</h1>
        <form action="<%=request.getContextPath()%>/login" method="post">
            <div class="form-group">
                <label for="username">User Name:</label>
                <input type="text" class="form-control" id="username"
                       placeholder="Enter your username" name="username" required>
            </div>

            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" class="form-control" id="password"
                       placeholder="Enter your password" name="password" required>
            </div>

            <div class="btn-container">
                <button type="submit" class="btn btn-primary">Login</button>
                <button type="button" class="btn btn-secondary"
                        onclick="window.location.href='<%=request.getContextPath()%>/register'">
                    Register
                </button>
            </div>
        </form>
    </div>
</body>
</html>
