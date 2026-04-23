<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar Sesión - LibBuho</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <main class="main-container">
        <div class="login-container">
            <h2>Iniciar Sesión</h2>
            
            <% String success = (String) request.getAttribute("success"); %>
            <% String error = (String) request.getAttribute("error"); %>
            
            <% if (success != null) { %>
                <div class="message success-message">
                    <%= success %>
                </div>
            <% } %>
            
            <% if (error != null) { %>
                <div class="message error-message">
                    <%= error %>
                </div>
            <% } %>
            
            <form method="POST" action="${pageContext.request.contextPath}/account/login" class="form-login">
                <div class="form-group">
                    <label for="correo">Correo Electrónico:</label>
                    <input type="email" id="correo" name="correo" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Contraseña:</label>
                    <input type="password" id="password" name="password" required>
                </div>
                
                <button type="submit" class="btn-submit">Iniciar Sesión</button>
            </form>
            
            <div class="register-link">
                <p>¿No tienes cuenta? <a href="${pageContext.request.contextPath}/account/create">Regístrate</a></p>
            </div>
        </div>
    </main>
</body>
</html>
