<%@page contentType="application/json" pageEncoding="UTF-8" session="true"%><%@page import="java.sql.*"%><%!
    private String jsonTexto(String valor) {
        if (valor == null) return "";
        StringBuilder salida = new StringBuilder();
        for (int i = 0; i < valor.length(); i++) {
            char c = valor.charAt(i);
            switch (c) {
                case '"': salida.append("\\\""); break;
                case '\\': salida.append("\\\\"); break;
                case '\b': salida.append("\\b"); break;
                case '\f': salida.append("\\f"); break;
                case '\n': salida.append("\\n"); break;
                case '\r': salida.append("\\r"); break;
                case '\t': salida.append("\\t"); break;
                default:
                    if (c < 32) salida.append(String.format("\\u%04x", (int)c));
                    else salida.append(c);
            }
        }
        return salida.toString();
    }
%><%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");
    response.setHeader("Cache-Control", "no-store");

    String usuario = (String) session.getAttribute("usuario");
    String nivel = (String) session.getAttribute("nivel");
    String entidad = request.getParameter("entidad");
    String accion = request.getParameter("accion");
    boolean vehiculo = "vehiculo".equals(entidad);
    boolean funcionario = "funcionario".equals(entidad);
    boolean item = "item".equals(entidad);
    boolean tipo = "tipo".equals(entidad);

    if (usuario == null) {
        response.setStatus(401);
        out.print("{\"mensaje\":\"La sesión expiró. Inicia sesión nuevamente.\"}");
        return;
    }
    if (!vehiculo && !funcionario && !item && !tipo) {
        response.setStatus(400);
        out.print("{\"mensaje\":\"Referencial desconocido.\"}");
        return;
    }
    if ((vehiculo && !"ADMIN".equals(nivel) && !"RECEPCION".equals(nivel))
            || (funcionario && !"ADMIN".equals(nivel))
            || ((item || tipo) && !"ADMIN".equals(nivel) && !"INSPECTOR".equals(nivel))) {
        response.setStatus(403);
        out.print("{\"mensaje\":\"No tienes permiso para administrar este referencial.\"}");
        return;
    }

    String tabla = vehiculo ? "VEHICULO" : (funcionario ? "FUNCIONARIO" : (item ? "ITEM" : "TIPO_ITEM"));
    String codigo = vehiculo ? "veh_cod" : (funcionario ? "fun_cod" : (item ? "item_cod" : "tipo_cod"));
    String[] campos = vehiculo
            ? new String[] {"veh_marca", "veh_color", "veh_modelo", "veh_tipo", "veh_placa"}
            : (funcionario
                ? new String[] {"fun_nombre", "fun_licencia_num"}
                : (item ? new String[] {"item_nombre", "tipo_cod"} : new String[] {"tipo_descripcion"}));
    Connection cn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        cn = new prgs.bdconexion().crearConexion();
        if ("tipos".equals(accion) && item) {
            ps = cn.prepareStatement("SELECT tipo_cod, tipo_descripcion FROM TIPO_ITEM ORDER BY tipo_descripcion, tipo_cod");
            rs = ps.executeQuery();
            StringBuilder json = new StringBuilder("{\"tipos\":[");
            boolean primero = true;
            while (rs.next()) {
                if (!primero) json.append(',');
                primero = false;
                json.append("{\"tipo_cod\":\"").append(jsonTexto(rs.getString("tipo_cod")))
                        .append("\",\"tipo_descripcion\":\"")
                        .append(jsonTexto(rs.getString("tipo_descripcion"))).append("\"}");
            }
            json.append("]}");
            out.print(json.toString());
        } else if ("listar".equals(accion)) {
            String filtro = request.getParameter("filtro");
            if (filtro == null) filtro = "";
            StringBuilder sql;
            if (item) {
                sql = new StringBuilder("SELECT i.item_cod, i.item_nombre, i.tipo_cod, t.tipo_descripcion "
                        + "FROM ITEM i INNER JOIN TIPO_ITEM t ON t.tipo_cod=i.tipo_cod");
                if (!filtro.trim().isEmpty()) {
                    sql.append(" WHERE i.item_nombre LIKE ? OR t.tipo_descripcion LIKE ?");
                }
                sql.append(" ORDER BY i.item_cod");
            } else {
                sql = new StringBuilder("SELECT ").append(codigo);
                for (int i = 0; i < campos.length; i++) sql.append(",").append(campos[i]);
                sql.append(" FROM ").append(tabla);
                if (!filtro.trim().isEmpty()) {
                    sql.append(" WHERE ");
                    for (int i = 0; i < campos.length; i++) {
                        if (i > 0) sql.append(" OR ");
                        sql.append(campos[i]).append(" LIKE ?");
                    }
                }
                sql.append(" ORDER BY ").append(codigo);
            }
            ps = cn.prepareStatement(sql.toString());
            if (!filtro.trim().isEmpty()) {
                if (item) {
                    ps.setString(1, "%" + filtro.trim() + "%");
                    ps.setString(2, "%" + filtro.trim() + "%");
                } else {
                    for (int i = 0; i < campos.length; i++) ps.setString(i + 1, "%" + filtro.trim() + "%");
                }
            }
            rs = ps.executeQuery();
            StringBuilder json = new StringBuilder("{\"registros\":[");
            boolean primero = true;
            while (rs.next()) {
                if (!primero) json.append(',');
                primero = false;
                json.append("{\"").append(codigo).append("\":\"")
                        .append(jsonTexto(rs.getString(codigo))).append('"');
                for (String campo : campos) {
                    json.append(",\"").append(campo).append("\":\"")
                            .append(jsonTexto(rs.getString(campo))).append('"');
                }
                if (item) {
                    json.append(",\"tipo_descripcion\":\"")
                            .append(jsonTexto(rs.getString("tipo_descripcion"))).append('"');
                }
                json.append('}');
            }
            json.append("]}");
            out.print(json.toString());
        } else if ("insertar".equals(accion) || "editar".equals(accion)) {
            String[] valores = new String[campos.length];
            for (int i = 0; i < campos.length; i++) {
                valores[i] = request.getParameter(campos[i]);
                if (valores[i] == null || valores[i].trim().isEmpty()) {
                    response.setStatus(400);
                    out.print("{\"mensaje\":\"Completa todos los campos obligatorios.\"}");
                    return;
                }
                valores[i] = valores[i].trim();
            }
            if (tipo) {
                String idEditar = request.getParameter("codigo");
                String sqlDuplicado = "SELECT COUNT(*) FROM TIPO_ITEM WHERE LOWER(TRIM(tipo_descripcion))=LOWER(?)";
                if ("editar".equals(accion)) sqlDuplicado += " AND tipo_cod<>?";
                ps = cn.prepareStatement(sqlDuplicado);
                ps.setString(1, valores[0]);
                if ("editar".equals(accion) && idEditar != null && idEditar.matches("\\d+")) {
                    ps.setInt(2, Integer.parseInt(idEditar));
                }
                rs = ps.executeQuery();
                rs.next();
                boolean duplicado = rs.getInt(1) > 0;
                rs.close();
                rs = null;
                ps.close();
                ps = null;
                if (duplicado) {
                    response.setStatus(409);
                    out.print("{\"mensaje\":\"Ya existe un tipo de ítem con ese nombre.\"}");
                    return;
                }
            }
            StringBuilder sql = new StringBuilder();
            if ("insertar".equals(accion)) {
                sql.append("INSERT INTO ").append(tabla).append(" (");
                for (int i = 0; i < campos.length; i++) {
                    if (i > 0) sql.append(',');
                    sql.append(campos[i]);
                }
                sql.append(") VALUES (");
                for (int i = 0; i < campos.length; i++) {
                    if (i > 0) sql.append(',');
                    sql.append('?');
                }
                sql.append(')');
            } else {
                sql.append("UPDATE ").append(tabla).append(" SET ");
                for (int i = 0; i < campos.length; i++) {
                    if (i > 0) sql.append(',');
                    sql.append(campos[i]).append("=?");
                }
                sql.append(" WHERE ").append(codigo).append("=?");
            }
            ps = cn.prepareStatement(sql.toString());
            for (int i = 0; i < valores.length; i++) ps.setString(i + 1, valores[i]);
            if ("editar".equals(accion)) {
                String id = request.getParameter("codigo");
                if (id == null || !id.matches("\\d+")) {
                    response.setStatus(400);
                    out.print("{\"mensaje\":\"Código inválido. Selecciona un registro de la tabla.\"}");
                    return;
                }
                ps.setInt(campos.length + 1, Integer.parseInt(id));
            }
            int cantidad = ps.executeUpdate();
            if ("editar".equals(accion) && cantidad == 0) {
                response.setStatus(404);
                out.print("{\"mensaje\":\"El registro ya no existe. Actualiza la lista e inténtalo otra vez.\"}");
            } else {
                out.print("{\"mensaje\":\"Registro "
                        + ("insertar".equals(accion) ? "agregado" : "actualizado")
                        + " correctamente.\"}");
            }
        } else if ("borrar".equals(accion)) {
            String id = request.getParameter("codigo");
            if (id == null || !id.matches("\\d+")) {
                response.setStatus(400);
                out.print("{\"mensaje\":\"Código inválido. Selecciona un registro de la tabla.\"}");
                return;
            }
            ps = cn.prepareStatement("DELETE FROM " + tabla + " WHERE " + codigo + "=?");
            ps.setInt(1, Integer.parseInt(id));
            int cantidad = ps.executeUpdate();
            if (cantidad == 0) {
                response.setStatus(404);
                out.print("{\"mensaje\":\"El registro ya no existe. Actualiza la lista.\"}");
            } else {
                out.print("{\"mensaje\":\"Registro eliminado correctamente.\"}");
            }
        } else {
            response.setStatus(400);
            out.print("{\"mensaje\":\"Operación desconocida.\"}");
        }
    } catch (SQLException e) {
        response.setStatus(500);
        if (item && e.getErrorCode() == 1452) {
            out.print("{\"mensaje\":\"El tipo de ítem seleccionado ya no existe. Actualiza la lista de tipos e inténtalo otra vez.\"}");
        } else if (item && e.getErrorCode() == 1451) {
            out.print("{\"mensaje\":\"No se puede eliminar este ítem porque ya forma parte de un detalle de inspección.\"}");
        } else if (e.getErrorCode() == 1062) {
            out.print("{\"mensaje\":\"Ese dato ya está registrado. Verifica la placa o el número de licencia.\"}");
        } else if (tipo && e.getErrorCode() == 1451) {
            out.print("{\"mensaje\":\"No se puede eliminar este tipo porque tiene ítems asociados. Primero reasigna esos ítems a otro tipo.\"}");
        } else if (e.getErrorCode() == 1451 || e.getErrorCode() == 1452) {
            out.print("{\"mensaje\":\"No se puede eliminar: este registro está relacionado con otros datos.\"}");
        } else {
            application.log("Error en el CRUD de " + entidad + ", acción " + accion, e);
            out.print("{\"mensaje\":\"Ocurrió un error al acceder a la base de datos. Revisa la conexión y vuelve a intentar.\"}");
        }
    } catch (Exception e) {
        response.setStatus(500);
        application.log("Error del CRUD de referenciales", e);
        out.print("{\"mensaje\":\"Ocurrió un error inesperado.\"}");
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException ignored) { }
        if (ps != null) try { ps.close(); } catch (SQLException ignored) { }
        if (cn != null) try { cn.close(); } catch (SQLException ignored) { }
    }
%>
