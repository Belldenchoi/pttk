package pttk.onlineshopman.dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import pttk.onlineshopman.model.ImportedInvoice;
import pttk.onlineshopman.model.ImportedGoods;

public class ImportedInvoiceDAO extends DAO {
	
	private ImportedGoodsDAO importedGoodsDAO = new ImportedGoodsDAO();
	
	public ImportedInvoiceDAO() {
		super();
	}
	public boolean InsertInvoice(ImportedInvoice invoice) {
		
		boolean result = false;
		String invoiceQuery = "INSERT INTO tblImportedInvoice (payment, paymentDate, staff_id, supplier_id) VALUES (?, ?, ?, ?)";
		
		
		try {
			con.setAutoCommit(false);
			
			PreparedStatement psInvoice = con.prepareStatement(invoiceQuery, Statement.RETURN_GENERATED_KEYS);
			psInvoice.setFloat(1, invoice.getPayment());
			psInvoice.setDate(2, java.sql.Date.valueOf(invoice.getPaymentDate()));
			psInvoice.setInt(3, invoice.getStaffId());
			psInvoice.setInt(4, invoice.getSupplierId());
			
			
	        psInvoice.executeUpdate();
			ResultSet rs = psInvoice.getGeneratedKeys();
			int importedInvoiceId = 0;
			if(rs.next()) importedInvoiceId = rs.getInt(1);
			
			importedGoodsDAO.saveImportedGoods(importedInvoiceId, invoice.getItemList());
	         
	         con.commit();
	         result = true;
	            
		}catch(Exception e) {
			e.printStackTrace();
			try {
                con.rollback(); // 🔁 rollback nếu lỗi
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
		}finally {
            try {
                con.setAutoCommit(true);
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
		return result;
		
	}
}
