<%-- 
    Document   : noticia
    Created on : 12/12/2025, 06:59:29 AM
    Author     : dell
--%>

<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <title>Noticias</title>
    <link rel="stylesheet" href="styles.css">
</head>

<body style="background:#e6e6e6;">
    <%@ include file="nav.jsp" %>
<%@ include file="nav.jsp" %>
    <div class="container" style="margin-top:40px;">

        <h2>Noticias</h2>
        <a href="agregarNoticia.jsp" class="btn btn-dark">Agregar noticia</a>

        <div class="news-container">
        <%
            Connection con = null;
            Statement st = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portal_ia_generativa","root","");
                st = con.createStatement();
                rs = st.executeQuery("SELECT titulo, cuerpo_html, fecha_publicacion FROM contenido ORDER BY fecha_publicacion DESC");

                while (rs.next()) {
        %>

        <div class="news-card">
            <h3><%= rs.getString("titulo") %></h3>
            <p><%= rs.getString("cuerpo_html") %></p>
            <small><b>Fecha:</b> <%= rs.getString("fecha_publicacion") %></small>
        </div>

        <% 
                }
            } catch(Exception e) {
                out.println("Error: " + e.getMessage());
            } 
        %>
        </div>
    </div>
</body>
</html>