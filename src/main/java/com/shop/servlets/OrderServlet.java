package com.shop.servlets;

import com.shop.dao.OrderDAO;
import com.shop.beans.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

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

        request.setAttribute("orders", orderDAO.getUserOrders(user.getId()));
        request.getRequestDispatcher("/orders.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAuthenticated(request, response)) return;

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        String action = request.getParameter("action");

        if ("checkout".equals(action)) {
            String shippingAddress = request.getParameter("shippingAddress");

            if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Укажите адрес доставки");
                return;
            }

            int orderId = orderDAO.createOrder(user.getId(), shippingAddress);

            if (orderId > 0) {
                response.sendRedirect(request.getContextPath() + "/order");
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Корзина пуста или ошибка оформления заказа");
            }
        }
    }
}