<%-- 
    Document   : agregarNoticia
    Created on : 12/12/2025, 07:00:23 AM
    Author     : dell
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Agregar Noticia</title>
    <link rel="stylesheet" href="styles.css">
</head>

<body style="background:#e6e6e6;">
    <%@ include file="nav.jsp" %>

    <div class="container" style="margin-top:40px; max-width:600px;">
        <h2>Agregar Noticia</h2>

        <form action="insertarNoticia.jsp" method="post">
            Título:<br>
            <input type="text" name="titulo" required><br><br>

            Cuerpo (HTML o texto):<br>
            <textarea name="cuerpo_html" rows="6" required></textarea><br><br>

            Fecha de publicación:<br>
            <input type="date" name="fecha_publicacion" required><br><br>

            Tipo de contenido:<br>
            <input type="text" name="tipo_contenido" required><br><br>

            ID Autor:<br>
            <input type="number" name="id_autor" required><br><br>

            ID Categoría:<br>
            <input type="number" name="id_categoria" required><br><br>

            <button type="submit" class="btn btn-dark">Guardar</button>
        </form>
    </div>
</body>
</html>