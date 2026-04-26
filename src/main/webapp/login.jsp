<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Вход в систему</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="form-container">
    <h2 style="text-align:center; margin-bottom:30px;">Вход в аккаунт</h2>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/auth" method="post">
        <input type="hidden" name="action" value="login">

        <div class="form-group">
            <label>Имя пользователя:</label>
            <input type="text" name="username" required>
        </div>

        <div class="form-group">
            <label>Пароль:</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit" class="btn" style="width:100%;">Войти</button>
    </form>

    <p style="text-align:center; margin-top:20px;">
        Нет аккаунта? <a href="${pageContext.request.contextPath}/auth?action=register">Зарегистрироваться</a>
    </p>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
</body>
</html>