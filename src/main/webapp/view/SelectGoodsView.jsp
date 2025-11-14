<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="pttk.onlineshopman.model.Staff" %>
<%@ page import="pttk.onlineshopman.model.Supplier" %>

<%
    HttpSession sessionUser = request.getSession(false);
    if (sessionUser == null || sessionUser.getAttribute("account") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Staff user = (Staff) sessionUser.getAttribute("account");

    Supplier supplier = (Supplier) sessionUser.getAttribute("supplier");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Import Goods</title>

<link rel="stylesheet"
 href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>

<style>
    body {
        background: linear-gradient(135deg, #b48cf2, #9a6ae2, #7a3dc8, #5e2ea5);
        background-size: 300% 300%;
        animation: gradientShift 12s ease infinite;
        min-height: 100vh;
        padding: 40px 50px;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        color: #fff;
    }

    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 35px;
    }

    h2 {
        font-weight: 700;
        letter-spacing: 0.5px;
    }

    .logout-btn {
        background: linear-gradient(135deg, #ff5f7e, #ff4081);
        color: #fff;
        border: none;
        padding: 8px 18px;
        border-radius: 8px;
        font-weight: 600;
        transition: 0.3s;
    }

    .logout-btn:hover {
        transform: scale(1.05);
        box-shadow: 0 0 8px rgba(255,255,255,0.4);
    }

    h3, h4 {
        text-align: center;
        font-weight: 700;
        margin-bottom: 20px;
        color: #fff;
    }

    .highlight {
        color: #FFD700;
    }

    /* 🌸 Search Section */
    .search-section {
	    display: flex;
	    justify-content: center;
	    align-items: center;
	    flex-wrap: wrap;
	    gap: 25px;
	    margin-bottom: 40px;
	}
	
	/* Thanh search to hơn và ít bo tròn hơn */
	.search-bar {
	    display: flex;
	    align-items: center;
	    background-color: rgba(255, 255, 255, 0.95);
	    border-radius: 14px; /* ít bo tròn hơn */
	    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
	    overflow: hidden;
	    transition: 0.3s;
	    width: 580px; /* to hơn */
	    height: 50px; /* cao hơn */
	}
	
	.search-bar:hover {
	    transform: scale(1.02);
	    box-shadow: 0 6px 20px rgba(106, 13, 173, 0.4);
	}
	
	.search-input {
	    flex: 1;
	    border: none;
	    outline: none;
	    padding: 14px 18px;
	    font-size: 16px;
	    color: #333;
	    border-radius: 14px 0 0 14px;
	}
	
	.search-btn {
	    background: linear-gradient(135deg, #8A2BE2, #6A0DAD);
	    color: #fff;
	    border: none;
	    padding: 14px 30px;
	    font-weight: 600;
	    border-radius: 0 14px 14px 0;
	    font-size: 16px;
	    transition: 0.3s;
	}
	
	.search-btn:hover {
	    background: linear-gradient(135deg, #a55eea, #7c23d0);
	    transform: scale(1.05);
	}
	
	/* Nút Add New Goods */
	.add-btn {
	    background-color: transparent;
	    border: 2px solid #fff;
	    color: #fff;
	    border-radius: 10px;
	    font-weight: 600;
	    padding: 12px 28px;
	    font-size: 16px;
	    transition: 0.3s;
	}
	
	.add-btn:hover {
	    background-color: #fff;
	    color: #6A0DAD;
	    transform: scale(1.05);
	}


    table {
        background-color: rgba(255,255,255,0.95);
        color: #333;
        border-radius: 10px;
        overflow: hidden;
        width: 100%;
        text-align: center;
        box-shadow: 0 5px 20px rgba(0,0,0,0.25);
        margin-bottom: 40px;
    }

    thead {
        background-color: #6A0DAD;
        color: white;
    }

    th, td {
        padding: 12px;
        vertical-align: middle;
    }

    tbody tr:hover {
        background-color: rgba(106,13,173,0.1);
        cursor: pointer;
    }

    .btn-action {
        background: linear-gradient(135deg, #8A2BE2, #6A0DAD);
        color: white;
        border: none;
        border-radius: 8px;
        padding: 6px 14px;
        transition: 0.3s;
    }

    .btn-action:hover {
        background: #4B0082;
        transform: scale(1.05);
    }

    .import-btn {
        background-color: #28a745;
        color: #fff;
        border: none;
        border-radius: 10px;
        font-weight: 600;
        padding: 12px 40px;
        transition: 0.3s;
    }

    .import-btn:hover {
        background-color: #218838;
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
        border-radius: 15px 15px 0 0;
    }
    label.required::after {
    content: " *";
    color: red;
    font-weight: bold;
	}
</style>
</head>

<body>
    <header>
        <h2>Welcome, <%= user.getName() %></h2>
        <form action="<%=request.getContextPath()%>/logout" method="get">
            <button type="submit" class="logout-btn">Logout</button>
        </form>
    </header>

    <!-- Supplier name -->
    <h3>
        Import Goods from <span class="highlight"><%= supplier.getName() %></span>
    </h3>

    <!-- 🌸 Search goods -->
    <div class="search-section">
        <form action="<%=request.getContextPath()%>/searchGoods" method="get" class="search-bar">
            <input type="text" name="keyword" placeholder="Enter goods name..." class="search-input"  value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
            <button type="submit" class="search-btn">
                <i class="fa-solid fa-magnifying-glass"></i> Search
            </button>
        </form>

        <button type="button" class="add-btn" data-toggle="modal" data-target="#addGoodsModal">
            + Add New Goods
        </button>
    </div>

    <!-- Goods list -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Type</th>
                    <th>Description</th>
                    <th>Unit</th>
                    <th>Add</th>
                </tr>
            </thead>
            <tbody>
                <%
                    java.util.ArrayList<pttk.onlineshopman.model.Goods> list =
                        (java.util.ArrayList<pttk.onlineshopman.model.Goods>) request.getAttribute("goods");
                    if (list != null && !list.isEmpty()) {
                        for (pttk.onlineshopman.model.Goods g : list) {
                %>
                    <tr>
                        <td><%= g.getId() %></td>
                        <td><%= g.getName() %></td>
                        <td><%= g.getType() %></td>
                        <td><%= g.getDescription() %></td>
                        <td><%= g.getUnit() %></td>
                        <td><button type="button" class="btn-action"
						            data-toggle="modal"
						            data-target="#addImportModal"
						            data-id="<%= g.getId() %>"
						            data-name="<%= g.getName() %>"
						            data-type=" <%= g.getType() %>"
						            data-desc="<%= g.getDescription() %>"
						            data-unit="<%= g.getUnit() %>">
						        Add
						    </button>
						</td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr><td colspan="6" class="text-muted">No Goods found.</td></tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>

    <!-- List of selected goods -->
    <h4>List of Import Goods</h4>
    <div class="table-responsive">
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Type</th>
                    <th>Description</th>
                    <th>Unit</th>
                    <th>Unit Price</th>
                    <th>Quantity</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <%
			    java.util.ArrayList<pttk.onlineshopman.model.ImportedGoods> importList =
			        (java.util.ArrayList<pttk.onlineshopman.model.ImportedGoods>) session.getAttribute("importList");
			%>
			<tbody>
			    <% if (importList != null && !importList.isEmpty()) {
			        for (pttk.onlineshopman.model.ImportedGoods g : importList) { %>
			        <tr>
			            <td><%= g.getId() %></td>
			            <td><%= g.getName() %></td>
			            <td><%= g.getType() %></td>
			            <td><%= g.getDescription() %></td>
			            <td><%= g.getUnit() %></td>
			            <td><%= g.getUnitPrice() %></td>
			            <td><%= g.getQuantity() %></td>
			            <td><form action="<%=request.getContextPath()%>/deleteFromImportList" method="post" style="display:inline;">
					        <input type="hidden" name="goodsId" value="<%= g.getId() %>">
					        <button type="submit" class="btn btn-danger btn-sm">Delete</button>
					    </form></td>
			        </tr>
			    <% }} else { %>
			        <tr><td colspan="8">No goods selected for import.</td></tr>
			    <% } %>
			</tbody>

        </table>
    </div>

    <div class="text-center mt-4">
        <form action="<%=request.getContextPath()%>/importInvoice" method="post">
        <button type="submit" class="import-btn">Import Goods</button>
    </form>
    </div>

    <!-- Modal: Add new goods -->
    <div class="modal fade" id="addGoodsModal" tabindex="-1" role="dialog" aria-labelledby="addGoodsLabel" aria-hidden="true">
      <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="addGoodsLabel">Add New Goods</h5>
            <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body text-dark">
            <form action="<%=request.getContextPath()%>/addGoods" method="post">
              <div class="form-group">
                <label class = "required">Name</label>
                <input type="text" name="name" class="form-control" required>
              </div>
              <div class="form-group">
                <label class = "required">Type</label>
                <input type="text" name="type" class="form-control">
              </div>
              <div class="form-group">
                <label class = "required">Description</label>
                <textarea name="description" class="form-control"></textarea>
              </div>
              <div class="form-group">
                <label class = "required">Unit</label>
                <input type="text" name="unit" class="form-control">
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
    
	    <!-- Modal nhập giá & số lượng -->
	<div class="modal fade" id="addImportModal" tabindex="-1" role="dialog" aria-labelledby="addImportModalLabel" aria-hidden="true">
	  <div class="modal-dialog modal-dialog-centered" role="document">
	    <div class="modal-content">
	      <div class="modal-header" style="background-color:#6A0DAD; color:white;">
	        <h5 class="modal-title" id="addImportModalLabel">Add Goods to Import List</h5>
	        <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
	          <span aria-hidden="true">&times;</span>
	        </button>
	      </div>
	      <div class="modal-body text-dark">
	        <form action="<%=request.getContextPath()%>/addToImportList" method="post">
	          <input type="hidden" name="goodsId" id="modal-goodsId">
	          <input type="hidden" name="name" id="modal-name">
	          <input type="hidden" name="type" id="modal-type">
	          <input type="hidden" name="description" id="modal-desc">
	          <input type="hidden" name="unit" id="modal-unit">
	
	          <div class="form-group">
	            <label class = "required">Goods Name</label>
	            <input type="text" id="modal-display-name" class="form-control" readonly>
	          </div>
	
	          <div class="form-group">
	            <label class = "required">Unit Price</label>
	            <input type="number" name="unitPrice" class="form-control" placeholder="Enter price" required min="0" step="any">
	          </div>
	
	          <div class="form-group">
	            <label class = "required">Quantity</label>
	            <input type="number" name="quantity" class="form-control" placeholder="Enter quantity" required min="1">
	          </div>
	
	          <div class="text-center mt-3">
	            <button type="submit" class="btn btn-success px-4">Confirm</button>
	            <button type="button" class="btn btn-secondary px-4" data-dismiss="modal">Cancel</button>
	          </div>
	        </form>
	      </div>
	    </div>
	  </div>
	</div>
	
	<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js"></script>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js"></script>
	<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/js/bootstrap.min.js"></script>
	
	<script>
	$('#addImportModal').on('show.bs.modal', function (event) {
	  var button = $(event.relatedTarget); // Nút được bấm
	  var id = button.data('id');
	  var name = button.data('name');
	  var type = button.data('type');
	  var desc = button.data('desc');
	  var unit = button.data('unit');
	
	  // Gán dữ liệu vào input trong modal
	  $('#modal-goodsId').val(id);
	  $('#modal-name').val(name);
	  $('#modal-type').val(type);
	  $('#modal-desc').val(desc);
	  $('#modal-unit').val(unit);
	  $('#modal-display-name').val(name);
	});
	</script>
	    
    
</body>
</html>
