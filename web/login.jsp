<%-- 
    Document   : login
    Created on : 12/12/2025, 12:27:59 AM
    Author     : dell
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Iniciar sesión</title>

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

        <h2 class="text-center mb-3">Iniciar sesión</h2>

        <!-- LINK DE REGRESO AL HOME -->
        <p class="text-center mb-4">
            <a href="index.jsp" class="text-decoration-none">← Regresar al inicio</a>
        </p>

        <form action="validar_login.jsp" method="post">
            <label>* Email</label>
            <input type="email" name="email" class="form-control mb-3" required>

            <label>* Contraseña</label>
            <input type="password" name="password" class="form-control mb-4" required>

            <button type="submit" class="btn btn-primary w-100">Iniciar sesión</button>
        </form>

        <!-- LINK PARA REGISTRARSE -->
        <p class="text-center mt-3">
            ¿No tienes cuenta?
            <a href="registro.jsp" class="text-decoration-none">Regístrate</a>
        </p>

    </div>
</div>

</body>
</html>