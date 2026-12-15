<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="controles/chequearsesion.jsp"%>
<%
    String nivel = (String) sesionOk.getAttribute("nivel");
    if (!"ADMIN".equals(nivel) && !"RECEPCION".equals(nivel)) {
        response.sendRedirect("menu.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Vehículos | AutoGest</title>
    <script src="js/tema.js"></script>
    <link href="graficos/unidad.ico" rel="shortcut icon">
    <link rel="stylesheet" href="estetica/bootstrap.min.css">
    <link rel="stylesheet" href="estetica/alertify.core.css">
    <link rel="stylesheet" href="estetica/alertify.default.css">
    <link rel="stylesheet" href="estetica/autogest.css">
    <link rel="stylesheet" href="estetica/referenciales.css">
</head>
<body>
<a class="skip-link" href="#contenido-principal">Saltar al contenido</a>
<div class="app-shell">
    <header class="topbar crud-topbar">
        <a class="brand" href="menu.jsp">
            <span class="brand-mark"><img src="graficos/logo.png" alt="AutoGest"></span>
            <span class="brand-name"><strong>FRT AutoGest</strong><small>Sistema de gestión vehicular</small></span>
        </a>
        <div class="crud-topbar-right">
            <span class="role-badge"><%= nivel %></span>
            <a class="topbar-back" href="menu.jsp">Volver al panel <span aria-hidden="true">→</span></a>
            <div class="accessibility-tools">
                <div class="text-size-controls" role="group" aria-label="Tamaño del texto">
                    <button class="text-size-button text-size-small" type="button" data-font-size-choice="pequena" aria-label="Letra pequeña" aria-pressed="false">A</button>
                    <button class="text-size-button text-size-normal" type="button" data-font-size-choice="normal" aria-label="Letra mediana" aria-pressed="true">A</button>
                    <button class="text-size-button text-size-large" type="button" data-font-size-choice="grande" aria-label="Letra grande" aria-pressed="false">A</button>
                </div>
                <button class="theme-toggle" type="button" data-theme-toggle aria-pressed="false">Modo oscuro</button>
            </div>
        </div>
    </header>

    <main class="crud-page" id="contenido-principal" tabindex="-1">
        <section class="crud-welcome">
            <div>
                <p class="eyebrow">REFERENCIALES / VEHÍCULOS</p>
                <h1>Vehículos</h1>
                <p>Administra la información de los vehículos registrados en el taller.</p>
            </div>
            <span class="crud-count">MAESTRO DE VEHÍCULOS</span>
        </section>

        <div class="crud-layout">
        <section class="crud-card" aria-labelledby="titulo-datos">
            <div class="crud-card-head">
                <span class="crud-step">01</span>
                <div><h2 id="titulo-datos">Datos del vehículo</h2><p>Completa la ficha y guarda los cambios.</p></div>
            </div>
            <div class="crud-card-body">
                <form id="formulario" autocomplete="off">
                    <div class="crud-fields vehicles-fields">
                        <div class="crud-field"><label for="codigo">Código</label><input id="codigo" class="form-control" placeholder="Automático" disabled></div>
                        <div class="crud-field"><label for="veh_marca">Marca <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="veh_marca" class="form-control" maxlength="50" placeholder="Ej.: Toyota" required disabled></div>
                        <div class="crud-field"><label for="veh_color">Color <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="veh_color" class="form-control" maxlength="30" placeholder="Ej.: Blanco" required disabled></div>
                        <div class="crud-field"><label for="veh_modelo">Modelo <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="veh_modelo" class="form-control" maxlength="50" placeholder="Ej.: Corolla" required disabled></div>
                        <div class="crud-field"><label for="veh_tipo">Tipo <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="veh_tipo" class="form-control" maxlength="30" placeholder="Ej.: Sedán" required disabled></div>
                        <div class="crud-field"><label for="veh_placa">Placa <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="veh_placa" class="form-control" maxlength="20" placeholder="Ej.: ABC123" required disabled></div>
                    </div>
                    <div class="crud-actions">
                        <button type="button" id="btnAgregar" class="btn btn-primary">＋ Agregar vehículo</button>
                        <button type="button" id="btnModificar" class="btn btn-warning" disabled>Editar seleccionado</button>
                        <button type="button" id="btnBorrar" class="btn btn-danger" disabled>Eliminar</button>
                        <button type="button" id="btnGrabar" class="btn btn-success" hidden>Guardar cambios</button>
                        <button type="button" id="btnCancelar" class="btn btn-default" hidden>Cancelar</button>
                        <span id="estado" class="crud-status"></span>
                    </div>
                </form>
            </div>
        </section>

        <section class="crud-card" aria-labelledby="titulo-listado">
            <div class="crud-card-head">
                <span class="crud-step">02</span>
                <div><h2 id="titulo-listado">Vehículos registrados</h2><p>Busca y selecciona una fila para administrarla.</p></div>
            </div>
            <div class="crud-card-body">
                <div class="search-row">
                    <p>La placa debe ser única.</p>
                    <div class="search-controls">
                        <label class="sr-only" for="txtbuscador">Buscar vehículos</label>
                        <input id="txtbuscador" class="form-control" placeholder="Marca, modelo, color o placa">
                        <button type="button" id="btnBuscar" class="btn">Buscar</button>
                    </div>
                </div>
                <div class="table-responsive"><table class="table crud-table" id="grilla" aria-label="Vehículos registrados" aria-describedby="ayuda-tabla">
                    <thead><tr><th>Código</th><th>Marca</th><th>Color</th><th>Modelo</th><th>Tipo</th><th>Placa</th></tr></thead>
                    <tbody></tbody>
                </table></div>
                <p class="table-hint" id="ayuda-tabla">Usa ↑ y ↓ para recorrer los registros; pulsa Enter o Espacio para seleccionar.<span class="sr-only" id="estado-tabla" aria-live="polite"></span></p>
            </div>
        </section>
        </div>
    </main>
</div>
<script src="js/jquery-1.12.2.min.js"></script>
<script src="js/bootstrap.min.js"></script>
<script src="js/alertify.js"></script>
<script>window.REFERENCIAL = {entidad:"vehiculo", codigo:"veh_cod", campos:["veh_marca","veh_color","veh_modelo","veh_tipo","veh_placa"]};</script>
<script src="js/referenciales.js"></script>
</body>
</html>
