<%-- 
    Document   : insertarNoticia
    Created on : 12/12/2025, 07:01:25 AM
    Author     : dell
--%>

<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");

    String titulo = request.getParameter("titulo");
    String cuerpo = request.getParameter("cuerpo_html");
    String fecha = request.getParameter("fecha_publicacion");
    String tipo = request.getParameter("tipo_contenido");
    String autor = request.getParameter("id_autor");
    String categoria = request.getParameter("id_categoria");

    Connection con = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/portal_ia_generativa","root","");

        String sql = "INSERT INTO contenido (titulo, cuerpo_html, fecha_publicacion, tipo_contenido, id_autor, id_categoria) VALUES (?, ?, ?, ?, ?, ?)";

        ps = con.prepareStatement(sql);
        ps.setString(1, titulo);
        ps.setString(2, cuerpo);
        ps.setString(3, fecha);
        ps.setString(4, tipo);
        ps.setInt(5, Integer.parseInt(autor));
        ps.setInt(6, Integer.parseInt(categoria));

        ps.executeUpdate();

        response.sendRedirect("noticia.jsp");

    } catch(Exception e){
        out.println("Error al insertar: " + e.getMessage());
    }
%>