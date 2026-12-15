<%@ page session="true" buffer="none" trimDirectiveWhitespaces="true" import="java.sql.Connection,java.sql.Statement,java.sql.ResultSet,java.util.HashMap,java.util.Map,net.sf.jasperreports.engine.JasperCompileManager,net.sf.jasperreports.engine.JasperFillManager,net.sf.jasperreports.engine.JasperPrint,net.sf.jasperreports.engine.JasperReport,net.sf.jasperreports.engine.JasperExportManager,net.sf.jasperreports.engine.JRResultSetDataSource" %>
<%@ include file="controles/chequearsesion.jsp" %>
<%@ page contentType="application/pdf" pageEncoding="UTF-8" %>
<%@ page import="prgs.bdconexion" %>
<%
    String tabla = request.getParameter("tabla");
    String nivel = (String) sesionOk.getAttribute("nivel");
    String sql = null;
    String titulo = null;
    String archivo = null;
    String plantilla = null;

    if ("vehiculos".equals(tabla)) {
        sql = "SELECT veh_cod, veh_marca, veh_modelo, veh_color, veh_tipo, veh_placa FROM VEHICULO ORDER BY veh_marca, veh_modelo, veh_placa";
        titulo = "Listado de vehículos"; archivo = "Listado_Vehiculos.pdf"; plantilla = "/reportes/listado_vehiculos.jrxml";
    } else if ("funcionarios".equals(tabla)) {
        sql = "SELECT fun_cod, fun_nombre, fun_licencia_num FROM FUNCIONARIO ORDER BY fun_nombre";
        titulo = "Listado de funcionarios"; archivo = "Listado_Funcionarios.pdf"; plantilla = "/reportes/listado_funcionarios.jrxml";
    } else if ("tipos".equals(tabla)) {
        sql = "SELECT tipo_cod, tipo_descripcion FROM TIPO_ITEM ORDER BY tipo_descripcion";
        titulo = "Listado de tipos de ítem"; archivo = "Listado_Tipos_de_Item.pdf"; plantilla = "/reportes/listado_tipos.jrxml";
    } else if ("items".equals(tabla)) {
        sql = "SELECT i.item_cod, i.item_nombre, t.tipo_descripcion FROM ITEM i INNER JOIN TIPO_ITEM t ON t.tipo_cod = i.tipo_cod ORDER BY t.tipo_descripcion, i.item_nombre";
        titulo = "Listado de ítems"; archivo = "Listado_Items.pdf"; plantilla = "/reportes/listado_items.jrxml";
    }

    if (sql == null) { response.sendError(404, "El reporte solicitado no existe."); return; }
    boolean autorizado = ("vehiculos".equals(tabla) && ("ADMIN".equals(nivel) || "RECEPCION".equals(nivel)))
        || ("funcionarios".equals(tabla) && "ADMIN".equals(nivel))
        || (("tipos".equals(tabla) || "items".equals(tabla)) && ("ADMIN".equals(nivel) || "INSPECTOR".equals(nivel)));
    if (!autorizado) { response.sendError(403, "No tienes permiso para consultar este reporte."); return; }

    Connection conexion = null; Statement sentencia = null; ResultSet resultado = null;
    try {
        bdconexion bd = new bdconexion();
        conexion = bd.crearConexion();
        sentencia = conexion.createStatement();
        resultado = sentencia.executeQuery(sql);
        java.io.InputStream jrxml = application.getResourceAsStream(plantilla);
        if (jrxml == null) throw new Exception("No se encontró la plantilla JasperReports.");
        JasperReport reporte = JasperCompileManager.compileReport(jrxml);
        jrxml.close();
        Map parametros = new HashMap();
        parametros.put("tituloReporte", titulo);
        parametros.put("fechaGeneracion", new java.util.Date());
        JasperPrint impresion = JasperFillManager.fillReport(reporte, parametros, new JRResultSetDataSource(resultado));
        byte[] pdf = JasperExportManager.exportReportToPdf(impresion);
        response.reset();
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + archivo + "\"");
        response.setContentLength(pdf.length);
        response.getOutputStream().write(pdf);
        response.getOutputStream().flush();
    } catch (Exception e) {
        application.log("Error al generar el reporte PDF con JasperReports.", e);
        if (!response.isCommitted()) { response.reset(); response.sendError(500, "No se pudo generar el PDF del reporte. Comprueba la configuración de JasperReports y la conexión con FRT2026."); }
    } finally {
        try { if (resultado != null) resultado.close(); } catch (Exception e) { }
        try { if (sentencia != null) sentencia.close(); } catch (Exception e) { }
        try { if (conexion != null) conexion.close(); } catch (Exception e) { }
    }
%>
