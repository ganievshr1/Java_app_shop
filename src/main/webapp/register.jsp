<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Регистрация</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/header.jsp"/>

<div class="form-container">
    <h2 style="text-align:center; margin-bottom:30px;">Регистрация нового пользователя</h2>

    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/auth" method="post">
        <input type="hidden" name="action" value="register">

        <div class="form-group">
            <label>Имя пользователя:</label>
            <input type="text" name="username" required>
        </div>

        <div class="form-group">
            <label>Email:</label>
            <input type="email" name="email" required>
        </div>

        <div class="form-group">
            <label>Пароль (мин. 4 символа):</label>
            <input type="password" name="password" required>
        </div>

        <div class="form-group">
            <label>Подтверждение пароля:</label>
            <input type="password" name="confirmPassword" required>
        </div>

        <button type="submit" class="btn" style="width:100%;">Зарегистрироваться</button>
    </form>

    <p style="text-align:center; margin-top:20px;">
        Уже есть аккаунт? <a href="${pageContext.request.contextPath}/auth?action=login">Войти</a>
    </p>
</div>

<jsp:include page="/WEB-INF/views/footer.jsp"/>
</body>
</html>