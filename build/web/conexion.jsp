<%-- 
    Document   : conexion
    Created on : 24/10/2025, 08:48:55 AM
    Author     : dell
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>
<%
    Connection conexion = null;

    String url = "jdbc:mysql://localhost:3306/tu_basedatos?useUnicode=true&characterEncoding=UTF-8";
    String user = "root";
    String pass = "";   // cámbialo si tu usuario tiene contraseña

    try {
        Class.forName("com.mysql.jdbc.Driver"); // Driver correcto para 5.1.23
        conexion = DriverManager.getConnection(url, user, pass);
    } catch (Exception e) {
        out.println("<p style='color:red'>ERROR de conexión: " + e.getMessage() + "</p>");
    }

    // deja la variable disponible para otras páginas
    pageContext.setAttribute("conexion", conexion);
%>