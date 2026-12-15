<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="controles/chequearsesion.jsp"%>
<%
    String nivel = (String) sesionOk.getAttribute("nivel");
    if (!"ADMIN".equals(nivel) && !"INSPECTOR".equals(nivel)) {
        response.sendRedirect("menu.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Ítems de inspección | AutoGest</title>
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
                <p class="eyebrow">REFERENCIALES / INSPECCIÓN</p>
                <h1>Ítems de inspección</h1>
                <p>Administra los elementos que se revisan al recibir un vehículo.</p>
            </div>
            <span class="crud-count">RELACIONADO CON TIPO DE ÍTEM</span>
        </section>

        <div class="crud-layout">
            <section class="crud-card" aria-labelledby="titulo-datos">
                <div class="crud-card-head">
                    <span class="crud-step">01</span>
                    <div><h2 id="titulo-datos">Datos del ítem</h2><p>Elige el tipo relacionado antes de guardar.</p></div>
                </div>
                <div class="crud-card-body">
                    <form id="formulario" autocomplete="off">
                        <div class="crud-fields items-fields">
                            <div class="crud-field"><label for="codigo">Código</label><input id="codigo" class="form-control" placeholder="Automático" disabled></div>
                            <div class="crud-field"><label for="item_nombre">Nombre del ítem <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="item_nombre" class="form-control" maxlength="100" placeholder="Ej.: Espejos" required disabled></div>
                            <div class="crud-field"><label for="tipo_cod">Tipo de ítem (FK) <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><select id="tipo_cod" class="form-control" required disabled><option value="">Cargando tipos…</option></select><span class="field-hint">La lista se obtiene de TIPO_ITEM.</span></div>
                        </div>
                        <div class="crud-actions">
                            <button type="button" id="btnAgregar" class="btn btn-primary">＋ Agregar ítem</button>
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
                    <div><h2 id="titulo-listado">Ítems registrados</h2><p>Selecciona una fila para editarla o eliminarla.</p></div>
                </div>
                <div class="crud-card-body">
                    <div class="search-row">
                        <p>Cada ítem debe estar asociado a un tipo.</p>
                        <div class="search-controls">
                            <label class="sr-only" for="txtbuscador">Buscar ítems</label>
                            <input id="txtbuscador" class="form-control" placeholder="Nombre o tipo">
                            <button type="button" id="btnBuscar" class="btn">Buscar</button>
                        </div>
                    </div>
                    <div class="table-responsive"><table class="table crud-table" id="grilla" aria-label="Ítems registrados" aria-describedby="ayuda-tabla">
                        <thead><tr><th>Código</th><th>Nombre del ítem</th><th>Tipo relacionado</th></tr></thead>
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
<script>window.REFERENCIAL = {entidad:"item", codigo:"item_cod", campos:["item_nombre","tipo_cod"], columnas:["item_nombre","tipo_descripcion"], tipoDropdown:"tipo_cod"};</script>
<script src="js/referenciales.js"></script>
</body>
</html>
