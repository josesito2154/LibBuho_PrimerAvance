<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - LibBuho</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <jsp:include page="header.jsp" />
    
    <main class="main-container">
        <div class="register-container">
            <h2>Crear Cuenta</h2>
            
           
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
            
            <form method="POST" action="${pageContext.request.contextPath}/account/create" class="form-register">
                <fieldset>
                    <legend>Información Personal</legend>
                    
                    <div class="form-group">
                        <label for="nombre">Nombre:</label>
                        <input type="text" id="nombre" name="nombre" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="apellido">Apellido:</label>
                        <input type="text" id="apellido" name="apellido" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="fechaNacimiento">Fecha de Nacimiento:</label>
                        <input type="date" id="fechaNacimiento" name="fechaNacimiento" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="sexo">Sexo:</label>
                        <select id="sexo" name="sexo" required>
                            <option value="">-- Seleccionar --</option>
                            <option value="Masculino">Masculino</option>
                            <option value="Femenino">Femenino</option>
                            <option value="Otro">Otro</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="telefono">Teléfono:</label>
                        <input type="tel" id="telefono" name="telefono" required>
                    </div>
                </fieldset>
                
                <fieldset>
                    <legend>Información de Inicio de Sesión</legend>
                    
                    <div class="form-group">
                        <label for="correo">Correo Electrónico:</label>
                        <input type="email" id="correo" name="correo" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Contraseña:</label>
                        <input type="password" id="password" name="password" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmarPassword">Confirmar Contraseña:</label>
                        <input type="password" id="confirmarPassword" name="confirmarPassword" required>
                    </div>
                </fieldset>
                
                <button type="submit" class="btn-submit">Registrarse</button>
            </form>
        </div>
    </main>
</body>
</html>
