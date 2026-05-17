package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Menu;
import com.tap.dao.MenuDAO;
import com.tap.daoimpl.MenuDAOImpl;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/menu")
public class MenuServlet extends HttpServlet{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    System.out.println("Hi from menu servlet...");

	    String idParam = req.getParameter("restaurantId");

	    if (idParam == null || idParam.equals("null") || idParam.isEmpty()) {
	        resp.sendRedirect("home.jsp");   // or home servlet
	        return;
	    }

	    int restaurantId;

	    try {
	        restaurantId = Integer.parseInt(idParam);
	    } catch (NumberFormatException e) {
	        resp.sendRedirect("home.jsp");
	        return;
	    }

	    MenuDAO mdao = new MenuDAOImpl();

	    List<Menu> menuByRestaurantId = mdao.getMenuByRestaurantId(restaurantId);

	    req.setAttribute("menuByRestaurantId", menuByRestaurantId);

	    RequestDispatcher rd = req.getRequestDispatcher("/menu.jsp");
	    rd.forward(req, resp);
	}

}
