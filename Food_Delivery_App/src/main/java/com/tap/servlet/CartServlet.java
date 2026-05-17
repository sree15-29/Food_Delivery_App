package com.tap.servlet;

import java.io.IOException;

import com.tap.dao.MenuDAO;
import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/cart")
public class CartServlet extends HttpServlet{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
		HttpSession session = req.getSession(false);
        

        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        
        Cart cart = (Cart) session.getAttribute("cart");
        Integer oldRestaurantId = session.getAttribute("restaurantId") != null
                ? (Integer) session.getAttribute("restaurantId")
                : 0;
        String rid = req.getParameter("restaurantId");

        if (rid == null || rid.isEmpty()) {
            System.out.println("restaurantId missing");
            resp.sendRedirect("home");
            return;
        }

        int newRestaurantId = Integer.parseInt(rid);
        
        if (cart != null && oldRestaurantId != null && oldRestaurantId != newRestaurantId) {
            session.removeAttribute("cart");
            cart = null;
        }
        
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
            session.setAttribute("restaurantId", newRestaurantId);
        }
        
        String action = req.getParameter("action");
        
        try {
            if ("add".equals(action)) {
                addItemToCart(req, cart, newRestaurantId);
            } else if ("update".equals(action)) {
                updateCartItem(req, cart);
            } else if ("remove".equals(action)) {
                removeCartItem(req, cart);
            }
            
            session.setAttribute("cart", cart);
            resp.sendRedirect("cart.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("cart.jsp");
        }
    }

    private void addItemToCart(HttpServletRequest req, Cart cart, int restaurantId) throws Exception {
    	int menuId = Integer.parseInt(req.getParameter("menuId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));
        
        MenuDAO menuDAO = new MenuDAOImpl();
        Menu menuItem = menuDAO.getMenuById(menuId);
        
        // Create CartItem matching your constructor
        CartItem item = new CartItem(menuId,restaurantId,menuItem.getItemname(),quantity,menuItem.getPrice(),quantity * menuItem.getPrice());
        
        cart.getItems().put(menuId, item);
    }

    private void updateCartItem(HttpServletRequest req, Cart cart) {
        int itemId = Integer.parseInt(req.getParameter("itemId"));
        int newQuantity = Integer.parseInt(req.getParameter("quantity"));
        
        CartItem item = cart.getItems().get(itemId);
        if (item != null) {
            if (newQuantity <= 0) {
                cart.getItems().remove(itemId);
            } else {
                item.setQuantity(newQuantity);
                item.setTotalprice(newQuantity * item.getPrice());
            }
        }
    }

    private void removeCartItem(HttpServletRequest req, Cart cart) {
        int itemId = Integer.parseInt(req.getParameter("itemId"));
        cart.getItems().remove(itemId);
    }		


}
