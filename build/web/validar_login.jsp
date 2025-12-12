<%-- 
    Document   : validar_login
    Created on : 12/12/2025, 12:55:53 AM
    Author     : dell
--%>

<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/portal_ia_generativa?useSSL=false&serverTimezone=UTC",
            "root",
            ""
        );

        PreparedStatement ps = con.prepareStatement(
            "SELECT id_usuario, nombre FROM usuario WHERE email=? AND password_hash=?"
        );
        ps.setString(1, email);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            // GUARDAR DATOS EN LA SESIÓN
            session.setAttribute("id_usuario", rs.getInt("id_usuario"));
            session.setAttribute("nombre_usuario", rs.getString("nombre"));

            response.sendRedirect("home.jsp");   // <-- Entra al index modificado
        } else {
            out.println("<script>alert('Datos incorrectos'); window.location='login.jsp';</script>");
        }

        con.close();
    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    }
%>