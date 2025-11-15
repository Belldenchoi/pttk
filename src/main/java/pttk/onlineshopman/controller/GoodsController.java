package pttk.onlineshopman.controller;

import java.io.IOException;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import pttk.onlineshopman.dao.GoodsDAO;
import pttk.onlineshopman.dao.userDAO;
import pttk.onlineshopman.model.Goods;




@WebServlet(urlPatterns = {"/addGoods", "/searchGoods"})
public class GoodsController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private GoodsDAO GoodsDAO;
	
	public void init() {
		GoodsDAO = new GoodsDAO();
	}
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 String action = request.getServletPath();
	     HttpSession session = request.getSession();


	        try {
	            if ("/searchGoods".equals(action)) {
	                String keyword = request.getParameter("keyword");
	                if (keyword == null) keyword = "";
	                session.setAttribute("lastKeyword", keyword);
	                ArrayList<Goods> list = GoodsDAO.SearchGoodsByName(keyword);
	                request.setAttribute("goods", list);
	                request.setAttribute("keyword", keyword);

	                // forward về importGoods.jsp để hiển thị bảng
	                request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
	            } else {
	                response.sendRedirect(request.getContextPath() + "/view/managementStaff/SelectGoodsView.jsp");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	            request.setAttribute("errorMessage", "Có lỗi xảy ra khi tìm kiếm nhà cung cấp!");
	            request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
	        }
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getServletPath();

        try {
            if ("/addGoods".equals(action)) {
                String name = request.getParameter("name");
                String unit = request.getParameter("unit");
                String type = request.getParameter("type");
                String description = request.getParameter("description");

                Goods g = new Goods();
                g.setName(name);
                g.setUnit(unit);
                g.setType(type);
                g.setDescription(description);

                boolean result = GoodsDAO.AddGoods(g);

                if (result) {
                    request.setAttribute("successMessage", "Thêm đồ thành công!");
                } else {
                    request.setAttribute("errorMessage", "Có lỗi đã xảy ra khi thêm đồ");
                }

                ArrayList<Goods> list = GoodsDAO.SearchGoodsByName("");
                request.setAttribute("goods", list);
                request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Có lỗi xảy ra khi thêm đồ!");
            request.getRequestDispatcher("/view/managementStaff/SelectGoods.jsp").forward(request, response);
        }
	}


}
