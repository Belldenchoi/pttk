package pttk.onlineshopman.controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import pttk.onlineshopman.dao.ImportedInvoiceDAO;
import pttk.onlineshopman.model.ImportedInvoice;
import pttk.onlineshopman.model.ImportedGoods;
import pttk.onlineshopman.model.Staff;
import pttk.onlineshopman.model.Supplier;

@WebServlet(urlPatterns = {"/importInvoice", "/saveInvoice"})
public class ImportInvoiceController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ImportedInvoiceDAO importedInvoiceDAO;

    @Override
    public void init() {
        importedInvoiceDAO = new ImportedInvoiceDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getServletPath();
        HttpSession session = request.getSession();
        ArrayList<ImportedGoods> importList = (ArrayList<ImportedGoods>) session.getAttribute("importList");
        Supplier supplier = (Supplier) session.getAttribute("supplier");
        Staff staff = (Staff) session.getAttribute("account");

        try {
            if ("/importInvoice".equals(action)) {
                if (importList == null || importList.isEmpty()) {
                    request.setAttribute("errorMessage", "No goods to import!");
                    request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
                    return;
                }

                float totalPrice = 0;
                int totalQuantity = 0;
                for (ImportedGoods item : importList) {
                    totalPrice += item.getUnitPrice() * item.getQuantity();
                    totalQuantity += item.getQuantity();
                }

                request.setAttribute("date", LocalDate.now().toString());
                request.setAttribute("staff", staff);
                request.setAttribute("supplier", supplier);
                request.setAttribute("importList", importList);
                request.setAttribute("totalPrice", totalPrice);
                request.setAttribute("totalQuantity", totalQuantity);

                request.getRequestDispatcher("/view/managementStaff/PrintoutImportedInvoice.jsp").forward(request, response);
            }

            else if ("/saveInvoice".equals(action)) {
                if (importList == null || importList.isEmpty() || supplier == null || staff == null) {
                    request.setAttribute("errorMessage", "Missing invoice data to save!");
                    request.getRequestDispatcher("/view/SelectGoodsView.jsp").forward(request, response);
                    return;
                }

                ImportedInvoice invoice = new ImportedInvoice();
                invoice.setPaymentDate(LocalDate.now());
                invoice.setPayment((float) importList.stream()
                        .mapToDouble(item -> item.getUnitPrice() * item.getQuantity())
                        .sum());
                invoice.setStaffId(staff.getId());
                invoice.setSupplierId(supplier.getId());
                invoice.setItemList(importList);
                
                float totalPrice = 0;
                int totalQuantity = 0;
                for (ImportedGoods item : importList) {
                    totalPrice += item.getUnitPrice() * item.getQuantity();
                    totalQuantity += item.getQuantity();
                }
                request.setAttribute("date", LocalDate.now().toString());
                request.setAttribute("staff", staff);
                request.setAttribute("supplier", supplier);
                request.setAttribute("importList", importList);
                request.setAttribute("totalPrice", totalPrice);
                request.setAttribute("totalQuantity", totalQuantity);


                boolean saved = importedInvoiceDAO.InsertInvoice(invoice);

                if (saved) {
                    session.removeAttribute("importList");

                    request.setAttribute("message", "Invoice saved successfully!");
                    request.getRequestDispatcher("/view/managementStaff/PrintoutImportedInvoice.jsp").forward(request, response);
                } else {
                    request.setAttribute("errorMessage", "Error saving invoice!");
                    request.getRequestDispatcher("/view/managementStaff/PrintoutImportedInvoice.jsp").forward(request, response);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Unexpected error: " + e.getMessage());
            request.getRequestDispatcher("/view/managementStaff/SelectGoodsView.jsp").forward(request, response);
        }
    }
}
