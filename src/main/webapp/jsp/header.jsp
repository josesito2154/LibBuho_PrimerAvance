<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<header class="header">
    <div class="header-container">
        <div class="logo">
            <a href="${pageContext.request.contextPath}/" style="text-decoration: none; color: inherit;">
                <h1>LibBuho</h1>
            </a>
        </div>
        
        <div class="search-bar">
            <input type="text" placeholder="Buscar..." disabled>
            <button type="button" disabled>Buscar</button>
        </div>
        
        <div class="header-icons">
            <a href="" class="icon-link" title="Carrito">
                <span class="icon">🛒</span>
            </a>
            <a href="${pageContext.request.contextPath}/account/login" class="icon-link" title="Cuenta">
                <span class="icon">👤</span>
            </a>
        </div>
    </div>
</header>
