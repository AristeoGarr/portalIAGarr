<%-- 
    Document   : home
    Created on : 12/12/2025, 12:57:10 AM
    Author     : dell
--%>
<%@ page session="true" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Portal IA</title>

    <!-- BOOTSTRAP -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <!-- ICONOS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>

<body>

<nav class="navbar navbar-dark bg-dark px-4">
    <a class="navbar-brand" href="home.jsp">Portal IA Generativa</a>

    <div>
        <% if (session.getAttribute("id_usuario") == null) { %>

            <!-- SI NO HA INICIADO SESIÓN -->
            <a href="login.jsp" class="btn btn-primary">Iniciar sesión</a>

        <% } else { %>

            <!-- SI YA INICIÓ SESIÓN -->
            <span class="text-white me-3">
                <i class="bi bi-person-circle"></i>
                <%= session.getAttribute("nombre_usuario") %>
            </span>

            <a href="logout.jsp" class="btn btn-danger btn-sm">Salir</a>

        <% } %>
    </div>
</nav>

<div class="container mt-5">
    <h1>Bienvenido al portal de IA generativa</h1>
    <p>Contenido del sitio...</p>
</div>

</body>
</html>