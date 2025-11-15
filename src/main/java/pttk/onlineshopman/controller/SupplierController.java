package pttk.onlineshopman.controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import pttk.onlineshopman.dao.SupplierDAO;
import pttk.onlineshopman.dao.userDAO;
import pttk.onlineshopman.model.Supplier;



@WebServlet(urlPatterns = {"/addSupplier", "/searchSupplier", "/selectSupplier"})
public class SupplierController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private SupplierDAO supplierDAO;
	
	public void init() {
		supplierDAO = new SupplierDAO();
	}
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 String action = request.getServletPath();

	        try {
	            if ("/searchSupplier".equals(action)) {
	                String keyword = request.getParameter("keyword");
	                if (keyword == null) keyword = "";

	                ArrayList<Supplier> list = supplierDAO.SearchSupplierByName(keyword);
	                request.setAttribute("suppliers", list);
	                request.setAttribute("keyword", keyword);

	                // forward về importGoods.jsp để hiển thị bảng
	                request.getRequestDispatcher("/view/managementStaff/SelectSupplierView.jsp").forward(request, response);
	            } else {
	                response.sendRedirect(request.getContextPath() + "/view/SelectSupplierView.jsp");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	            request.setAttribute("errorMessage", "Có lỗi xảy ra khi tìm kiếm nhà cung cấp!");
	            request.getRequestDispatcher("/view/managementStaff/SelectSupplierView.jsp").forward(request, response);
	        }
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 String action = request.getServletPath();

	        try {

	            if ("/addSupplier".equals(action)) {
	                String name = request.getParameter("name");
	                String phone = request.getParameter("phone");
	                String email = request.getParameter("email");
	                String note = request.getParameter("note");

	                Supplier s = new Supplier();
	                s.setName(name);
	                s.setTelephone(phone);
	                s.setEmail(email);
	                s.setNote(note);

	                boolean result = supplierDAO.AddSupplier(s);

	                if (result) {
	                    request.setAttribute("successMessage", "Thêm nhà cung cấp thành công!");
	                } else {
	                    request.setAttribute("errorMessage", "Nhà cung cấp đã tồn tại hoặc lỗi thêm mới!");
	                }

	                ArrayList<Supplier> list = supplierDAO.SearchSupplierByName("");
	                request.setAttribute("suppliers", list);
	                request.getRequestDispatcher("/view/managementStaff/SelectSupplierView.jsp").forward(request, response);
	            }

	            else if ("/selectSupplier".equals(action)) {
	                String supplierId = request.getParameter("supplierId");
	                String supplierName = request.getParameter("supplierName");

	                HttpSession session = request.getSession();
	                session.setAttribute("supplierId", supplierId);
	                session.setAttribute("supplierName", supplierName);
	                Supplier supplier = supplierDAO.getSupplierById(Integer.parseInt(supplierId));
	                session.setAttribute("supplier", supplier);
	                // sau khi lưu session → chuyển sang trang chọn hàng
	                response.sendRedirect(request.getContextPath() + "/view/managementStaff/SelectGoodsView.jsp");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	            request.setAttribute("errorMessage", "Có lỗi xảy ra khi xử lý nhà cung cấp!");
	            request.getRequestDispatcher("/view/managementStaff/SelectSupplierView.jsp").forward(request, response);
	        }
	}


}
