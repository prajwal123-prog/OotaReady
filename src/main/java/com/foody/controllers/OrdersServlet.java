
package com.foody.controllers;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.foody.daoimpl.MenuDAOImpl;
import com.foody.daoimpl.OrderDAOImpl;
import com.foody.daoimpl.OrderItemDAOImpl;
import com.foody.daoimpl.RestDAOImpl;
import com.foody.model.Menu;
import com.foody.model.Order;
import com.foody.model.OrderItem;
import com.foody.model.Restaurent;
import com.foody.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callOrders")
public class OrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/signin.html");
            return;
        }

        User user = (User) session.getAttribute("user");
        int userId = user.getId();

        OrderDAOImpl orderDAO = new OrderDAOImpl();
        OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
        RestDAOImpl restDAO = new RestDAOImpl();
        MenuDAOImpl menuDAO = new MenuDAOImpl();

        List<Order> orders = orderDAO.getOrdersByUserId(userId);

        Map<Integer, Restaurent> restaurants = new HashMap<>();
        Map<Integer, List<Menu>> orderMenus = new HashMap<>();
        Map<Integer, List<OrderItem>> orderItems = new HashMap<>();

        for (Order order : orders) {

            int orderId = order.getOrderId();
            int restId = order.getRestId();

            Restaurent restaurant = restDAO.getRestaurent(restId);
            restaurants.put(orderId, restaurant);

            List<OrderItem> items =
                    orderItemDAO.getItemsByOrderId(orderId);

            orderItems.put(orderId, items);

            List<Menu> menus = new ArrayList<>();

            for (OrderItem item : items) {
                Menu menu = menuDAO.getMenu(item.getMenuId());

                if (menu != null) {
                    menus.add(menu);
                }
            }

            orderMenus.put(orderId, menus);
        }

        req.setAttribute("orders", orders);
        req.setAttribute("restaurants", restaurants);
        req.setAttribute("orderItems", orderItems);
        req.setAttribute("orderMenus", orderMenus);

        req.getRequestDispatcher("/orders.jsp").forward(req, resp);
    }
}
