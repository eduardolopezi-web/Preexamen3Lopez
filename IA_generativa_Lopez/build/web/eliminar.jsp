<%@ page import="java.sql.*" %>
<%@ page import="modelo.Conexion" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = Conexion.getConexion();

PreparedStatement ps = con.prepareStatement(
"DELETE FROM tips WHERE id=?"
);

ps.setInt(1, id);
ps.executeUpdate();

response.sendRedirect("listar.jsp");
%>