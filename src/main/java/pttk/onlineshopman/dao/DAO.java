package pttk.onlineshopman.dao;

import java.sql.Connection;
import java.sql.DriverManager;
public class DAO {
	
	public static Connection con;
	
	public DAO() {
		if(con == null) {
			String dbClass = "com.mysql.cj.jdbc.Driver";
			String dbUrl = "jdbc:mysql://localhost:3306/pttk?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
			
			try {
				Class.forName(dbClass);
				con = DriverManager.getConnection(dbUrl, "root", "dcmapploz");
			}catch (Exception e) {
				e.printStackTrace();
			}
		}
	}
}
