package pttk.onlineshopman.dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import pttk.onlineshopman.model.Customer;
import pttk.onlineshopman.model.Staff;
import pttk.onlineshopman.model.User;


public class userDAO extends DAO {

	public userDAO() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	public boolean registerCustomer(User user) throws ClassNotFoundException{
		
		boolean res = true;
		String checkQuery = "Select COUNT(*) from tblUser WHERE username = ?"; 
				
		String sqlQuery = "INSERT INTO tblUser" +
	            "  (username, password, name, dateOfBirth, phone, gender, email) VALUES " +
	            " (?, ?, ?, ?, ?, ?, ?);";
		try{
			PreparedStatement pscheck = con.prepareStatement(checkQuery);
			pscheck.setString(1, user.getUsername());
			ResultSet rs = pscheck.executeQuery();
			if(rs.next() && rs.getInt(1) > 1) {
				res = false;
			}
            PreparedStatement ps = con.prepareStatement(sqlQuery);
            
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getName());
            ps.setString(4, user.getDateOfBirth());
            ps.setString(5, user.getPhone());
            ps.setString(6, user.getGender());
            ps.setString(7, user.getEmail());	
            ps.executeUpdate();
        }catch(Exception e){
            e.printStackTrace();
        }
		return res;
	}
	
	public boolean checkLogin(Staff user) throws ClassNotFoundException{
		 String sqlQuery = "SELECT u.id, u.username AS username, u.password, u.name, s.position "
                 + "FROM tblUser u "
                 + "JOIN tblStaff s ON u.id = s.id "
                 + "WHERE u.username = ? AND u.password = ?";
		boolean res = false;
		try {
			PreparedStatement ps = con.prepareStatement(sqlQuery);
			ps.setString(1, user.getUsername());
			ps.setString(2, user.getPassword());
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				user.setId(rs.getInt("id"));
				user.setUsername(rs.getString("username"));
				user.setPassword(rs.getString("password"));
				user.setName(rs.getString("name"));
				user.setPosition(rs.getString("position"));
				res = true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return res;
	}
}
