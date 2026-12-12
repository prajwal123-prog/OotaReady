package com.foody.controllers;

import java.io.IOException;
import java.util.List;

import com.foody.daoimpl.MenuDAOImpl;
import com.foody.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/category")
public class CategoryServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		MenuDAOImpl allMenu=new MenuDAOImpl();
		
		String category=req.getParameter("category");
		List<Menu> menuItems=allMenu.getMenuByCategory(category);
		
		req.setAttribute("menus", menuItems);
		RequestDispatcher rd=req.getRequestDispatcher("menu.jsp");
		rd.forward(req, resp);
		
	
	}

}
