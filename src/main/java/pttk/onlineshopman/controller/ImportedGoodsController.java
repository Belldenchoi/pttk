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
import pttk.onlineshopman.model.ImportedGoods;
import pttk.onlineshopman.model.Supplier;




@WebServlet(urlPatterns = {"/addToImportList", "/deleteFromImportList"})
public class ImportedGoodsController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private GoodsDAO goodsDAO;
	
	public void init() {
		goodsDAO = new GoodsDAO();
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
		String action = request.getServletPath();
        HttpSession session = request.getSession();
        Supplier supplier = (Supplier) session.getAttribute("selectedSupplier");


        try {
        	if ("/addToImportList".equals(action)) {
            int id = Integer.parseInt(request.getParameter("goodsId"));
            String name = request.getParameter("name");
            String type = request.getParameter("type");
            String desc = request.getParameter("description");
            String unit = request.getParameter("unit");
            
            String priceString = request.getParameter("unitPrice");
            String cleanPrice = priceString.replace(".", "");
            
            
            float price = Float.parseFloat(cleanPrice);
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            
            ImportedGoods item = new ImportedGoods(id, name, type, desc, unit, price, quantity);

         
            ArrayList<ImportedGoods> importList = 
                (ArrayList<ImportedGoods>) session.getAttribute("importList");
            if (importList == null) {
                importList = new ArrayList<>();
            }
            
            boolean exists = false;
            for (ImportedGoods g : importList) {
                if (g.getId() == id) {
                    g.setQuantity(g.getQuantity() + quantity);
                    exists = true;
                    break;
                }
            }

            if (!exists) {
                importList.add(item);
            }

        
            session.setAttribute("importList", importList);
        	}
        	else if ("/deleteFromImportList".equals(action)) {
                int goodsId = Integer.parseInt(request.getParameter("goodsId"));
                ArrayList<ImportedGoods> importList =
                    (ArrayList<ImportedGoods>) session.getAttribute("importList");

                if (importList != null) {
                    importList.removeIf(item -> item.getId() == goodsId);
                    session.setAttribute("importList", importList);
                }
            }

        	
        	String keyword = request.getParameter("keyword");
        	if (keyword == null)  keyword = (String) session.getAttribute("lastKeyword");
        	if (keyword == null) keyword = "";
        	session.setAttribute("lastKeyword", keyword);
        	ArrayList<Goods> list = goodsDAO.SearchGoodsByName(keyword);
        	request.setAttribute("keyword", keyword);
            request.setAttribute("goods", list);
            request.setAttribute("supplier", supplier);
            request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
        	

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Có lỗi xảy ra khi thêm hàng vào danh sách nhập!");
            request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
        }
    }


}
