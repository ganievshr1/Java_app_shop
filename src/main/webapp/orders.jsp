<%@ page import="com.shop.beans.User" %>
<%@ page import="com.shop.beans.Order" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    Object userObj = session.getAttribute("user");
    User user = null;
    if (userObj instanceof User) {
        user = (User) userObj;
    }

    List<Order> orders = (List<Order>) request.getAttribute("orders");
    if (orders == null) {
        orders = new java.util.ArrayList<>();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Мои заказы</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container">
    <h1 style="margin:30px 0;">История заказов</h1>

    <c:if test="${empty orders}">
        <div style="text-align:center; padding:50px; background:white; border-radius:10px;">
            <p>У вас пока нет заказов</p>
            <a href="${pageContext.request.contextPath}/products" class="btn" style="margin-top:20px;">Перейти к покупкам</a>
        </div>
    </c:if>

    <c:forEach var="order" items="${orders}">
        <div class="order-card">
            <div class="order-header">
                <h3>Заказ №${order.id}</h3>
                <span class="order-status" style="
                    <c:if test='${order.status == "pending"}'>color:orange;</c:if>
                    <c:if test='${order.status == "completed"}'>color:green;</c:if>
                    <c:if test='${order.status == "cancelled"}'>color:red;</c:if>
                ">
                    <c:choose>
                        <c:when test="${order.status == 'pending'}">⏳ В обработке</c:when>
                        <c:when test="${order.status == 'completed'}">✅ Выполнен</c:when>
                        <c:when test="${order.status == 'cancelled'}">❌ Отменён</c:when>
                        <c:otherwise>${order.status}</c:otherwise>
                    </c:choose>
                </span>
            </div>
            <p><strong>Дата заказа:</strong> ${order.orderDate}</p>
            <p><strong>Адрес доставки:</strong> ${order.shippingAddress}</p>
            <p><strong>Сумма заказа:</strong> <span class="order-total">${order.totalAmount} ₽</span></p>

            <details style="margin-top:15px;">
                <summary style="cursor:pointer; color:#667eea;">Состав заказа</summary>
                <table style="width:100%; margin-top:10px; border-collapse:collapse;">
                    <thead>
                        <tr style="background:#f0f0f0;">
                            <th style="padding:8px;">Товар</th>
                            <th style="padding:8px;">Кол-во</th>
                            <th style="padding:8px;">Цена</th>
                            <th style="padding:8px;">Сумма</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${order.items}">
                            <tr>
                                <td style="padding:8px;">${item.productName}</td>
                                <td style="padding:8px;">${item.quantity}</td>
                                <td style="padding:8px;">${item.price} ₽</td>
                                <td style="padding:8px;">${item.price * item.quantity} ₽</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </details>
        </div>
    </c:forEach>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
</body>
</html>