<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="pttk.onlineshopman.model.Staff" %>

<%
    HttpSession sessionUser = request.getSession(false);
    if (sessionUser == null || sessionUser.getAttribute("account") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Staff user = (Staff) sessionUser.getAttribute("account");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Import Goods</title>

<!-- Bootstrap -->
<link rel="stylesheet"
 href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css"
 integrity="sha384-ggOyR0iXCbMQv3Xipma34MD+dH/1fQ784/j6cY/iJTQUOhcWr7x9JvoRxT2MZw1T"
 crossorigin="anonymous">
<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

<style>
    /* 💜 Nền tím gradient chuyển động */
    body {
        background: linear-gradient(135deg, #d8b4ef, #b57ee3, #6A0DAD);
        background-size: 200% 200%;
        animation: gradientShift 10s ease infinite;
        min-height: 100vh;
        padding: 40px;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        color: #fff;
    }
    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* Header */
    header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 40px;
    }
    h2 {
        font-weight: 700;
    }
    .logout-btn {
        background-color: #ff5f7e;
        color: #fff;
        border: none;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 500;
        transition: all 0.3s ease;
    }
    .logout-btn:hover {
        background-color: #ff2a55;
        transform: scale(1.05);
    }

    /* Search bar */
    .search-section {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 12px;
        margin-bottom: 30px;
        flex-wrap: wrap;
    }
    .search-input {
        width: 360px;
        padding: 10px 16px;
        border-radius: 10px;
        border: none;
        outline: none;
        font-size: 15px;
        color: #333;
    }
    .search-btn {
        background-color: #fff;
        color: #6A0DAD;
        border: none;
        border-radius: 10px;
        font-weight: 600;
        padding: 10px 25px;
        transition: 0.3s;
    }
    .search-btn:hover {
        background-color: #6A0DAD;
        color: #fff;
        transform: scale(1.05);
    }
    .add-btn {
        background-color: transparent;
        color: #fff;
        border: 2px solid #fff;
        border-radius: 10px;
        font-weight: 600;
        padding: 10px 25px;
        transition: 0.3s;
    }
    .add-btn:hover {
        background-color: #fff;
        color: #6A0DAD;
        transform: scale(1.05);
    }

    /* Table */
    table {
        background-color: rgba(255, 255, 255, 0.95);
        color: #333;
        border-radius: 10px;
        overflow: hidden;
        width: 100%;
        text-align: center;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }
    thead {
        background-color: #6A0DAD;
        color: #fff;
    }
    th, td {
        padding: 12px;
        vertical-align: middle;
    }
    tbody tr:hover {
        background-color: rgba(106, 13, 173, 0.1);
        cursor: pointer;
    }
    .btn-select {
        background-color: #6A0DAD;
        color: #fff;
        border: none;
        padding: 6px 14px;
        border-radius: 6px;
        font-size: 14px;
        transition: 0.3s;
    }
    .btn-select:hover {
        background-color: #500b84;
        transform: scale(1.05);
    }

    /* Modal */
    .modal-content {
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.3);
    }
    .modal-header {
        background-color: #6A0DAD;
        color: white;
        border-top-left-radius: 15px;
        border-top-right-radius: 15px;
    }
    .modal-footer .btn {
        border-radius: 8px;
        font-weight: 600;
    }
    label.required::after {
    content: " *";
    color: red;
    font-weight: bold;
	}
</style>
</head>

<body>
    <!-- Header -->
    <header>
        <h2>Welcome, <%= user.getName() %></h2>
        <form action="<%=request.getContextPath()%>/logout" method="get">
            <button type="submit" class="logout-btn">Logout</button>
        </form>
    </header>

    <!-- Title -->
    <h2 class="text-center mb-4">Select Supplier</h2>

    <!-- Search -->
    <div class="search-section">
        <form action="<%=request.getContextPath()%>/searchSupplier" method="get" class="d-flex">
            <input type="text" name="keyword" class="search-input" placeholder="Enter supplier name..." 
                   value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
            <button type="submit" class="search-btn ml-2">Search</button>
        </form>

        <button type="button" class="add-btn" data-toggle="modal" data-target="#addSupplierModal">+ Add New Supplier</button>
    </div>

    <!-- Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>Note</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    java.util.ArrayList<pttk.onlineshopman.model.Supplier> list =
                        (java.util.ArrayList<pttk.onlineshopman.model.Supplier>) request.getAttribute("suppliers");
                    if (list != null && !list.isEmpty()) {
                        for (pttk.onlineshopman.model.Supplier s : list) {
                %>
                    <tr>
                        <td><%= s.getId() %></td>
                        <td><%= s.getName() %></td>
                        <td><%= s.getTelephone() %></td>
                        <td><%= s.getEmail() %></td>
                        <td><%= s.getNote() %></td>
                        <td><form action="<%=request.getContextPath()%>/selectSupplier" method="post" style="display:inline;">
						    <input type="hidden" name="supplierId" value="<%= s.getId() %>">
						    <input type="hidden" name="supplierName" value="<%= s.getName() %>">
						    <button type="submit" class="btn btn-sm btn-primary">Select</button>
						</form></td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr><td colspan="6" class="text-muted">No suppliers found.</td></tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>

    <!-- Modal Add Supplier -->
    <div class="modal fade" id="addSupplierModal" tabindex="-1" role="dialog" aria-labelledby="addSupplierLabel" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="addSupplierLabel">Add New Supplier</h5>
            <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body text-dark">
            <form action="<%=request.getContextPath()%>/addSupplier" method="post">
              <div class="form-group">
                <label class ="required">Name</label>
                <input type="text" name="name" class="form-control" required>
              </div>
              <div class="form-group">
                <label class ="required">Phone</label>
                <input type="text" name="phone" class="form-control">
              </div>
              <div class="form-group">
                <label class ="required">Email</label>
                <input type="email" name="email" class="form-control">
              </div>
              <div class="form-group">
                <label class ="required">Note</label>
                <textarea name="note" class="form-control"></textarea>
              </div>
              <div class="text-center">
                <button type="submit" class="btn btn-success px-4">Add</button>
                <button type="button" class="btn btn-secondary px-4" data-dismiss="modal">Cancel</button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
</body>
</html>
