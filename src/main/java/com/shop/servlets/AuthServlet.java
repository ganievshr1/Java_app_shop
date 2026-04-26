package com.shop.servlets;

import com.shop.beans.User;
import com.shop.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/products");
        } else if ("login".equals(action)) {
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        } else if ("register".equals(action)) {
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            User user = userDAO.loginUser(username, password);
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                response.sendRedirect(request.getContextPath() + "/products");
            } else {
                request.setAttribute("error", "Неверное имя пользователя или пароль");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
        } else if ("register".equals(action)) {
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");

            if (username == null || username.trim().isEmpty()) {
                request.setAttribute("error", "Имя пользователя не может быть пустым");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            if (password == null || password.length() < 4) {
                request.setAttribute("error", "Пароль должен содержать минимум 4 символа");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            if (!password.equals(confirmPassword)) {
                request.setAttribute("error", "Пароли не совпадают");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            if (userDAO.isUsernameExists(username)) {
                request.setAttribute("error", "Пользователь с таким именем уже существует");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            User user = new User(username, email, password);
            if (userDAO.registerUser(user)) {
                response.sendRedirect(request.getContextPath() + "/auth?action=login");
            } else {
                request.setAttribute("error", "Ошибка регистрации. Попробуйте еще раз");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }
        }
    }
}