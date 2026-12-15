<%@ page session="true" %>
<%@ page language="java" import="java.sql.*" %>

<jsp:useBean id="conexion" class="prgs.bdconexion" scope="page" />

<%
    String usu = request.getParameter("usuario") != null
            ? request.getParameter("usuario").trim() : "";
    String cla = request.getParameter("clave") != null
            ? request.getParameter("clave") : "";

    String mensaje = "Usuario y/o clave incorrectos.";
    Connection cn = null;
    PreparedStatement buscarUsuario = null;
    PreparedStatement actualizarUsuario = null;
    ResultSet rs = null;

    try {
        cn = conexion.crearConexion();

        // Se busca solamente por login para poder distinguir una clave
        // incorrecta de un usuario que ya se encuentra bloqueado.
        String sqlBuscar = "SELECT usu_cod, usu_nombre, usu_clave, "
                + "usu_nivel, usu_estado, usu_intentos "
                + "FROM USUARIO WHERE usu_login = ?";

        buscarUsuario = cn.prepareStatement(sqlBuscar);
        buscarUsuario.setString(1, usu);
        rs = buscarUsuario.executeQuery();

        if (rs.next()) {
            int codigo = rs.getInt("usu_cod");
            String claveGuardada = rs.getString("usu_clave");
            String estado = rs.getString("usu_estado");
            int intentos = rs.getInt("usu_intentos");

            if (!"ACTIVO".equalsIgnoreCase(estado)) {
                mensaje = "Usuario bloqueado. Consulte con el administrador.";
            } else if (claveGuardada.equals(cla)) {
                String sqlReiniciar = "UPDATE USUARIO SET usu_intentos = 0 "
                        + "WHERE usu_cod = ?";
                actualizarUsuario = cn.prepareStatement(sqlReiniciar);
                actualizarUsuario.setInt(1, codigo);
                actualizarUsuario.executeUpdate();

                HttpSession sesionOk = request.getSession();
                sesionOk.setAttribute("usuario", rs.getString("usu_nombre"));
                sesionOk.setAttribute("nivel", rs.getString("usu_nivel"));

                response.sendRedirect("menu.jsp");
                return;
            } else {
                intentos++;

                if (intentos >= 3) {
                    String sqlBloquear = "UPDATE USUARIO "
                            + "SET usu_intentos = 3, usu_estado = 'INACTIVO' "
                            + "WHERE usu_cod = ?";
                    actualizarUsuario = cn.prepareStatement(sqlBloquear);
                    actualizarUsuario.setInt(1, codigo);
                    actualizarUsuario.executeUpdate();
                    mensaje = "Usuario bloqueado por superar los 3 intentos permitidos.";
                } else {
                    String sqlIntento = "UPDATE USUARIO SET usu_intentos = ? "
                            + "WHERE usu_cod = ?";
                    actualizarUsuario = cn.prepareStatement(sqlIntento);
                    actualizarUsuario.setInt(1, intentos);
                    actualizarUsuario.setInt(2, codigo);
                    actualizarUsuario.executeUpdate();

                    int restantes = 3 - intentos;
                    mensaje = "Clave incorrecta. Le quedan " + restantes
                            + (restantes == 1 ? " intento." : " intentos.");
                }
            }
        }
    } finally {
        if (rs != null) {
            try { rs.close(); } catch (SQLException e) { }
        }
        if (buscarUsuario != null) {
            try { buscarUsuario.close(); } catch (SQLException e) { }
        }
        if (actualizarUsuario != null) {
            try { actualizarUsuario.close(); } catch (SQLException e) { }
        }
        if (cn != null) {
            try { cn.close(); } catch (SQLException e) { }
        }
    }
%>

<jsp:forward page="gui_acceso.jsp">
    <jsp:param name="error" value="<%= mensaje %>"/>
</jsp:forward>