package com.foody.dao;

import java.util.List;

import com.foody.model.User;

public interface UserDAO {
	
	int addUser(User user);
	void updateUser(User user);
	User getUser(int id);
	User getUserByEmail(String email);
	void deleteUser(int id);
	List<User>getAllUser();
	List<User> getAllCustomers();
	boolean updatePassword(int userId, String hashedPassword);
	
	

}
