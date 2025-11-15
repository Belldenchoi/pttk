package pttk.onlineshopman.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import pttk.onlineshopman.dao.userDAO;
import pttk.onlineshopman.model.Staff;
import pttk.onlineshopman.model.User;


/**
 * Servlet implementation class AccountServlet
 */
@WebServlet(urlPatterns = {"/login", "/logout", "/register", "/importGoods"})
public class UserController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private userDAO userDAO;
	
	public void init() {
		userDAO = new userDAO();
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getServletPath();
		
		try {
			if("/register".equals(action)) {
				register(request, response);
			}
			else if("/login".equals(action)) {
				authenticate(request, response);
			}
			else if ("/logout".equals(action)) {
	            HttpSession session = request.getSession(false);
	            if (session != null) {
	                session.invalidate();
	            }
	            response.sendRedirect(request.getContextPath() + "/login");
	            return;
	        }
		}catch(Exception e) {
			e.printStackTrace();
		}
	}

	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
		String action = request.getServletPath();
		
        if ("/register".equals(action) || "/".equals(action)) {
            request.getRequestDispatcher("/view/Customer/registerView.jsp").forward(request, response);
        } 
        else if ("/importGoods".equals(action)) {
            request.getRequestDispatcher("/view/managementStaff/SelectSupplierView.jsp").forward(request, response);
        }
        else {
            request.getRequestDispatcher("/view/User/LoginView.jsp").forward(request, response);
        }
	}
	 private void authenticate(HttpServletRequest request, HttpServletResponse response) throws Exception {
		 String username = request.getParameter("username");
		 String password = request.getParameter("password");
		 Staff user = new Staff(username, password);
		 if (userDAO.checkLogin(user)) {
			 if(user.getPosition().equals("Manager")) {
				 HttpSession session = request.getSession();
		         session.setAttribute("account", user);
		         response.sendRedirect(request.getContextPath() + "/view/managementStaff/managementStaffHomeView.jsp");
			 }
			 else {
				 
			 }
		 } else {
			 request.setAttribute("message", "Username hoặc password sai!");
			 RequestDispatcher dispatcher = request.getRequestDispatcher("/view/User/LoginView.jsp");
			 dispatcher.forward(request, response);
		}
	 }
	 
	 protected void register(HttpServletRequest request, HttpServletResponse response) throws Exception  {
			String username = request.getParameter("username");
			String password = request.getParameter("password");
			String name = request.getParameter("name");
			String dob = request.getParameter("dateOfBirth");
			String tel = request.getParameter("tel");
			String gender = request.getParameter("gender");
			String email = request.getParameter("email");
			
			User user = new User();
			user.setUsername(username);
			user.setPassword(password);
			user.setName(name);
			user.setDateOfBirth(dob);
			user.setPhone(tel);
			user.setGender(gender);
			user.setEmail(email);
			try {
				boolean isRegister = userDAO.registerCustomer(user);
				if(isRegister) {
					request.setAttribute("successMessage", "Đăng ký thành công! Bạn có thể đăng nhập ngay.");
				}
				else {
		            request.setAttribute("errorMessage", "Tên tài khoản đã tồn tại hoặc có lỗi xảy ra. Vui lòng thử lại!");

				}
			    request.getRequestDispatcher("/view/Customer/registerView.jsp").forward(request, response);
			}catch(Exception e) {
				e.printStackTrace();
				request.setAttribute("errorMessage", "Đã có lỗi xảy ra khi đăng ký. Vui lòng thử lại!");
			    request.getRequestDispatcher("/view/Customer/registerView.jsp").forward(request, response);
			}
		}
}
