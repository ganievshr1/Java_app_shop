package com.shop.servlets;

import com.shop.dao.CartDAO;
import com.shop.beans.User;
import com.shop.beans.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();

    private boolean isAuthenticated(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/auth?action=login");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAuthenticated(request, response)) return;

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        String action = request.getParameter("action");

        if ("remove".equals(action)) {
            String cartIdParam = request.getParameter("cartId");
            if (cartIdParam != null) {
                int cartId = Integer.parseInt(cartIdParam);
                cartDAO.removeFromCart(cartId);
            }
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        List<CartItem> items = cartDAO.getCartItems(user.getId());
        double total = 0;
        for (CartItem item : items) {
            total += item.getTotalPrice();
        }

        request.setAttribute("cartItems", items);
        request.setAttribute("total", total);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAuthenticated(request, response)) return;

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            String productIdParam = request.getParameter("productId");
            String quantityParam = request.getParameter("quantity");

            if (productIdParam != null && quantityParam != null) {
                int productId = Integer.parseInt(productIdParam);
                int quantity = Integer.parseInt(quantityParam);
                cartDAO.addToCart(user.getId(), productId, quantity);
            }
            response.sendRedirect(request.getContextPath() + "/cart");

        } else if ("update".equals(action)) {
            String cartIdParam = request.getParameter("cartId");
            String quantityParam = request.getParameter("quantity");

            if (cartIdParam != null && quantityParam != null) {
                int cartId = Integer.parseInt(cartIdParam);
                int quantity = Integer.parseInt(quantityParam);
                cartDAO.updateQuantity(cartId, quantity);
            }
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}