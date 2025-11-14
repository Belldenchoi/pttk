<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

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

    .register-container {
        background: #fff;
        border-radius: 15px;
        box-shadow: 0px 8px 25px rgba(0, 0, 0, 0.2);
        padding: 40px 50px;
        width: 480px;
        max-width: 95%;
        animation: fadeIn 0.6s ease;
    }

    h1 {
        text-align: center;
        margin-bottom: 25px;
        font-weight: bold;
        color: #333;
    }

    label {
        font-weight: 600;
        margin-bottom: 6px;
        color: #555;
    }

    .form-control {
        border-radius: 10px;
        padding: 10px;
        font-size: 14px;
    }

    .form-group {
        margin-bottom: 15px;
    }

    .btn {
        width: 48%;
        border-radius: 10px;
        font-weight: 500;
        transition: 0.3s ease;
        padding: 10px;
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

    .alert {
        padding: 12px;
        border-radius: 10px;
        font-size: 15px;
        margin-bottom: 15px;
        text-align: center;
    }

    .alert-success {
        background-color: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .alert-danger {
        background-color: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
    
    label.required::after {
    content: " *";
    color: red;
    font-weight: bold;
	}
    
</style>
</head>

<body>
    <div class="register-container">
        <h1>Register</h1>

        <%
		    String errorMessage = (String) request.getAttribute("errorMessage");
		    String successMessage = (String) request.getAttribute("successMessage");
		%>
		
		<% if (errorMessage != null && !errorMessage.isEmpty()) { %>
		    <div class="alert alert-danger">
		        <%= errorMessage %>
		    </div>
		<% } %>
		
		<% if (successMessage != null && !successMessage.isEmpty()) { %>
		    <div class="alert alert-success">
		        <%= successMessage %>
		    </div>
		<% } %>

        <form action="<%= request.getContextPath() %>/register" method="post">
            <div class="form-group">
                <label class = "required">Username</label>
                <input type="text" class="form-control" name="username" required>
            </div>

            <div class="form-group">
                <label class = "required">Password</label>
                <input type="password" class="form-control" name="password" required>
            </div>

            <div class="form-group">
                <label class = "required">Name</label>
                <input type="text" class="form-control" name="name" required>
            </div>

            <div class="form-group">
                <label class = "required">Date of Birth</label>
                <input type="text" class="form-control" name="dateOfBirth" placeholder="YYYY-MM-DD">
            </div>

            <div class="form-group">
                <label class = "required">Telephone Number</label>
                <input type="text" class="form-control" name="tel">
            </div>

            <div class="form-group">
                <label class = "required">Gender</label>
                <input type="text" class="form-control" name="gender" placeholder="Male / Female">
            </div>

            <div class="form-group">
                <label class = "required">Email</label>
                <input type="text" class="form-control" name="email">
            </div>

            <div class="btn-container">
                <button type="submit" class="btn btn-primary">Register</button>
                <button type="button" class="btn btn-secondary" 
                    onclick="window.location.href='<%=request.getContextPath()%>/login'">Login</button>
            </div>
        </form>
    </div>
</body>
</html>
