<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Registro de producto</title>
</head>
<body>

<%
  String codStr = request.getParameter("codigo");
  String nom = request.getParameter("nombre");
  String mar = request.getParameter("marca");
  String preStr = request.getParameter("precio");

  Connection conecta = null;
  PreparedStatement stCheck = null;
  PreparedStatement stInsert = null;
  ResultSet rs = null;

  try {
    int cod = Integer.parseInt(codStr.trim());
    double preci = Double.parseDouble(preStr.trim());

    Class.forName("com.mysql.cj.jdbc.Driver");
    conecta = DriverManager.getConnection(
      "jdbc:mysql://localhost:3306/prueba",
      "root",
      "n0m3l0"
    );

    stCheck = conecta.prepareStatement("SELECT 1 FROM productos WHERE codigo = ?");
    stCheck.setInt(1, cod);
    rs = stCheck.executeQuery();

    if (rs.next()) {
%>
      <script>
        alert(" Código duplicado: no se puede registrar un producto con el mismo código.");
        window.location.href = "registroProducto.html";
      </script>
<%
    } else {
      stInsert = conecta.prepareStatement(
        "INSERT INTO productos (codigo, nombre, marca, precio) VALUES (?,?,?,?)"
      );
      stInsert.setInt(1, cod);
      stInsert.setString(2, nom);
      stInsert.setString(3, mar);
      stInsert.setDouble(4, preci);

      stInsert.executeUpdate();
%>
      <script>
        alert("Producto registrado correctamente.");
        window.location.href = "listaProducto.jsp";
      </script>
<%
    }

  } catch (Exception e) {
%>
    <script>
      alert(" Error al registrar: <%= e.getMessage().replace("\"","\\\"") %>");
      window.location.href = "registroProducto.html";
    </script>
<%
  } finally {
    try { if (rs != null) rs.close(); } catch(Exception ex) {}
    try { if (stCheck != null) stCheck.close(); } catch(Exception ex) {}
    try { if (stInsert != null) stInsert.close(); } catch(Exception ex) {}
    try { if (conecta != null) conecta.close(); } catch(Exception ex) {}
  }
%>

</body>
</html>
