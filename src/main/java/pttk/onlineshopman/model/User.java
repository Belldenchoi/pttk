package pttk.onlineshopman.model;

import java.io.Serializable;

public class User implements Serializable {
	  private int id;
	  private String username;
	  private String password;
	  private String name, dateOfBirth,phone,gender,email;

	  public User(int id, String username, String password, String name, String dateOfBirth, String phone, String gender,
			String email) {
		super();
		this.id = id;
		this.username = username;
		this.password = password;
		this.name = name;
		this.dateOfBirth = dateOfBirth;
		this.phone = phone;
		this.gender = gender;
		this.email = email;
	}
	  
	  public User(String username, String password) {
		  this.username = username;
		  this.password = password;
	  }
	  
	  public User() {
	  }
	  public int getId() {
		  return id;
	  }
	  public void setId(int id) {
		  this.id = id;
	  }
	  public String getUsername() {
		  return username;
	  }
	  public void setUsername(String username) {
		  this.username = username;
	  }
	  public String getPassword() {
		  return password;
	  }
	  public void setPassword(String password) {
		  this.password = password;
	  }
	  public String getName() {
		  return name;
	  }
	  public void setName(String name) {
		  this.name = name;
	  }
	  public String getDateOfBirth() {
		  return dateOfBirth;
	  }
	  public void setDateOfBirth(String dateOfBirth) {
		  this.dateOfBirth = dateOfBirth;
	  }
	  public String getPhone() {
		  return phone;
	  }
	  public void setPhone(String phone) {
		  this.phone = phone;
	  }
	  public String getGender() {
		  return gender;
	  }
	  public void setGender(String gender) {
		  this.gender = gender;
	  }
	  public String getEmail() {
		  return email;
	  }
	  public void setEmail(String email) {
		  this.email = email;
	  }
}
