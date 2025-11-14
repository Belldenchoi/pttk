package pttk.onlineshopman.dao;


import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import pttk.onlineshopman.model.Supplier;
import pttk.onlineshopman.model.User;

public class SupplierDAO extends DAO{
	public SupplierDAO() {
		super();
	}
	
	public ArrayList<Supplier> SearchSupplierByName(String keyword) throws ClassNotFoundException{
		
		ArrayList<Supplier> suppliers = new ArrayList<Supplier>();
		
		String sqlQuery = "select * from tblSupplier where name like ?";
		
		try {
			PreparedStatement ps = con.prepareStatement(sqlQuery);
			ps.setString(1, "%" + keyword + "%");
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				Supplier s = new Supplier();
				s.setId(rs.getInt("id"));
				s.setName(rs.getString("name"));
				s.setTelephone(rs.getString("telephone"));
				s.setEmail(rs.getString("email"));
				s.setNote(rs.getString("note"));
				suppliers.add(s);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return suppliers; 
		
	}
	
	
	public boolean AddSupplier(Supplier supplier) throws ClassNotFoundException{
			
			boolean res = true;
			String checkQuery = "Select COUNT(*) from tblUser WHERE username = ?"; 
					
			String sqlQuery = "INSERT INTO tblSupplier" +
		            " (name, telephone, email, note) VALUES " +
		            " (?, ?, ?, ?);";
			try{
				PreparedStatement pscheck = con.prepareStatement(checkQuery);
				pscheck.setString(1, supplier.getName());
				ResultSet rs = pscheck.executeQuery();
				if(rs.next() && rs.getInt(1) > 1) {
					res = false;
				}
	            PreparedStatement ps = con.prepareStatement(sqlQuery);
	            
	            ps.setString(1, supplier.getName());
	            ps.setString(2, supplier.getTelephone());
	            ps.setString(3, supplier.getEmail());
	            ps.setString(4, supplier.getNote());
	            ps.executeUpdate();
	        }catch(Exception e){
	            e.printStackTrace();
	        }
			return res;
		}

	public Supplier getSupplierById(int id) throws SQLException {
	    Supplier supplier = null;
	    String sql = "SELECT * FROM tblSupplier WHERE id = ?";
	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, id);
	    ResultSet rs = ps.executeQuery();
	
	    if (rs.next()) {
	        supplier = new Supplier();
	        supplier.setId(rs.getInt("id"));
	        supplier.setName(rs.getString("name"));
	        supplier.setTelephone(rs.getString("telephone"));
	        supplier.setEmail(rs.getString("email"));
	        supplier.setNote(rs.getString("note"));
	    }
	    rs.close();
	    ps.close();
	    return supplier;
	}

}
