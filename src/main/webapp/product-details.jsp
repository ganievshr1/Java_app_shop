<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>${product.name}</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="container" style="max-width:800px; margin:30px auto; background:white; padding:30px; border-radius:10px; box-shadow:0 2px 10px rgba(0,0,0,0.1);">
    <h1>${product.name}</h1>
    <p style="color:#666; line-height:1.6; margin:20px 0;">${product.description}</p>

    <hr style="margin:20px 0;">

    <p><strong>Цена:</strong> <span style="font-size:28px; color:#667eea; font-weight:bold;">${product.price} ₽</span></p>
    <p><strong>На складе:</strong> ${product.stock} шт.</p>

    <c:if test="${product.stock > 0}">
        <form action="${pageContext.request.contextPath}/cart" method="post" style="margin:30px 0;">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="productId" value="${product.id}">
            <div class="form-group">
                <label>Количество:</label>
                <input type="number" name="quantity" value="1" min="1" max="${product.stock}" style="width:100px;">
            </div>
            <button type="submit" class="btn">🛒 Добавить в корзину</button>
        </form>
    </c:if>

    <c:if test="${product.stock == 0}">
        <p style="color:red;">Товар временно отсутствует</p>
    </c:if>

    <div style="margin-top:30px;">
        <a href="${pageContext.request.contextPath}/products" class="btn btn-small">← Назад к товарам</a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
</body>
</html>