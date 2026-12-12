package com.foody.controllers;

import java.io.IOException;
import java.util.List;

import com.foody.daoimpl.OrderDAOImpl;
import com.foody.model.Order;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/callProfile")
public class ProfileServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		
		HttpSession session=req.getSession();
		
		User user=(User)session.getAttribute("user");
		
		if(user==null)
		{
			resp.sendRedirect("signin.html");
		}
		else
		{	
			int userId=user.getId();
			
			OrderDAOImpl orderDAO=new OrderDAOImpl();
			List<Order> orders=orderDAO.getOrdersByUserId(userId);
			
			req.setAttribute("orders", orders);
			
			RequestDispatcher rd=req.getRequestDispatcher("profile.jsp");
			rd.forward(req, resp);
		}
		
		
		
	
	}

}
