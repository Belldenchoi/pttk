<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="pttk.onlineshopman.model.ImportedGoods" %>
<%@ page import="pttk.onlineshopman.model.Supplier" %>
<%@ page import="pttk.onlineshopman.model.Staff" %>

<%
    String date = (String) request.getAttribute("date");
    Staff staff = (Staff) request.getAttribute("staff");
    Supplier supplier = (Supplier) request.getAttribute("supplier");
    ArrayList<ImportedGoods> importList = (ArrayList<ImportedGoods>) request.getAttribute("importList");
    float totalPrice = (float) request.getAttribute("totalPrice");
    int totalQuantity = (int) request.getAttribute("totalQuantity");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Printout Invoice View</title>

<link rel="stylesheet"
 href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* 🌌 Speak Now Style */
body {
    background: linear-gradient(135deg, #b48cf2, #9a6ae2, #7a3dc8, #5e2ea5);
    background-size: 300% 300%;
    animation: gradientShift 12s ease infinite;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    color: #fff;
    padding: 40px 60px;
}
@keyframes gradientShift {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

/* 🌸 Title */
h2 {
    text-align: center;
    font-weight: 700;
    font-size: 2.2em;
    color: #FFD700;
    margin-bottom: 30px;
    letter-spacing: 1px;
}

/* 🧾 Invoice Info Section */
.info-row {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 12px 40px;
    margin-bottom: 40px;
    font-size: 1.05em;
}

.info-row strong {
    color: #FFD700;
}

/* 📋 Table */
.table {
    width: 100%;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 5px 25px rgba(0, 0, 0, 0.3);
    background-color: rgba(255, 255, 255, 0.96);
    color: #333;
}
.table thead {
    background-color: #6A0DAD;
    color: #fff;
}
.table tbody tr:hover {
    background-color: rgba(106,13,173,0.1);
}

/* 🔘 Buttons */
.action-buttons {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-top: 40px;
}

.btn-print {
    background-color: #28a745;
    border: none;
    color: #fff;
    padding: 12px 35px;
    border-radius: 10px;
    font-weight: 600;
    transition: 0.3s;
}
.btn-print:hover {
    background-color: #218838;
    transform: scale(1.05);
}

.btn-save {
    background: linear-gradient(135deg, #8A2BE2, #6A0DAD);
    color: white;
    border: none;
    border-radius: 10px;
    padding: 12px 35px;
    font-weight: 600;
    transition: 0.3s;
}
.btn-save:hover {
    background: #4B0082;
    transform: scale(1.05);
}

.btn-cancel {
    background-color: transparent;
    border: 2px solid #fff;
    color: #fff;
    padding: 12px 35px;
    border-radius: 10px;
    font-weight: 600;
    transition: 0.3s;
}
.btn-cancel:hover {
    background-color: #fff;
    color: #6A0DAD;
    transform: scale(1.05);
}
</style>
</head>
<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
<body>

    <h2><i class="fa-solid fa-file-invoice"></i> Printout Invoice View</h2>

	<% 
	    String message = (String) request.getAttribute("message");
	    String errorMessage = (String) request.getAttribute("errorMessage");
	%>
	
	<% if (message != null) { %>
	    <div class="alert alert-success alert-dismissible fade show text-center" role="alert" style="font-weight:600;">
	        <i class="fa-solid fa-circle-check"></i> <%= message %>
	        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
	            <span aria-hidden="true">&times;</span>
	        </button>
	    </div>
	<% } else if (errorMessage != null) { %>
	    <div class="alert alert-danger alert-dismissible fade show text-center" role="alert" style="font-weight:600;">
	        <i class="fa-solid fa-triangle-exclamation"></i> <%= errorMessage %>
	        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
	            <span aria-hidden="true">&times;</span>
	        </button>
	    </div>
	<% } %>
	
    <div class="info-row">
        <div><strong>Day:</strong> <%= date %></div>
        <div><strong>Management Staff:</strong> <%= staff.getName() %></div>
        <div><strong>Supplier:</strong> <%= supplier.getName() %></div>
        <div><strong>Phone:</strong> <%= supplier.getTelephone() %></div>
        <div><strong>Email:</strong> <%= supplier.getEmail() %></div>
    </div>

    <table class="table table-bordered table-hover">
        <thead>
            <tr>
                <th>Name</th>
                <th>Unit</th>
                <th>Total Quantity</th>
                <th>Unit Price</th>
                <th>Total</th>
            </tr>
        </thead>
        <tbody>
            <% for (ImportedGoods g : importList) { %>
            <tr>
                <td><%= g.getName() %></td>
                <td><%= g.getUnit() %></td>
                <td><%= g.getQuantity() %></td>
                <td><%= g.getUnitPrice() %></td>
                <td><%= String.format("%.0f", g.getUnitPrice() * g.getQuantity()) %></td>
            </tr>
            <% } %>
        </tbody>
        <tfoot style="font-weight: bold;">
            <tr>
                <td colspan="2" class="text-right">Total</td>
                <td><%= totalQuantity %></td>
                <td></td>
                <td><%= String.format("%.0f", totalPrice) %></td>
            </tr>
        </tfoot>
    </table>

    <div class="action-buttons">
        <a href="<%=request.getContextPath()%>/view/managementStaff/SelectGoodsView.jsp" class="btn-cancel">
            <i class="fa-solid fa-arrow-left"></i> Cancel
        </a>

        <!-- Nút lưu vào DB -->
        <form action="<%=request.getContextPath()%>/saveInvoice" method="post" style="display:inline;">
            <button type="submit" class="btn-save">
                <i class="fa-solid fa-floppy-disk"></i> Save
            </button>
        </form>

        <!-- Nút in -->
        <button class="btn-print" onclick="window.print()">
            <i class="fa-solid fa-print"></i> Print out
        </button>
    </div>

</body>
</html>
