<%-- 
    Document   : noticias
    Created on : 12/12/2025, 06:57:29 AM
    Author     : dell
--%>

<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Noticias - Portal IA</title>

    <!-- BOOTSTRAP + ICONOS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

    <style>
        body{
            background: #d8d8d8;
        }
        .btn-negro{
            background: black;
            color: white;
        }
        .btn-negro:hover{
            background: #333;
            color: white;
        }
        .tarjeta{
            background: white;
            border-radius: 8px;
            padding: 20px;
        }
        .contenedor-noticia{
            background: white;
            border-radius: 8px;
            padding: 15px;
        }
        .imagen-noticia{
            width: 100%;
            height: 140px;
            background: #bcbcbc;
            border-radius: 6px;
        }
    </style>
</head>

<body>

<!-- NAVBAR (MISMO QUE EL INDEX) -->
<nav class="navbar navbar-dark bg-dark px-4 mb-4">
    <a class="navbar-brand d-flex align-items-center text-white" href="index.jsp">
        <i class="bi bi-pc-display me-2" style="font-size: 28px;"></i>
        <span class="fw-bold">Portal IA</span>
    </a>

    <ul class="navbar-nav flex-row">
        <li class="nav-item mx-3"><a class="nav-link text-white" href="index.jsp">Inicio</a></li>
        <li class="nav-item mx-3"><a class="nav-link text-white" href="#">Acerca de</a></li>
        <li class="nav-item mx-3"><a class="nav-link text-white fw-bold" href="noticias.jsp">Noticias</a></li>
        <li class="nav-item mx-3"><a class="nav-link text-white" href="#">Legal</a></li>
    </ul>

    <div class="d-flex align-items-center">
        <form action="#" class="me-3">
            <input type="text" class="form-control form-control-sm" placeholder="Buscar...">
        </form>
        <a href="login.jsp" class="btn btn-sm btn-light">Iniciar Sesión</a>
    </div>
</nav>

<div class="container">

    <!-- Título -->
    <h2 class="mb-4">Noticias recientes</h2>

    <div class="row">
        <div class="col-md-8">

            <!-- LISTA DE NOTICIAS (DINÁMICA) -->
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/portal_ia_generativa","root",""
                    );

                    String sql = "SELECT titulo, cuerpo_html, fecha_publicacion FROM contenido ORDER BY fecha_publicacion DESC LIMIT 10";
                    PreparedStatement st = con.prepareStatement(sql);
                    ResultSet rs = st.executeQuery();

                    while(rs.next()){
            %>
                        <div class="contenedor-noticia mb-3">
                            <div class="row">
                                <div class="col-md-4">
                                    <!-- ICONO EN LUGAR DE IMAGEN -->
                                    <div class="imagen-noticia d-flex justify-content-center align-items-center">
                                        <i class="bi bi-newspaper" style="font-size: 50px;"></i>
                                    </div>
                                </div>
                                <div class="col-md-8">
                                    <h5><%= rs.getString("titulo") %></h5>
                                    <p><%= rs.getString("cuerpo_html").length() > 120 ?
                                            rs.getString("cuerpo_html").substring(0,120) + "..." :
                                            rs.getString("cuerpo_html")
                                        %></p>
                                    <small>Publicado: <%= rs.getString("fecha_publicacion") %></small>
                                </div>
                            </div>
                        </div>
            <%
                    }
                } catch(Exception e){
                    out.println("<p>Error cargando noticias: "+e.getMessage()+"</p>");
                }
            %>
        </div>

        <!-- FORMULARIO PARA AGREGAR NOTICIA -->
        <div class="col-md-4">
            <div class="tarjeta shadow">
                <h4>Agregar noticia</h4>

                <form action="insertar_noticia.jsp" method="post">

                    <label>Título</label>
                    <input type="text" name="titulo" class="form-control mb-2" required>

                    <label>Cuerpo (HTML permitido)</label>
                    <textarea name="cuerpo" class="form-control mb-2" rows="4" required></textarea>

                    <label>Categoría</label>
                    <input type="number" name="id_categoria" class="form-control mb-2" required>

                    <label>ID Autor</label>
                    <input type="number" name="id_autor" class="form-control mb-3" required>

                    <button type="submit" class="btn btn-negro w-100">Agregar</button>

                </form>
            </div>
        </div>
    </div>

</div>

</body>
</html>
