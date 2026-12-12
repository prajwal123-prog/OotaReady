package com.foody.controllers;

import java.io.IOException;

import com.foody.daoimpl.MenuDAOImpl;
import com.foody.daoimpl.RestDAOImpl;
import com.foody.model.Cart;
import com.foody.model.CartItem;
import com.foody.model.Menu;
import com.foody.daoimpl.RestDAOImpl;
import com.foody.model.Restaurent;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/callCart")
public class CartServlet extends HttpServlet {
	

@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

    String action = req.getParameter("action");

    HttpSession session = req.getSession();
    Cart cart = (Cart) session.getAttribute("cart");

    try {

        if ("add".equals(action)) {

            int menuId = Integer.parseInt(req.getParameter("menuId"));
            int restId = Integer.parseInt(req.getParameter("restaurentId"));
            int quantity = Integer.parseInt(req.getParameter("quantity"));

            if (quantity <= 0) {
                resp.sendRedirect(req.getContextPath() + "/callHome");
                return;
            }

            // Validate menu item
            MenuDAOImpl menuDao = new MenuDAOImpl();
            Menu menu = menuDao.getMenu(menuId);

            if (menu == null || !menu.getIsAvailable()
                    || menu.getRestId() != restId) {

                resp.sendRedirect(req.getContextPath() + "/callHome");
                return;
            }

            // Validate restaurant status
            RestDAOImpl restDao = new RestDAOImpl();
            Restaurent restaurant = restDao.getRestaurent(menu.getRestId());

            if (restaurant == null || !restaurant.isActive()) {

                resp.sendRedirect(req.getContextPath() + "/callHome");
                return;
            }

            // Preserve existing single-restaurant cart functionality
            Integer oldRestId =
                    (Integer) session.getAttribute("restaurentId");

            if (cart == null || oldRestId == null
                    || menu.getRestId() != oldRestId) {

                cart = new Cart();

                session.setAttribute("cart", cart);
                session.setAttribute("restaurentId", menu.getRestId());
            }

            addItemToCart(cart, menu, quantity);

        } else if ("update".equals(action)) {

            if (cart == null) {
                resp.sendRedirect(req.getContextPath() + "/cart.jsp");
                return;
            }

            updateItemInCart(cart, req);

        } else if ("delete".equals(action)) {

            if (cart == null) {
                resp.sendRedirect(req.getContextPath() + "/cart.jsp");
                return;
            }

            deleteItemFromCart(cart, req);

        } else {

            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

    } catch (NumberFormatException e) {

        resp.sendRedirect(req.getContextPath() + "/callHome");
        return;
    }

    resp.sendRedirect(req.getContextPath() + "/cart.jsp");
}


	
	
private void addItemToCart(Cart cart, Menu menu, int quantity) {

    CartItem cartItem = new CartItem(
            menu.getMenuID(),
            menu.getRestId(),
            menu.getItemName(),
            menu.getPrice(),
            quantity,
            menu.getImagePath()
    );

    cart.addItem(cartItem);
}

	private void updateItemInCart(Cart cart, HttpServletRequest req) {
		
		int menuId=Integer.parseInt(req.getParameter("menuId"));
		int quantity=Integer.parseInt(req.getParameter("quantity"));
		
		cart.updateItem(menuId,quantity);
	
	}
	
	private void deleteItemFromCart(Cart cart, HttpServletRequest req) {
		
		int menuId=Integer.parseInt(req.getParameter("menuId"));
		
		cart.deleteItem(menuId);
	
	}
	
	
	
}
