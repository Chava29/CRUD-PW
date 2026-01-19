<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>

<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  <link rel="stylesheet" href="styles.css" type="text/css">
  <title>Consulta de producto</title>
</head>

<body>
  <h1>Resultado de la consulta</h1>

  <%
    String codigoStr = request.getParameter("codigo");

    // Si llegan sin parámetro (por si abren el JSP directo)
    if (codigoStr == null || codigoStr.trim().isEmpty()) {
      out.println("<p>Ingresa un código para consultar un producto.</p>");
    } else {
      try {
        int codigo = Integer.parseInt(codigoStr.trim());

        Connection conecta;
        PreparedStatement st;

        Class.forName("com.mysql.cj.jdbc.Driver");
        conecta = DriverManager.getConnection(
          "jdbc:mysql://localhost:3306/prueba",
          "root",
          "n0m3l0"
        );

        st = conecta.prepareStatement("SELECT * FROM productos WHERE codigo = ?");
        st.setInt(1, codigo);

        ResultSet rs = st.executeQuery();

        if (rs.next()) {
  %>

          <table class="tabla-bonita">
            <tr>
              <th>Código</th>
              <th>Nombre</th>
              <th>Marca</th>
              <th>Precio</th>
            </tr>
            <tr>
              <td><%= rs.getInt("codigo") %></td>
              <td><%= rs.getString("nombre") %></td>
              <td><%= rs.getString("marca") %></td>
              <td><%= rs.getDouble("precio") %></td>
            </tr>
          </table>

          <p>✅ Producto encontrado.</p>

  <%
        } else {
          out.println("<p>❌ No existe un producto con el código: <b>" + codigo + "</b></p>");
        }

        // cerrar (buena práctica)
        rs.close();
        st.close();
        conecta.close();

      } catch (NumberFormatException e) {
        out.println("<p>❌ Código inválido: debe ser numérico.</p>");
      } catch (Exception e) {
        out.println("<p>❌ Error al consultar: " + e.getMessage() + "</p>");
      }
    }
  %>

</body>
</html>
