package com.foody.controllers;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.foody.daoimpl.DAOImpl;
import com.foody.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/callSignUp")
public class SignUpServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name=req.getParameter("name");
		String email=req.getParameter("email");
		String password=req.getParameter("password");
		String phone=req.getParameter("phone");
		String address=req.getParameter("address");
		String role = "customer";
		
		String hashpw=BCrypt.hashpw(password, BCrypt.gensalt());
		
		User user=new User(name,email,hashpw,phone,address,role);
		
		HttpSession session=req.getSession();
				
		
		DAOImpl userDao=new DAOImpl();
		int i=userDao.addUser(user);
		
		if(i==1)
		{
			resp.sendRedirect("callHome");
			session.setAttribute("user", user);
		}
		else
		{
			RequestDispatcher rd=req.getRequestDispatcher("signup.html");
			rd.forward(req, resp);
			
		}
		
		
	}

}
