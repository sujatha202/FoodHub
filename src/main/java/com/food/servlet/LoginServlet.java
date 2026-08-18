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
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")


public class LoginServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	

		System.out.println("LoginServlet Called");

		String email = req.getParameter("email");
		String password = req.getParameter("password");

		System.out.println("Email = " + email);
		System.out.println("Password = " + password);
		
		UserDAOImpl userDAOImpl = new UserDAOImpl();
		User user = userDAOImpl.getUserByEmail(email);

		System.out.println("User = " + user);

		if (user == null) {
		    System.out.println("User not found");
		    resp.sendRedirect("login.html");
		    return;
		}

		String dbPassword = user.getPasword();

		System.out.println("DB Password = " + dbPassword);
		System.out.println("Entered Password = " + password);

		boolean match = BCrypt.checkpw(password, dbPassword);
		System.out.println("Password Match = " + match);

		if (match) {

		    System.out.println("Login Success");

		    HttpSession session = req.getSession();
		    session.setAttribute("user", user);

		    resp.sendRedirect("profile.jsp");

		} else {

		    System.out.println("Wrong Password");
		    resp.sendRedirect("login.html");
		}
	}
}
