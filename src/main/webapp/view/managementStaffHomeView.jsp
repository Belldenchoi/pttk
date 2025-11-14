<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="pttk.onlineshopman.model.Staff" %>

<%
    HttpSession sessionUser = request.getSession(false);
    if (sessionUser == null || sessionUser.getAttribute("account") == null) {
        response.sendRedirect(request.getContextPath() + "/view/Login.jsp");
        return;
    }
    Staff user = (Staff) sessionUser.getAttribute("account");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manager Home</title>

<link rel="stylesheet"
 href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
 integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
 crossorigin="anonymous">

<style>
    /* 💜 Speak Now gradient (full-screen) */
    body {
        margin: 0;
        height: 100vh;
        background: linear-gradient(135deg, #D6B2F0, #B86BD6, #6A0DAD);
        background-size: 200% 200%;
        animation: gradientShift 8s ease infinite;
        color: #fff;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    header {
        width: 100%;
        text-align: center;
        padding: 40px 0 20px 0;
    }

    header h1 {
        font-size: 48px;
        font-weight: 700;
        margin-bottom: 5px;
        color: #fff;
    }

    header p {
        font-size: 18px;
        color: #f0e6ff;
    }

    /* Nút logout */
    .logout-btn {
        position: absolute;
        top: 25px;
        right: 40px;
        background-color: #ff5f7e;
        color: #fff;
        border: none;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s ease;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    }

    .logout-btn:hover {
        background-color: #ff2a55;
        transform: scale(1.05);
    }

    /* Lưới các nút */
    .options {
        margin-top: 40px;
        width: 80%;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 25px;
    }

    .btn-option {
        background-color: rgba(255, 255, 255, 0.25);
        border: 2px solid #fff;
        color: #fff;
        font-weight: 600;
        border-radius: 12px;
        padding: 22px;
        transition: 0.3s ease;
        font-size: 18px;
        text-align: center;
        letter-spacing: 0.5px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    }

    .btn-option:hover {
        background-color: #fff;
        color: #6A0DAD;
        transform: scale(1.05);
    }
</style>
</head>

<body>
    <!-- Logout -->
    <form action="<%=request.getContextPath()%>/logout" method="post">
        <button type="submit" class="logout-btn">Logout</button>
    </form>

    <!-- Tiêu đề -->
    <header>
        <h1>Manager Dashboard</h1>
        <p>Welcome, <strong><%= user.getName() %></strong></p>
    </header>

    <!-- Các nút chức năng -->
    <div class="options">
        <button class="btn-option" onclick="window.location.href='<%=request.getContextPath()%>/importGoods'">
            📦 Import Goods
        </button>

        <button class="btn-option" onclick="window.location.href='<%=request.getContextPath()%>/manageGoods'">
            🧾 Manage Goods Information
        </button>

        <button class="btn-option" onclick="window.location.href='<%=request.getContextPath()%>/manageSupplier'">
            🏭 Manage Supplier Information
        </button>

        <button class="btn-option" onclick="window.location.href='<%=request.getContextPath()%>/viewStatistic'">
            📊 View Statistic
        </button>
    </div>
</body>
</html>
