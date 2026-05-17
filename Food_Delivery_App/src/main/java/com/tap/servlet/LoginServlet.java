package com.tap.servlet;

import java.io.IOException;

import com.tap.dao.UserDAO;
import com.tap.daoimpl.UserDAOImpl;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")  
public class LoginServlet  extends HttpServlet{
	private UserDAO userDAO;
	
	 @Override
	    public void init() throws ServletException {
	        userDAO = new UserDAOImpl();
	    }

	    @Override
	    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        // 1. Get form data
	        String email = req.getParameter("email");
	        String password = req.getParameter("password");

	        // 2. Validate user from DB
	        User user = userDAO.getUserByEmailId(email);

	        // 3. Check login
	        if (user != null && user.getPassword().equals(password)) {

	            // 4. Create session
	        	HttpSession session = req.getSession();

	        	session.setAttribute("user", user);
	        	session.setAttribute("userId", user.getUserid());

	            // optional: session timeout (30 min)
	            session.setMaxInactiveInterval(30 * 60);

	            // 5. Redirect to home page
	            resp.sendRedirect("home");

	        } else {

	            // 6. Invalid login
	            resp.sendRedirect("login.jsp?error=invalid");
	        }
	    }

	    @Override
	    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        // Always show login page
	        resp.sendRedirect("login.jsp");
	    }

}
