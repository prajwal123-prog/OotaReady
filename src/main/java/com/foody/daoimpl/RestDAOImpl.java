package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.foody.dao.RestaurentDAO;
import com.foody.model.Restaurent;
import com.foody.utility.DBConnection;

public class RestDAOImpl implements RestaurentDAO{

	@Override
	public void addRestaurent(Restaurent restaurent) {

		String INSERT_QUERY="insert into restaurent"
				+ " (name,cuisine_type,delivery_time,address,rating,isActive,imagepath)"
				+ " values(?,?,?,?,?,?,?)";

		Connection con=DBConnection.getConnection();

		try {
			PreparedStatement ps=con.prepareStatement(INSERT_QUERY);

			ps.setString(1, restaurent.getName());
			ps.setString(2, restaurent.getCuisineType());
			ps.setInt(3, restaurent.getDeliveryTime());
			ps.setString(4, restaurent.getAddress());
			ps.setFloat(5, restaurent.getRating());
			ps.setBoolean(6, restaurent.isActive());
			ps.setString(7, restaurent.getImagePath());

			ps.executeUpdate();

		} catch (SQLException e) {

			e.printStackTrace();
		}


	}

	@Override
	public Restaurent getRestaurent(int restId) {
		
		String SELECT_QUERY="select * from restaurent where restaurant_id=?";
		
		Connection con=DBConnection.getConnection();
		Restaurent restaurent=null;
		
		try {
			PreparedStatement ps=con.prepareStatement(SELECT_QUERY);
			
			ps.setInt(1, restId);
			
			ResultSet res=ps.executeQuery();
			
			while(res.next())
			{
				restaurent=getRestResult(res);
			}
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return restaurent;
		
	}

	@Override
	public void updateRestaurent(Restaurent restaurent) {

		String UPDATE_QUERY="update restaurent set name=?,cuisine_type=?,delivery_time=?,address=?,rating=?,isActive=?,imagepath=? "
				+ "where restaurant_id=?";
		
		Connection con=DBConnection.getConnection();
		
		try {
			PreparedStatement ps=con.prepareStatement(UPDATE_QUERY);
			
			ps.setString(1, restaurent.getName());
			ps.setString(2, restaurent.getCuisineType());
			ps.setInt(3, restaurent.getDeliveryTime());
			ps.setString(4, restaurent.getAddress());
			ps.setFloat(5, restaurent.getRating());
			ps.setBoolean(6, restaurent.isActive());
			ps.setString(7, restaurent.getImagePath());
			ps.setInt(8, restaurent.getRestId());
			
			
			ps.executeUpdate();
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public void deleteRestaurent(int restId) {

		String DELETE_QUERY="delete from restaurent where restaurant_id=?";
		
		Connection con=DBConnection.getConnection();
		
		try {
			PreparedStatement ps=con.prepareStatement(DELETE_QUERY);
			ps.setInt(1, restId);
			
			ps.executeUpdate();
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	@Override
	public List<Restaurent> getAllRestaurent() {
		
		String SELECT_QUERY="select * from restaurent";
		
		Connection con=DBConnection.getConnection();
		
		List<Restaurent> restaurants=new ArrayList<Restaurent>();
		
		
		
		try {
			Statement s=con.createStatement();
			
			ResultSet res=s.executeQuery(SELECT_QUERY);
			
			while(res.next())
			{
				Restaurent rest=getRestResult(res);
				restaurants.add(rest);
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	
		return restaurants;
	}
	
	public List<Restaurent> getActiveRestaurent() {

	    String SELECT_QUERY =
	            "select * from restaurent where isActive = 1";

	    Connection con = DBConnection.getConnection();

	    List<Restaurent> restaurants = new ArrayList<Restaurent>();

	    try {
	        Statement s = con.createStatement();
	        ResultSet res = s.executeQuery(SELECT_QUERY);

	        while (res.next()) {
	            Restaurent rest = getRestResult(res);
	            restaurants.add(rest);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return restaurants;
	}

	
	public static Restaurent getRestResult(ResultSet res) throws SQLException
	{
		
		Restaurent restaurent=null;
		
		int id=res.getInt("restaurant_id");
		String name=res.getString("name");
		String cuisineType=res.getString("cuisine_type");
		int deliveryTime=res.getInt("delivery_time");
		String address=res.getString("address");
		float rating=res.getFloat("rating");
		boolean isActive=res.getBoolean("isActive");
		String imagepath=res.getString("imagepath");
		
		restaurent=new Restaurent(id,name,cuisineType,deliveryTime,address,rating,isActive,imagepath);
		
		return restaurent;
		
	
	}



}
