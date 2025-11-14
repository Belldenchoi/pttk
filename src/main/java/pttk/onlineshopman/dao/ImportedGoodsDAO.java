package pttk.onlineshopman.dao;


import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import pttk.onlineshopman.model.ImportedGoods;

public class ImportedGoodsDAO extends DAO{
	
	public ImportedGoodsDAO() {
		super();
	}
	public void saveImportedGoods(int invoiceId, ArrayList<ImportedGoods> items) throws SQLException{
		String sqlList = "INSERT INTO tblImportedGoods (quantity, unitprice, goods_id, importedInvoice_id) VALUES (?, ?, ?, ?)";
		PreparedStatement ps = con.prepareStatement(sqlList);

		for (ImportedGoods item : items) {
		    ps.setInt(1, item.getQuantity());
		    ps.setFloat(2, item.getUnitPrice());
		    ps.setInt(3, item.getId());
		    ps.setInt(4, invoiceId);
		    ps.addBatch();
		}

		    ps.executeBatch();
	}
}
