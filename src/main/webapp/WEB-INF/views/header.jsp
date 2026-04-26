<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header style="background:#333; color:white; padding:15px; box-shadow:0 2px 5px rgba(0,0,0,0.1);">
    <div style="max-width:1200px; margin:0 auto; display:flex; justify-content:space-between; align-items:center;">
        <a href="${pageContext.request.contextPath}/products" style="color:white; font-size:24px; text-decoration:none; font-weight:bold;">
            🛍️ MyShop
        </a>
        <nav>
            <a href="${pageContext.request.contextPath}/products" style="color:white; margin:0 15px; text-decoration:none;">Каталог</a>

            <c:if test="${not empty sessionScope.user}">
                <a href="${pageContext.request.contextPath}/cart" style="color:white; margin:0 15px; text-decoration:none;">Корзина</a>
                <a href="${pageContext.request.contextPath}/order" style="color:white; margin:0 15px; text-decoration:none;">Заказы</a>
                <span style="margin:0 15px;">Привет, ${sessionScope.user.username}!</span>
                <a href="${pageContext.request.contextPath}/auth?action=logout" style="color:white; margin:0 15px; text-decoration:none;">Выход</a>
            </c:if>

            <c:if test="${empty sessionScope.user}">
                <a href="${pageContext.request.contextPath}/auth?action=login" style="color:white; margin:0 15px; text-decoration:none;">Вход</a>
                <a href="${pageContext.request.contextPath}/auth?action=register" style="color:white; margin:0 15px; text-decoration:none;">Регистрация</a>
            </c:if>
        </nav>
    </div>
</header>