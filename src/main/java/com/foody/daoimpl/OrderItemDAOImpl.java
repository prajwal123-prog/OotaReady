package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.foody.dao.OrderItemDAO;
import com.foody.model.OrderItem;
import com.foody.utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

	@Override
	public int addItem(OrderItem item) {

		int orderItemId=0;
		
		String INSERT_QUERY="INSERT INTO `orderitem` "
				+ "(order_id, menu_id, quantity, item_total) "
				+ "values(?, ?, ?, ?)";
		
	Connection con=DBConnection.getConnection();
	
	try {
		PreparedStatement ps=con.prepareStatement(INSERT_QUERY,Statement.RETURN_GENERATED_KEYS);
		
		ps.setInt(1, item.getOrderId());
		ps.setInt(2, item.getMenuId());
		ps.setInt(3, item.getQuantity());
		ps.setDouble(4, item.getItemPrice());
		
		ps.executeUpdate();
		
		ResultSet res=ps.getGeneratedKeys();
		
		if(res.next())
		{
			orderItemId=res.getInt(1);
		}
		
	} catch (SQLException e) {

		System.out.println("Database insertion error: " + e.getMessage());
		e.printStackTrace();
	}
	
	return orderItemId;
		
		
		
	}

	@Override
	public void updateItem(OrderItem item) {

		String UPDATE_QUERY="update `orderitem` set order_id=?,menu_id=?, "
				+ "quantity=?,item_total=? where order_item_id=?";
		
		Connection con=DBConnection.getConnection();
		
		try {
			PreparedStatement ps=con.prepareStatement(UPDATE_QUERY);
			
			ps.setInt(1, item.getOrderId());
			ps.setInt(2, item.getMenuId());
			ps.setInt(3, item.getQuantity());
			ps.setDouble(4, item.getItemPrice());
			ps.setInt(5, item.getOrderItemId());
			
			ps.executeUpdate();
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
	}

	@Override
	public OrderItem getItem(int OrderItemId) {
		
		String SELECT_QUERY="select * from `orderitem` where order_item_id=?";
		
		Connection con=DBConnection.getConnection();
		
		OrderItem item=null;
		
		try {
			PreparedStatement ps=con.prepareStatement(SELECT_QUERY);
			
			ps.setInt(1, OrderItemId);
			
			ResultSet res=ps.executeQuery();
			
			while(res.next())
			{
				item=getItemResult(res);
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		
		return item;
	}

	@Override
	public List<OrderItem> getAllItem() {
		
		String SELECT_QUERY="select * from `orderitem`";
		
		Connection con=DBConnection.getConnection();
		
		List<OrderItem> items=new ArrayList<OrderItem>();
		
		try {
			Statement s=con.createStatement();
			
			ResultSet res=s.executeQuery(SELECT_QUERY);
			
			while(res.next())
			{
				OrderItem item=getItemResult(res);
				items.add(item);
			}
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return items;
	}

	@Override
	public void deleteItem(int orderItemId) {

		String DELETE_QUERY="delete from `orderitem` where order_item_id=?";
		
		Connection con=DBConnection.getConnection();
		
		try {
			PreparedStatement ps=con.prepareStatement(DELETE_QUERY);
			
			ps.setInt(1, orderItemId);
			
			ps.executeUpdate();
		
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public List<OrderItem> getItemsByOrderId(int orderId) {

	    String SELECT_QUERY = "SELECT * FROM `orderitem` WHERE order_id = ?";

	    Connection con = DBConnection.getConnection();

	    List<OrderItem> items = new ArrayList<>();

	    try {
	        PreparedStatement ps = con.prepareStatement(SELECT_QUERY);

	        ps.setInt(1, orderId);

	        ResultSet res = ps.executeQuery();

	        while (res.next()) {
	            OrderItem item = getItemResult(res);
	            items.add(item);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return items;
	}
	
	public static OrderItem getItemResult(ResultSet res) throws SQLException
	{
		
		OrderItem item=null;
		
		int itemId=res.getInt("order_item_id");
		int orderId=res.getInt("order_id");
		int menuId=res.getInt("menu_id");
		int quantity=res.getInt("quantity");
		double price=res.getDouble("item_total");
		
		item=new OrderItem(itemId,orderId,menuId,quantity,price);
		
		return item;
	}
	
	
	

}
