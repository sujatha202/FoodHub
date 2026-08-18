package com.food.servlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/register")

public class RegisterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String username = req.getParameter("username");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String role = req.getParameter("role");
		
		
		String hashpw = BCrypt.hashpw(password, BCrypt.gensalt());

		System.out.println(hashpw);
		System.out.println(hashpw.length());
		
		User user = new User(username, email, hashpw, role);
		
		UserDAOImpl userDAOImpl = new UserDAOImpl();
		
		System.out.println("RegisterServlet Called");

		int i = userDAOImpl.addUser(user);

		System.out.println("Inserted Rows = " + i);

		if(i == 1) {
		    System.out.println("Redirecting to Login");
		    resp.sendRedirect(req.getContextPath() + "/login.html");
		} else {
		    System.out.println("Registration Failed");
		    resp.sendRedirect(req.getContextPath() + "/register.html");
		}
		
	}

	
	
}
