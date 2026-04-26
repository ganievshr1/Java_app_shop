<%@ page import="com.shop.beans.User" %>
<%@ page import="com.shop.beans.Product" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    Object userObj = session.getAttribute("user");
    User user = null;
    if (userObj instanceof User) {
        user = (User) userObj;
    }

    List<Product> products = (List<Product>) request.getAttribute("products");
    if (products == null) {
        products = new java.util.ArrayList<>();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Каталог товаров</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container">
    <h1 style="text-align:center; margin:30px 0;">Наши товары</h1>

    <!-- Категории -->
    <div class="categories-sidebar">
        <h3>Категории</h3>
        <div class="category-list">
            <a href="${pageContext.request.contextPath}/products" class="category-item ${empty param.category ? 'active' : ''}">Все</a>
            <c:forEach var="cat" items="${categories}">
                <a href="${pageContext.request.contextPath}/products?category=${cat.id}"
                   class="category-item ${selectedCategory == cat.id ? 'active' : ''}">
                    ${cat.name}
                </a>
            </c:forEach>
        </div>
    </div>

    <!-- Поиск -->
    <form action="${pageContext.request.contextPath}/products" method="get" style="margin:20px 0; text-align:center;">
        <input type="text" name="search" placeholder="Поиск товаров..." value="${param.search}"
               style="padding:10px; width:300px; border:1px solid #ddd; border-radius:5px;">
        <button type="submit" class="btn">Искать</button>
    </form>

    <!-- Результаты поиска -->
    <c:if test="${not empty param.search}">
        <p style="margin:20px 0;">Результаты поиска по запросу: <strong>${param.search}</strong></p>
    </c:if>

    <!-- Товары -->
    <div class="products-grid">
        <c:forEach var="product" items="${products}">
            <div class="product-card">
                <h3>${product.name}</h3>
                <p style="padding:0 15px; color:#666; font-size:14px;">${product.description}</p>
                <div class="price">${product.price} ₽</div>
                <div class="product-actions">
                    <a href="${pageContext.request.contextPath}/product-details?id=${product.id}" class="btn btn-small">Подробнее</a>
                </div>
            </div>
        </c:forEach>
    </div>

    <c:if test="${empty products}">
        <p style="text-align:center; margin:50px;">Товары не найдены</p>
    </c:if>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
</body>
</html>