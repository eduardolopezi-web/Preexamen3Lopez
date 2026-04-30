<%@ page import="java.sql.*" %>
<%@ page import="modelo.Conexion" %>

<h2>Lista de Tips</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Título</th>
    <th>Descripción</th>
    <th>Acciones</th>
</tr>

<%
Connection con = Conexion.getConexion();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM tips");

while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("titulo") %></td>
    <td><%= rs.getString("descripcion") %></td>
    <td>
        <a href="eliminar.jsp?id=<%= rs.getInt("id") %>">Eliminar</a>
        |
        <a href="editar.jsp?id=<%= rs.getInt("id") %>">Editar</a>
    </td>
</tr>
<% } %>
</table>

<br>
<a href="index.jsp">Nuevo registro</a>