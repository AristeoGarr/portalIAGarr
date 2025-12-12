<%-- 
    Document   : registro
    Created on : 11/12/2025, 11:17:49 PM
    Author     : dell
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
    <meta charset="UTF-8">
    <title>Registro</title>

    <!-- BOOTSTRAP CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
   


    <style>
        body{
            background: #cfcfcf;
        }
        .cuadro{
            background: white;
            border-radius: 8px;
            padding: 30px;
            width: 400px;
        }
        .btn-negro{
            background: black;
            color: white;
        }
        .btn-negro:hover{
            background: #333;
            color: white;
        }
    </style>
</head>
<body>

<div class="d-flex justify-content-center align-items-center vh-100">
    <div class="cuadro shadow">

        <h2 class="text-center mb-3">Registro</h2>

        <!-- LINK DE REGRESO AL HOME -->
        <p class="text-center">
            <a href="index.jsp" class="text-decoration-none">← Regresar al inicio</a>
        </p>

        <form action="insertar.jsp" method="post">
            <label>* Nombre</label>
            <input type="text" name="nombre" class="form-control mb-3" required>

            <label>* Email</label>
            <input type="email" name="email" class="form-control mb-3" required>

            <label>* Contraseña</label>
            <input type="password" name="password" class="form-control mb-4" required>

            <button type="submit" class="btn btn-negro w-100">Registrar</button>
        </form>

    </div>
</div>

</body>
</html>