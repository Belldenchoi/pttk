package pttk.onlineshopman.model;

public class Staff extends User {
	
	private static final long serialVersionUID = 1L;
	private String position;
	
	public Staff(int id, String username, String password, String name, String dateOfBirth, String phone,
			String gender, String email, String position) {
		super(id, username, password, name, dateOfBirth, phone, gender, email);
		position = this.position;
	}
	
	public Staff(String username, String password) {
		  super(username, password);
	  }
	
	public String getPosition() {
		return position;
	}

	public void setPosition(String position) {
		this.position = position;
	}
	
}
