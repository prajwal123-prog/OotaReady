package com.foody.dao;

import java.util.List;

import com.foody.model.Menu;

public interface MenuDAO {
	
	void addMenu(Menu menu);
	void updateMenu(Menu menu);
	Menu getMenu(int menuId);
	void deleteMenu(int menuId);
	List<Menu> getAllMenu(int restId);
	List<Menu> getPopularItems();
	List<Menu> getMenuByCategory(String category);
	List<Menu> searchAvailableMenu(String keyword);

}
