<%-- 
    Document   : index
    Created on : 12/12/2025, 12:04:06 AM
    Author     : dell
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <title>Portal IA Generativa</title>

    <!-- Bootstrap 5 vía CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
     <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <style>
        body {
            background-color: #e6e6e6; /* gris claro */
        }
        .nav-link {
            color: white !important;
            font-weight: 500;
        }
        .search-input {
            width: 200px;
        }
        .news-box img {
            width: 100%;
            height: 120px;
            object-fit: cover;
            background-color: #ccc;
        }
        footer a {
            color: white;
            text-decoration: none;
            margin-right: 15px;
        }
        .circle-icon {
            width: 12px;
            height: 12px;
            background-color: white;
            border-radius: 50%;
            display: inline-block;
            margin-left: 8px;
        }
    </style>
</head>

<body>

    <!-- ========= NAVBAR ========= -->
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
            <a class="nav-link text-white" href="#">Noticias</a>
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

    <!-- ========= PRIMERA SECCIÓN (2 RECTÁNGULOS) ========= -->
    <div class="container mt-4">
        <div class="row">

            <!-- Cuadro grande -->
            <div class="col-md-8 mb-3">
                <div class="p-4 bg-white rounded shadow-sm">
                    <h2>Explora los peligros de la IA Generativa</h2>
                    <p class="text-muted">Aprende, analiza y descubre cómo protegerte.</p>
                    <a href="#" class="btn btn-dark">Explora el contenido</a>
                </div>
            </div>

            <!-- Cuadro categorías -->
            <div class="col-md-4 mb-3">
                <div class="p-4 bg-white rounded shadow-sm">
                    <h5>Categorías principales</h5>
                    <br>
                    <ul>
                        <li>Redes sociales</li>
                        <li>Deepfakes</li>
                        <li>Aspecto Legal</li>
                        <li>¿Cómo funciona la IA?</li>
                    </ul>
                </div>
            </div>

        </div>
    </div>

    <!-- ========= SUBTÍTULO "Últimas noticias" ========= -->
    <div class="container mt-4">
    <h3 class="text-black mb-3">Últimas noticias</h3>

    <div class="row">

        <!-- Noticia 1 -->
        <div class="col-md-4">
            <div class="p-3 bg-white d-flex rounded shadow-sm">
                <div class="me-3 d-flex justify-content-center align-items-center" 
                     style="font-size: 50px;">
                    <i class="bi bi-exclamation-triangle-fill"></i>
                </div>
                <div>
                    <h5>Aumento de riesgos en IA</h5>
                    <p>Expertos alertan sobre el uso indebido de modelos generativos...</p>
                </div>
            </div>
        </div>

        <!-- Noticia 2 -->
        <div class="col-md-4">
            <div class="p-3 bg-white d-flex rounded shadow-sm">
                <div class="me-3 d-flex justify-content-center align-items-center" 
                     style="font-size: 50px;">
                    <i class="bi bi-robot"></i>
                </div>
                <div>
                    <h5>La IA y su impacto social</h5>
                    <p>Estudios indican que el uso de IA generativa está creciendo rápidamente...</p>
                </div>
            </div>
        </div>

        <!-- Noticia 3 -->
        <div class="col-md-4">
            <div class="p-3 bg-white d-flex rounded shadow-sm">
                <div class="me-3 d-flex justify-content-center align-items-center" 
                     style="font-size: 50px;">
                    <i class="bi bi-shield-lock-fill"></i>
                </div>
                <div>
                    <h5>Casos legales recientes</h5>
                    <p>Se han registrado demandas por deepfakes y violaciones de privacidad...</p>
                </div>
            </div>
        </div>

    </div>
</div>

    <!-- ========= FOOTER ========= -->
    <footer class="bg-dark text-white p-3 mt-4">
        <div class="container d-flex justify-content-between">
            
            <div>
                <a href="#">Términos y condiciones</a>
                <a href="#">Privacidad</a>
                <a href="#">Contacto</a>
            </div>

            <div>
                <span class="circle-icon"></span>
                <span class="circle-icon"></span>
                <span class="circle-icon"></span>
            </div>

        </div>
    </footer>

    <!-- Bootstrap JS vía CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>