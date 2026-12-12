package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.foody.dao.UserDAO;
import com.foody.model.User;
import com.foody.utility.DBConnection;

public class DAOImpl implements UserDAO{


	@Override
	public int addUser(User user) {

		String INSERT_QUERY="insert into `user`(name,email,password,phone,address,role,createddate,lastlogindate)"
				+ " values(?,?,?,?,?,?,?,?)";

		Connection con=DBConnection.getConnection();	

		int i=0;

		try {
			PreparedStatement ps=con.prepareStatement(INSERT_QUERY);

			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getPhone());
			ps.setString(5, user.getAddress());
			ps.setString(6, user.getRole());
			ps.setTimestamp(7, new Timestamp(System.currentTimeMillis()));
			ps.setTimestamp(8, new Timestamp(System.currentTimeMillis()));

			i=ps.executeUpdate();


		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}

	@Override
	public void updateUser(User user) {

		String UPDATE_QUERY="update user set name=?,email=?,password=?,phone=?,address=?,lastLoginDate=? where id=?";

		Connection con=DBConnection.getConnection();

		try {
			PreparedStatement ps=con.prepareStatement(UPDATE_QUERY);

			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getPhone());
			ps.setString(5, user.getAddress());
			ps.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			ps.setInt(7, user.getId());

			ps.executeUpdate();



		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}


	}


	@Override
	public User getUser(int id) {

		String SELECT_QUERY="select * from user where id=?";

		User user=null;
		Connection con=DBConnection.getConnection();	

		try {
			PreparedStatement ps=con.prepareStatement(SELECT_QUERY);

			ps.setInt(1, id);

			ResultSet res=ps.executeQuery();

			while(res.next())
			{
				user=getUserResult(res);
			}



		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}


		return user;
	}

	@Override
	public void deleteUser(int id) {

		String DELETE_QUERY="delete from user where userId=?";

		Connection con=DBConnection.getConnection();

		try {
			PreparedStatement ps=con.prepareStatement(DELETE_QUERY);

			ps.setInt(1,id);

			ps.executeUpdate();



		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();

		}


	}

	@Override
	public List<User> getAllUser() {

		String SELECT_QUERY="select * from user";

		Connection con=DBConnection.getConnection();	


		List<User>users=new ArrayList<User>();

		try {
			Statement s=con.createStatement();

			ResultSet res=s.executeQuery(SELECT_QUERY);

			while(res.next())
			{
				User user=getUserResult(res);
				users.add(user);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return users;
	}


	@Override
	public User getUserByEmail(String email) {

		String SELECT_QUERY="select * from user where email=?";

		Connection con=DBConnection.getConnection();

		User user=null;

		try {
			PreparedStatement ps=con.prepareStatement(SELECT_QUERY);

			ps.setString(1, email);

			ResultSet res=ps.executeQuery();

			while(res.next())
			{
				user=getUserResult(res);
			}


		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return user;
	}
	
	@Override
	public List<User> getAllCustomers() {

	    String SELECT_QUERY =
	            "SELECT id, name, email, phone, address, role, "
	            + "createddate, lastlogindate "
	            + "FROM `user` WHERE role = 'customer' "
	            + "ORDER BY id DESC";

	    Connection con = DBConnection.getConnection();

	    List<User> customers = new ArrayList<User>();

	    try {

	        PreparedStatement ps = con.prepareStatement(SELECT_QUERY);

	        ResultSet res = ps.executeQuery();

	        while (res.next()) {

	            User user = new User(
	                    res.getInt("id"),
	                    res.getString("name"),
	                    res.getString("email"),
	                    null,
	                    res.getString("phone"),
	                    res.getString("address"),
	                    res.getString("role"),
	                    res.getTimestamp("createddate"),
	                    res.getTimestamp("lastlogindate")
	            );

	            customers.add(user);
	        }

	    } catch (SQLException e) {

	        e.printStackTrace();
	    }

	    return customers;
	}
	
	
	@Override
	public boolean updatePassword(int userId, String hashedPassword) {

	    String UPDATE_PASSWORD_QUERY =
	            "UPDATE `user` SET password = ? WHERE id = ?";

	    Connection con = DBConnection.getConnection();

	    try {

	        PreparedStatement ps = con.prepareStatement(UPDATE_PASSWORD_QUERY);

	        ps.setString(1, hashedPassword);
	        ps.setInt(2, userId);

	        return ps.executeUpdate() > 0;

	    } catch (SQLException e) {

	        e.printStackTrace();
	    }

	    return false;
	}

	public static User getUserResult(ResultSet res) throws SQLException
	{
		User user=null;

		int id=res.getInt("id");
		String name=res.getString("name");
		String email=res.getString("email");
		String password=res.getString("password");
		String phone=res.getString("phone");
		String address=res.getString("address");
		String role=res.getString("role");
		Timestamp createdDate=res.getTimestamp("createdDate");
		Timestamp lastLoginDate=res.getTimestamp("lastLoginDate");

		user=new User(id,name,email,password,phone,address,role,createdDate,lastLoginDate);

		return user;

	}




}
