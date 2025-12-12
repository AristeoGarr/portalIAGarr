<%-- 
    Document   : nav
    Created on : 12/12/2025, 07:14:32 AM
    Author     : dell
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <nav class="navbar navbar-dark bg-dark px-4">

    <!-- LOGO A LA IZQUIERDA -->
    <a class="navbar-brand d-flex align-items-center text-white" href="index.jsp">
        <i class="bi bi-pc-display me-2" style="font-size: 28px;"></i>
        <span class="fw-bold">Portal IA</span>
    </a>

    <!-- OPCIONES AL CENTRO -->
    <ul class="navbar-nav flex-row">
        <li class="nav-item mx-3">
            <a class="nav-link text-white" href="index.jsp">Inicio</a>
        </li>
        <li class="nav-item mx-3">
            <a class="nav-link text-white" href="#">Acerca de</a>
        </li>
        <li class="nav-item mx-3">
            <a class="nav-link text-white" href="noticia.jsp">Noticias</a>
        </li>
        <li class="nav-item mx-3">
            <a class="nav-link text-white" href="#">Legal</a>
        </li>
    </ul>

    <!-- BUSCADOR Y BOTÓN A LA DERECHA -->
    <div class="d-flex align-items-center">
        <form action="#" class="me-3">
            <input type="text" class="form-control form-control-sm" placeholder="Buscar...">
        </form>

        <a href="login.jsp" class="btn btn-sm btn-light">
            Iniciar Sesión
        </a>
    </div>

</nav>
