
package com.foody.daoimpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;

import com.foody.dao.AdminDAO;
import com.foody.utility.DBConnection;

public class AdminDAOImpl implements AdminDAO {

    @Override
    public int getTotalOrders() {

        String query = "SELECT COUNT(*) FROM `order`";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public double getTotalRevenue() {

        String query = "SELECT COALESCE(SUM(total_amount), 0) "
                     + "FROM `order` WHERE status = 'DELIVERED'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getDouble(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0.0;
    }
    
    @Override
    public int getTotalCustomers() {

        String query = "SELECT COUNT(*) FROM `user` WHERE role = 'customer'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int getTotalRestaurants() {

        String query = "SELECT COUNT(*) FROM restaurent";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
    

@Override
public Map<String, Integer> getOrderStatusCounts() {

    Map<String, Integer> statusCounts = new LinkedHashMap<>();

    statusCounts.put("PENDING", 0);
    statusCounts.put("CONFIRMED", 0);
    statusCounts.put("PREPARING", 0);
    statusCounts.put("OUT_FOR_DELIVERY", 0);
    statusCounts.put("DELIVERED", 0);
    statusCounts.put("CANCELLED", 0);

    String query =
            "SELECT status, COUNT(*) AS total "
            + "FROM `order` GROUP BY status";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(query);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            String status = rs.getString("status");
            int count = rs.getInt("total");

            statusCounts.put(status, count);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return statusCounts;
}


@Override
public Map<String, Integer> getPaymentMethodCounts() {

    Map<String, Integer> paymentCounts = new LinkedHashMap<>();

    paymentCounts.put("COD", 0);
    paymentCounts.put("UPI", 0);
    paymentCounts.put("CARD", 0);
    paymentCounts.put("NET_BANKING", 0);

    String query =
            "SELECT payment_method, COUNT(*) AS total "
            + "FROM `order` GROUP BY payment_method";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(query);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            String paymentMethod = rs.getString("payment_method");
            int count = rs.getInt("total");

            paymentCounts.put(paymentMethod, count);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return paymentCounts;
}

}
