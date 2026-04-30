<%@ page import="java.sql.*" %>
<%@ page import="modelo.Conexion" %>

<%
String titulo = request.getParameter("titulo");
String descripcion = request.getParameter("descripcion");

Connection con = Conexion.getConexion();

PreparedStatement ps = con.prepareStatement(
"INSERT INTO tips (titulo, descripcion) VALUES (?, ?)"
);

ps.setString(1, titulo);
ps.setString(2, descripcion);
ps.executeUpdate();

response.sendRedirect("listar.jsp");
%>  