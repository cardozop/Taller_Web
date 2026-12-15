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
    <title>Tipos de ítem | AutoGest</title>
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
                <h1>Tipos de ítem</h1>
                <p>Organiza las categorías que aparecen al registrar cada ítem de inspección.</p>
            </div>
            <span class="crud-count">CATEGORÍAS DEL CATÁLOGO</span>
        </section>

        <div class="crud-layout">
            <section class="crud-card" aria-labelledby="titulo-datos">
                <div class="crud-card-head">
                    <span class="crud-step">01</span>
                    <div><h2 id="titulo-datos">Datos del tipo</h2><p>Usa un nombre claro y distinto para cada categoría.</p></div>
                </div>
                <div class="crud-card-body">
                    <form id="formulario" autocomplete="off">
                        <div class="crud-fields">
                            <div class="crud-field"><label for="codigo">Código</label><input id="codigo" class="form-control" placeholder="Automático" disabled></div>
                            <div class="crud-field"><label for="tipo_descripcion">Nombre del tipo <span aria-hidden="true">*</span><span class="sr-only"> (obligatorio)</span></label><input id="tipo_descripcion" class="form-control" maxlength="50" placeholder="Ej.: Interior" required disabled><span class="field-hint">No repitas categorías; primero reasigna los ítems antes de eliminar un tipo usado.</span></div>
                        </div>
                        <div class="crud-actions">
                            <button type="button" id="btnAgregar" class="btn btn-primary">＋ Agregar tipo</button>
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
                    <div><h2 id="titulo-listado">Categorías registradas</h2><p>Selecciona una fila para editarla o eliminarla.</p></div>
                </div>
                <div class="crud-card-body">
                    <div class="search-row">
                        <p>Los cambios se reflejan en el selector de la pantalla Ítems.</p>
                        <div class="search-controls">
                            <label class="sr-only" for="txtbuscador">Buscar tipos de ítem</label>
                            <input id="txtbuscador" class="form-control" placeholder="Buscar por nombre">
                            <button type="button" id="btnBuscar" class="btn">Buscar</button>
                        </div>
                    </div>
                    <div class="table-responsive"><table class="table crud-table" id="grilla" aria-label="Tipos de ítem registrados" aria-describedby="ayuda-tabla">
                        <thead><tr><th>Código</th><th>Nombre del tipo</th></tr></thead>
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
<script>window.REFERENCIAL = {entidad:"tipo", codigo:"tipo_cod", campos:["tipo_descripcion"]};</script>
<script src="js/referenciales.js"></script>
</body>
</html>
