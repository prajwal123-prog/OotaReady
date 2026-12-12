
package com.foody.dao;

import java.util.Map;

public interface AdminDAO {

    int getTotalOrders();

    double getTotalRevenue();

    int getTotalCustomers();

    int getTotalRestaurants();
    
    Map<String, Integer> getOrderStatusCounts();

    Map<String, Integer> getPaymentMethodCounts();

}
