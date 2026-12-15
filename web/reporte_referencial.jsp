<%@ page session="true" import="java.sql.Connection,java.sql.Statement,java.sql.ResultSet" %>
<%@ include file="controles/chequearsesion.jsp" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="prgs.bdconexion" %>
<%!
    private String escaparHtml(String valor) {
        if (valor == null) return "";
        return valor.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<%
    String claveTabla = request.getParameter("tabla");
    String sql = null;
    String titulo = null;
    String[] encabezados = null;
    String nivel = (String) sesionOk.getAttribute("nivel");

    if ("vehiculos".equals(claveTabla)) {
        sql = "SELECT veh_cod, veh_marca, veh_modelo, veh_color, veh_tipo, veh_placa "
            + "FROM VEHICULO ORDER BY veh_marca, veh_modelo, veh_placa";
        titulo = "Listado de vehículos";
        encabezados = new String[] {"Código", "Marca", "Modelo", "Color", "Tipo", "Placa"};
    } else if ("funcionarios".equals(claveTabla)) {
        sql = "SELECT fun_cod, fun_nombre, fun_licencia_num "
            + "FROM FUNCIONARIO ORDER BY fun_nombre";
        titulo = "Listado de funcionarios";
        encabezados = new String[] {"Código", "Nombre", "N.º de licencia"};
    } else if ("tipos".equals(claveTabla)) {
        sql = "SELECT tipo_cod, tipo_descripcion FROM TIPO_ITEM ORDER BY tipo_descripcion";
        titulo = "Listado de tipos de ítem";
        encabezados = new String[] {"Código", "Tipo de ítem"};
    } else if ("items".equals(claveTabla)) {
        sql = "SELECT i.item_cod, i.item_nombre, t.tipo_descripcion "
            + "FROM ITEM i INNER JOIN TIPO_ITEM t ON t.tipo_cod = i.tipo_cod "
            + "ORDER BY t.tipo_descripcion, i.item_nombre";
        titulo = "Listado de ítems";
        encabezados = new String[] {"Código", "Ítem", "Tipo de ítem"};
    } else {
        response.sendError(404, "El reporte solicitado no existe.");
        return;
    }

    boolean autorizado = ("vehiculos".equals(claveTabla)
            && ("ADMIN".equals(nivel) || "RECEPCION".equals(nivel)))
        || ("funcionarios".equals(claveTabla) && "ADMIN".equals(nivel))
        || (("tipos".equals(claveTabla) || "items".equals(claveTabla))
            && ("ADMIN".equals(nivel) || "INSPECTOR".equals(nivel)));
    if (!autorizado) {
        response.sendError(403, "No tienes permiso para consultar este reporte.");
        return;
    }

    StringBuilder filas = new StringBuilder();
    int cantidad = 0;
    String mensajeError = null;
    bdconexion bd = new bdconexion();
    Connection conexion = null;
    Statement sentencia = null;
    ResultSet resultado = null;
    try {
        conexion = bd.crearConexion();
        sentencia = conexion.createStatement();
        resultado = sentencia.executeQuery(sql);
        while (resultado.next()) {
            filas.append("<tr>");
            for (int columna = 1; columna <= encabezados.length; columna++) {
                filas.append("<td>")
                     .append(escaparHtml(resultado.getString(columna)))
                     .append("</td>");
            }
            filas.append("</tr>");
            cantidad++;
        }
    } catch (Exception e) {
        mensajeError = "No se pudo cargar el reporte. Comprueba la conexión con FRT2026.";
    } finally {
        try { if (resultado != null) resultado.close(); } catch (Exception e) { }
        try { if (sentencia != null) sentencia.close(); } catch (Exception e) { }
        try { if (conexion != null) conexion.close(); } catch (Exception e) { }
    }

    String usuario = (String) sesionOk.getAttribute("usuario");
    String inicial = (usuario != null && usuario.length() > 0)
            ? usuario.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= escaparHtml(titulo) %> | AutoGest</title>
    <script src="js/tema.js"></script>
    <link href="graficos/unidad.ico" rel="shortcut icon">
    <link href="estetica/autogest.css" rel="stylesheet" type="text/css">
    <link href="estetica/reportes.css" rel="stylesheet" type="text/css">
</head>
<body>
    <a class="skip-link" href="#contenido">Saltar al contenido</a>
    <div class="app-shell">
        <header class="topbar report-topbar">
            <a class="brand" href="menu.jsp" aria-label="Volver al panel principal">
                <span class="brand-mark"><img src="graficos/logo.png" alt="Logo de AutoGest"></span>
            </a>
            <div class="report-heading">
                <span>REPORTES DEL TALLER</span>
                <strong><%= escaparHtml(titulo) %></strong>
            </div>
            <div class="report-user"><span class="avatar"><%= escaparHtml(inicial) %></span><%= escaparHtml(usuario) %></div>
            <div class="accessibility-tools">
                <div class="text-size-controls" role="group" aria-label="Tamaño del texto">
                    <button class="text-size-button text-size-small" type="button" data-font-size-choice="pequena" aria-label="Letra pequeña" aria-pressed="false">A</button>
                    <button class="text-size-button text-size-normal" type="button" data-font-size-choice="normal" aria-label="Letra mediana" aria-pressed="true">A</button>
                    <button class="text-size-button text-size-large" type="button" data-font-size-choice="grande" aria-label="Letra grande" aria-pressed="false">A</button>
                </div>
                <button class="theme-toggle" type="button" data-theme-toggle aria-pressed="false">Modo oscuro</button>
            </div>
        </header>

        <main class="report-main" id="contenido">
            <a class="report-back" href="menu.jsp">← Volver al menú principal</a>
            <section class="report-card" aria-labelledby="titulo-reporte">
                <div class="report-card-heading">
                    <div>
                        <p class="eyebrow">FRT · Ficha de Recepción de Autos</p>
                        <h1 id="titulo-reporte"><%= escaparHtml(titulo) %></h1>
                        <p class="report-description">Consulta de datos registrados en el sistema.</p>
                    </div>
                    <% if (mensajeError == null) { %>
                        <div class="report-actions">
                            <div class="report-count"><strong><%= cantidad %></strong><span>registros</span></div>
                            <a class="report-pdf-button" href="reporte_pdf.jsp?tabla=<%= claveTabla %>" aria-label="Descargar <%= escaparHtml(titulo) %> en PDF con JasperReports">Descargar PDF</a>
                        </div>
                    <% } %>
                </div>

                <% if (mensajeError != null) { %>
                    <p class="report-message report-error" role="alert"><%= escaparHtml(mensajeError) %></p>
                <% } else { %>
                    <div class="report-table-wrap">
                        <table class="report-table">
                            <caption class="visually-hidden"><%= escaparHtml(titulo) %></caption>
                            <thead><tr>
                                <% for (int i = 0; i < encabezados.length; i++) { %>
                                    <th scope="col"><%= escaparHtml(encabezados[i]) %></th>
                                <% } %>
                            </tr></thead>
                            <tbody>
                                <% if (cantidad == 0) { %>
                                    <tr><td class="report-empty" colspan="<%= encabezados.length %>">No hay registros para mostrar.</td></tr>
                                <% } else { %>
                                    <%= filas.toString() %>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                    <p class="report-footnote">Total de registros: <strong><%= cantidad %></strong></p>
                <% } %>
            </section>
        </main>
    </div>
</body>
</html>
