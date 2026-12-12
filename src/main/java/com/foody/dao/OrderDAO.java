package com.foody.dao;

import java.util.List;

import com.foody.model.Order;

public interface OrderDAO {
	
	int addOrders(Order order);
	void updateOrders(Order order);
	void updateOrderStatus(int orderId, String status);
	Order getOrder(int orderId);
	void deleteOrder(int orderId);
	List<Order>getAllOrders();
	List<Order> getOrdersByUserId(int userId);

}
