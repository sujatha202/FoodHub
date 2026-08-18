package com.tap.DAO;

import java.util.List;

import com.tap.model.User;

public interface UserDAO {

	
	int addUSer(User user);
	
	User getUser(int userId);
	
	void updateUser(User user);
	
	void deleteUser(int userId);
	
	List<User>getAllUser();
	
	User getUserByUsername(String username);
	
	User getUserByEmail(String email);
	
	
	
	
	
}
