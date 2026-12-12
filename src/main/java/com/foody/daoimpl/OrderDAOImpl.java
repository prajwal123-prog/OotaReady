package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.foody.dao.OrderDAO;
import com.foody.model.Order;
import com.foody.utility.DBConnection;

public class OrderDAOImpl implements OrderDAO{

	@Override
	public int addOrders(Order order) {

	    int orderId = 0;

	    String INSERT_QUERY = "INSERT INTO `order` "
	            + "(user_id, restaurent_id, orderdate, total_amount, "
	            + "status, payment_method, delivery_full_name, delivery_mobile, "
	            + "delivery_house, delivery_street, delivery_landmark, "
	            + "delivery_city, delivery_state, delivery_pincode, "
	            + "delivery_address_type, delivery_instructions) "
	            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(
	                 INSERT_QUERY, Statement.RETURN_GENERATED_KEYS)) {

	        ps.setInt(1, order.getUserId());
	        ps.setInt(2, order.getRestId());
	        ps.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
	        ps.setDouble(4, order.getAmount());
	        ps.setString(5, order.getStatus());
	        ps.setString(6, order.getPaymentMethod());

	        // Delivery address details
	        ps.setString(7, order.getDeliveryFullName());
	        ps.setString(8, order.getDeliveryMobile());
	        ps.setString(9, order.getDeliveryHouse());
	        ps.setString(10, order.getDeliveryStreet());
	        ps.setString(11, order.getDeliveryLandmark());
	        ps.setString(12, order.getDeliveryCity());
	        ps.setString(13, order.getDeliveryState());
	        ps.setString(14, order.getDeliveryPincode());
	        ps.setString(15, order.getDeliveryAddressType());
	        ps.setString(16, order.getDeliveryInstructions());

	        ps.executeUpdate();

	        try (ResultSet res = ps.getGeneratedKeys()) {

	            if (res.next()) {
	                orderId = res.getInt(1);
	            }
	        }

	    } catch (SQLException e) {

	        System.out.println("Database insertion error: " + e.getMessage());
	        e.printStackTrace();
	    }

	    return orderId;
	}

	@Override
	public void updateOrders(Order order) {

		String UPDATE_QUERY="update `order` "
				+ "set user_id=?,restaurent_id=?,orderdate=?, "
				+ "total_amount=?,status=?,payment_method=? "
				+ "where order_id=?";

		Connection con=DBConnection.getConnection();

		try {
			PreparedStatement ps=con.prepareStatement(UPDATE_QUERY);

			ps.setInt(1, order.getUserId());
			ps.setInt(2, order.getRestId());
			ps.setTimestamp(3, new Timestamp(System.currentTimeMillis()));
			ps.setDouble(4, order.getAmount());
			ps.setString(5, order.getStatus());
			ps.setString(6, order.getPaymentMethod());
			ps.setInt(7, order.getOrderId());

			ps.executeUpdate();


		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public Order getOrder(int orderId) {

		String SELECT_QUERY="select * from `order` where order_id=?";

		Connection con=DBConnection.getConnection();

		Order order=null;

		try {
			PreparedStatement ps=con.prepareStatement(SELECT_QUERY);

			ps.setInt(1, orderId);

			ResultSet res=ps.executeQuery();

			while(res.next())
			{
				order=getOrderResult(res);
			} 



		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return order;
	}

	@Override
	public void deleteOrder(int orderId) {
		String delete_Query="delete from `order` where order_id=?";
		Connection con=DBConnection.getConnection();
		try {
			PreparedStatement pstmt=con.prepareStatement(delete_Query);
			pstmt.setInt(1, orderId);
			pstmt.executeUpdate();


		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

	@Override
	public List<Order> getAllOrders() {

		String select_Query="select * from `order`";

		Connection con=DBConnection.getConnection();

		Order order=null;

		ArrayList<Order> orders=new ArrayList<Order>();


		try {
			Statement stmt=con.createStatement();

			ResultSet res=stmt.executeQuery(select_Query);

			while(res.next())
			{
				order=getOrderResult(res);
				orders.add(order);
			}


		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}


		return orders;
	}

	@Override
	public List<Order> getOrdersByUserId(int userId) {
		
		
		String SELECT_QUERY="select * from `order` where user_id=? ORDER BY orderdate DESC";
		
		Connection con=DBConnection.getConnection();
		
		List<Order> allOrders=new ArrayList<Order>();
		
		try {
			
			PreparedStatement ps=con.prepareStatement(SELECT_QUERY);
			ps.setInt(1, userId);
			
			
			ResultSet res=ps.executeQuery();
			
			while(res.next())
			{
				Order order=getOrderResult(res);
				allOrders.add(order);
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return allOrders;
	
	
	}
	
	@Override
	public void updateOrderStatus(int orderId, String status) {

	    String UPDATE_QUERY =
	            "UPDATE `order` SET status=? WHERE order_id=?";

	    Connection con = DBConnection.getConnection();

	    try {

	        PreparedStatement ps = con.prepareStatement(UPDATE_QUERY);

	        ps.setString(1, status);
	        ps.setInt(2, orderId);

	        ps.executeUpdate();

	    } catch (SQLException e) {

	        e.printStackTrace();
	    }
	}

	public static Order getOrderResult(ResultSet res) throws SQLException
	{
	    Order order = null;

	    int orderId = res.getInt("order_id");
	    int userId = res.getInt("user_id");
	    int restId = res.getInt("restaurent_id");

	    Timestamp orderDate = res.getTimestamp("orderdate");

	    double amount = res.getDouble("total_amount");

	    String status = res.getString("status");
	    String paymentMethod = res.getString("payment_method");

	    order = new Order(orderId, userId, restId, orderDate,
	            amount, status, paymentMethod);

	    // Retrieve delivery address details

	    order.setDeliveryFullName(res.getString("delivery_full_name"));
	    order.setDeliveryMobile(res.getString("delivery_mobile"));
	    order.setDeliveryHouse(res.getString("delivery_house"));
	    order.setDeliveryStreet(res.getString("delivery_street"));
	    order.setDeliveryLandmark(res.getString("delivery_landmark"));
	    order.setDeliveryCity(res.getString("delivery_city"));
	    order.setDeliveryState(res.getString("delivery_state"));
	    order.setDeliveryPincode(res.getString("delivery_pincode"));
	    order.setDeliveryAddressType(res.getString("delivery_address_type"));
	    order.setDeliveryInstructions(res.getString("delivery_instructions"));

	    return order;
	}




}
