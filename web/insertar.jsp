<%-- 
    Document   : insertar
    Created on : 12/12/2025, 12:37:01 AM
    Author     : dell
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    String nombre = request.getParameter("nombre");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if(nombre == null || email == null || password == null){
        out.println("<h3>Faltan datos. Intenta de nuevo.</h3>");
        return;
    }

    // DATOS DE LA BD
    String url = "jdbc:mysql://localhost:3306/portal_ia_generativa?useSSL=false&serverTimezone=UTC";
    String user = "root";
    String pass = "";

    Connection con = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");  // <-- tu versión 5.1.23 usa ESTA
        con = DriverManager.getConnection(url, user, pass);

        String sql = "INSERT INTO usuario (nombre, email, password_hash, fecha_registro, id_rol) VALUES (?, ?, ?, NOW(), ?)";

        ps = con.prepareStatement(sql);
        ps.setString(1, nombre);
        ps.setString(2, email);
        ps.setString(3, password);
        ps.setInt(4, 1); // Asignamos rol por defecto (ej: 1 = usuario normal)

        ps.executeUpdate();

        out.println("<script>alert('Registro exitoso'); window.location='login.jsp';</script>");

    } catch(Exception e){
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
    } finally {
        if(ps != null) ps.close();
        if(con != null) con.close();
    }
%>