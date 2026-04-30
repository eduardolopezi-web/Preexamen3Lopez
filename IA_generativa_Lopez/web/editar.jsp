<%@ page import="java.sql.*" %>
<%@ page import="modelo.Conexion" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = Conexion.getConexion();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM tips WHERE id=?"
);

ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<h2>Editar Tip</h2>

<form action="actualizar.jsp" method="post">
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

    Título:<br>
    <input type="text" name="titulo" value="<%= rs.getString("titulo") %>"><br><br>

    Descripción:<br>
    <textarea name="descripcion"><%= rs.getString("descripcion") %></textarea><br><br>

    <input type="submit" value="Actualizar">
</form>