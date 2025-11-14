package pttk.onlineshopman.model;

public class Customer extends User{
	private String membership;
	
	public Customer(int id, String username, String password, String name, String dateOfBirth, String phone,
			String gender, String email, String membership) {
		super(id, username, password, name, dateOfBirth, phone, gender, email);
		membership = this.membership;
	}

	public String getMembership() {
		return membership;
	}

	public void setMembership(String membership) {
		this.membership = membership;
	}
	
	
}
