package com.shop.servlets;

import com.shop.dao.ProductDAO;
import com.shop.dao.CategoryDAO;
import com.shop.beans.Product;
import com.shop.beans.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();
    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String categoryIdParam = request.getParameter("category");
        String searchParam = request.getParameter("search");

        List<Product> products;

        if (searchParam != null && !searchParam.trim().isEmpty()) {
            products = productDAO.searchProducts(searchParam);
            request.setAttribute("searchKeyword", searchParam);
        }
        else if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
            int categoryId = Integer.parseInt(categoryIdParam);
            products = productDAO.getProductsByCategory(categoryId);
            request.setAttribute("selectedCategory", categoryId);
        }
        else {
            products = productDAO.getAllProducts();
        }

        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }
}