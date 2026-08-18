package com.tap.model;

import java.sql.Timestamp;

public class User {
	
	public User(int userId, String userName, String email, String pasword, String address, String role,
			Timestamp createdDate, Timestamp lastLoginDate) {
		super();
		UserId = userId;
		this.userName = userName;
		this.email = email;
		this.pasword = pasword;
		this.address = address;
		this.role = role;
		this.createdDate = createdDate;
		this.lastLoginDate = lastLoginDate;
	}




	private int UserId;
	private String userName;
	private String email;
	private String pasword;
	private String address;
	private String role;
	private Timestamp createdDate;
	private Timestamp lastLoginDate;
	
	
	
	
	public User() {
		
	}
	
	
	

	public User(String userName, String email, String pasword, String address, String role) {
		super();
		this.userName = userName;
		this.email = email;
		this.pasword = pasword;
		this.address = address;
		this.role = role;
	}




	public User(String userName, String email, String pasword, String address, String role, Timestamp createdDate,
			Timestamp lastLoginDate) {
		super();
		this.userName = userName;
		this.email = email;
		this.pasword = pasword;
		this.address = address;
		this.role = role;
		this.createdDate = createdDate;
		this.lastLoginDate = lastLoginDate;
	}




	@Override
	public String toString() {
		return "User [UserId=" + UserId + ", userName=" + userName + ", email=" + email + ", pasword=" + pasword
				+ ", address=" + address + ", role=" + role + ", createdDate=" + createdDate + ", lastLoginDate="
				+ lastLoginDate + "]";
	}
	
	public User(String userName, String email, String password, String role) {
	    this.userName = userName;
	    this.email = email;
	    this.pasword = password;
	    this.role = role;
	}




	/**
	 * @return the userId
	 */
	public int getUserId() {
		return UserId;
	}




	/**
	 * @param userId the userId to set
	 */
	public void setUserId(int userId) {
		UserId = userId;
	}




	/**
	 * @return the userName
	 */
	public String getUserName() {
		return userName;
	}




	/**
	 * @param userName the userName to set
	 */
	public void setUserName(String userName) {
		this.userName = userName;
	}




	/**
	 * @return the email
	 */
	public String getEmail() {
		return email;
	}




	/**
	 * @param email the email to set
	 */
	public void setEmail(String email) {
		this.email = email;
	}




	/**
	 * @return the pasword
	 */
	public String getPasword() {
		return pasword;
	}




	/**
	 * @param pasword the pasword to set
	 */
	public void setPasword(String pasword) {
		this.pasword = pasword;
	}




	/**
	 * @return the address
	 */
	public String getAddress() {
		return address;
	}




	/**
	 * @param address the address to set
	 */
	public void setAddress(String address) {
		this.address = address;
	}




	/**
	 * @return the role
	 */
	public String getRole() {
		return role;
	}




	/**
	 * @param role the role to set
	 */
	public void setRole(String role) {
		this.role = role;
	}




	/**
	 * @return the createdDate
	 */
	public Timestamp getCreatedDate() {
		return createdDate;
	}




	/**
	 * @param createdDate the createdDate to set
	 */
	public void setCreatedDate(Timestamp createdDate) {
		this.createdDate = createdDate;
	}




	/**
	 * @return the lastLoginDate
	 */
	public Timestamp getLastLoginDate() {
		return lastLoginDate;
	}




	/**
	 * @param lastLoginDate the lastLoginDate to set
	 */
	public void setLastLoginDate(Timestamp lastLoginDate) {
		this.lastLoginDate = lastLoginDate;
	}




	public static void main(String[] args) {
		// TODO Auto-generated method stub

	}

}
