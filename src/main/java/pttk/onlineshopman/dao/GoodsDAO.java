package pttk.onlineshopman.dao;


import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import pttk.onlineshopman.model.Goods;
import pttk.onlineshopman.model.Supplier;
import pttk.onlineshopman.model.User;

public class GoodsDAO extends DAO{
	public GoodsDAO() {
		super();
	}
	
	public ArrayList<Goods> SearchGoodsByName(String keyword) throws ClassNotFoundException{
		
		ArrayList<Goods> listOfGoods = new ArrayList<Goods>();
		
		String sqlQuery = "select * from tblGoods where name like ?";
		
		try {
			PreparedStatement ps = con.prepareStatement(sqlQuery);
			ps.setString(1, "%" + keyword + "%");
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				Goods g = new Goods();
				g.setId(rs.getInt("id"));
				g.setName(rs.getString("name"));
				g.setUnit(rs.getString("unit"));
				g.setType(rs.getNString("type"));
				g.setDescription(rs.getNString("description"));
				
				listOfGoods.add(g);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return listOfGoods; 
		
	}
	
	
public boolean AddGoods(Goods goods) throws ClassNotFoundException{
		
		boolean res = true;			
		String sqlQuery = "INSERT INTO tblGoods" +
	            " (name, unit, type, description) VALUES " +
	            " (?, ?, ?, ?);";
		try{
            PreparedStatement ps = con.prepareStatement(sqlQuery);
            
            ps.setString(1, goods.getName());
            ps.setString(2, goods.getUnit());
            ps.setString(3, goods.getType());
            ps.setString(4, goods.getDescription());
            ps.executeUpdate();
        }catch(Exception e){
            e.printStackTrace();
        }
		return res;
	}
}
