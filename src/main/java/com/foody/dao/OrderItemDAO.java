package com.foody.dao;

import java.util.List;

import com.foody.model.OrderItem;

public interface OrderItemDAO {
	
	int addItem(OrderItem item);
	void updateItem(OrderItem item);
	OrderItem getItem(int OrderItemId);
	List<OrderItem> getAllItem();
	void deleteItem(int orderItemId);

}
