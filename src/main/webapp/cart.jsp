<%@ page import="com.shop.beans.User" %>
<%@ page import="com.shop.beans.CartItem" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    Object userObj = session.getAttribute("user");
    User user = null;
    if (userObj instanceof User) {
        user = (User) userObj;
    }

    List<CartItem> cartItems = (List<CartItem>) request.getAttribute("cartItems");
    if (cartItems == null) {
        cartItems = new java.util.ArrayList<>();
    }

    Double total = (Double) request.getAttribute("total");
    if (total == null) {
        total = 0.0;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Корзина</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container">
    <h1 style="margin:30px 0;">Моя корзина</h1>

    <c:if test="${empty cartItems}">
        <div style="text-align:center; padding:50px; background:white; border-radius:10px;">
            <p>Ваша корзина пуста</p>
            <a href="${pageContext.request.contextPath}/products" class="btn" style="margin-top:20px;">Перейти к покупкам</a>
        </div>
    </c:if>

    <c:if test="${not empty cartItems}">
        <table class="cart-table">
            <thead>
                <tr>
                    <th>Товар</th>
                    <th>Цена</th>
                    <th>Количество</th>
                    <th>Сумма</th>
                    <th></th>
                 </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${cartItems}">
                    <tr>
                        <td>${item.product.name}</td>
                        <td>${item.product.price} ₽</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/cart" method="post" style="display:flex; gap:10px;">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="cartId" value="${item.id}">
                                <input type="number" name="quantity" value="${item.quantity}" min="1" style="width:70px;">
                                <button type="submit" class="btn-small">Обновить</button>
                            </form>
                         </td>
                         <td>${item.product.price * item.quantity} ₽</td>
                         <td>
                            <a href="${pageContext.request.contextPath}/cart?action=remove&cartId=${item.id}"
                               class="btn-danger btn-small"
                               onclick="return confirm('Удалить товар из корзины?')">Удалить</a>
                         </td>
                     </tr>
                </c:forEach>
            </tbody>
            <tfoot>
                <tr style="background:#f9f9f9;">
                    <td colspan="3" style="text-align:right; font-weight:bold;">Итого:</td>
                    <td colspan="2" style="font-size:20px; color:#667eea; font-weight:bold;">${total} ₽</td>
                </tr>
            </tfoot>
        </table>

        <div style="margin:30px 0; text-align:right;">
            <form action="${pageContext.request.contextPath}/order" method="post">
                <input type="hidden" name="action" value="checkout">
                <div class="form-group">
                    <label>Адрес доставки:</label>
                    <textarea name="shippingAddress" rows="3" required style="width:100%; max-width:400px;"></textarea>
                </div>
                <button type="submit" class="btn">Оформить заказ</button>
            </form>
        </div>
    </c:if>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
</body>
</html>