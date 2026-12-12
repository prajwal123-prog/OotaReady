package com.foody.dao;

import java.util.List;

import com.foody.model.Restaurent;

public interface RestaurentDAO {
	
	void addRestaurent(Restaurent restaurent);
	Restaurent getRestaurent(int restId);
	void updateRestaurent(Restaurent restaurent);
	void deleteRestaurent(int restId);
	List<Restaurent> getAllRestaurent();
	List<Restaurent> getActiveRestaurent();

}
