<%@ page import="java.sql.*" %>
<%@ page import="modelo.Conexion" %>

<%
int id = Integer.parseInt(request.getParameter("id"));
String titulo = request.getParameter("titulo");
String descripcion = request.getParameter("descripcion");

Connection con = Conexion.getConexion();

PreparedStatement ps = con.prepareStatement(
"UPDATE tips SET titulo=?, descripcion=? WHERE id=?"
);

ps.setString(1, titulo);
ps.setString(2, descripcion);
ps.setInt(3, id);
ps.executeUpdate();

response.sendRedirect("listar.jsp");
%>