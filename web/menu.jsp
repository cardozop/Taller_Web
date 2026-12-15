<%@ page session="true" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date, java.util.Locale, java.util.TimeZone" %>
<%@ include file="controles/chequearsesion.jsp" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<%
    String usuariodelacceso = (String) sesionOk.getAttribute("usuario");
    String nivel = (String) sesionOk.getAttribute("nivel");
    String inicial = (usuariodelacceso != null && usuariodelacceso.length() > 0)
            ? usuariodelacceso.substring(0, 1).toUpperCase() : "U";

    // Fecha actual con formato en español y zona horaria de Paraguay.
    SimpleDateFormat formatoFecha = new SimpleDateFormat(
            "EEEE, dd 'de' MMMM 'de' yyyy", new Locale("es", "PY"));
    formatoFecha.setTimeZone(TimeZone.getTimeZone("America/Asuncion"));
    String fechaActual = formatoFecha.format(new Date());
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel principal | AutoGest</title>
    <script src="js/tema.js"></script>
    <link href="graficos/unidad.ico" rel="shortcut icon">
    <link href="estetica/autogest.css" rel="stylesheet" type="text/css">
</head>
<body>
    <a class="skip-link" href="#contenido">Saltar al contenido principal</a>
    <div class="app-shell">
        <header class="topbar">
            <a class="brand" href="menu.jsp">
                <span class="brand-mark">
                <img src="graficos/logo.png" alt="Logo de AutoGest">
                </span>
            </a>

            <nav class="nav-links" aria-label="Navegación principal">
                <div class="nav-item">
                    <button class="nav-button" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="menu-referenciales">REFERENCIALES<span aria-hidden="true">⌄</span></button>
                    <div class="dropdown-menu" id="menu-referenciales">
                        <% if ("ADMIN".equals(nivel) || "RECEPCION".equals(nivel)) { %>
                            <a href="gui_vehiculosBoot.jsp">Vehículos</a>
                        <% } %>
                        <% if ("ADMIN".equals(nivel)) { %>
                            <a href="gui_funcionariosBoot.jsp">Funcionarios</a>
                        <% } %>
                        <% if ("ADMIN".equals(nivel) || "INSPECTOR".equals(nivel)) { %>
                            <a href="gui_itemsBoot.jsp">Ítems</a>
                            <a href="gui_tipos_item.jsp">Tipos de ítems</a>
                        <% } %>
                    </div>
                </div>

                <div class="nav-item">
                    <button class="nav-button" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="menu-movimientos">MOVIMIENTOS <span aria-hidden="true">⌄</span></button>
                    <div class="dropdown-menu" id="menu-movimientos">
                        <% if ("ADMIN".equals(nivel) || "RECEPCION".equals(nivel)) { %>
                            <a href="factura_venta.jsp">Recepción de vehículos</a>
                        <% } %>
                        <% if ("ADMIN".equals(nivel) || "INSPECTOR".equals(nivel)) { %>
                            <a href="factura_venta.jsp">Inspecciones</a>
                        <% } %>
                    </div>
                </div>

                <div class="nav-item">
                    <button class="nav-button" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="menu-reportes">REPORTES <span aria-hidden="true">⌄</span></button>
                    <div class="dropdown-menu" id="menu-reportes">
                        <% if ("ADMIN".equals(nivel) || "RECEPCION".equals(nivel)) { %>
                            <a href="reporte_referencial.jsp?tabla=vehiculos">Listado de vehículos</a>
                        <% } %>
                        <% if ("ADMIN".equals(nivel)) { %>
                            <a href="reporte_referencial.jsp?tabla=funcionarios">Listado de funcionarios</a>
                        <% } %>
                        <% if ("ADMIN".equals(nivel) || "INSPECTOR".equals(nivel)) { %>
                            <a href="reporte_referencial.jsp?tabla=tipos">Listado de tipos de ítem</a>
                            <a href="reporte_referencial.jsp?tabla=items">Listado de ítems</a>
                        <% } %>
                    </div>
                </div>

                <div class="nav-item">
                    <button class="nav-button" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="menu-ayuda">AYUDA <span aria-hidden="true">⌄</span></button>
                    <div class="dropdown-menu" id="menu-ayuda">
                        <a href="interactiva.chm">Acerca del sistema</a>
                        <a href="manual.pdf">Manual de usuario</a>
                    </div>
                </div>
            </nav>

            <div class="nav-item user-area">
                <button class="nav-button user-chip" type="button" aria-haspopup="true" aria-expanded="false" aria-controls="menu-usuario">
                    <span class="avatar"><%= inicial %></span>
                    <span class="user-text">
                        <span class="user-name"><%= usuariodelacceso %></span>
                        <span class="user-role"><%= nivel %></span>
                    </span>
                    <span aria-hidden="true">⌄</span>
                </button>
                <div class="dropdown-menu" id="menu-usuario">
                    <a href="#">Perfil: <%= nivel %></a>
                    <a class="logout-link" href="cerrarsesion.jsp">Cerrar sesión</a>
                </div>
            </div>
            <div class="accessibility-tools">
                <div class="text-size-controls" role="group" aria-label="Tamaño del texto">
                    <button class="text-size-button text-size-small" type="button" data-font-size-choice="pequena" aria-label="Letra pequeña" aria-pressed="false">A</button>
                    <button class="text-size-button text-size-normal" type="button" data-font-size-choice="normal" aria-label="Letra mediana" aria-pressed="true">A</button>
                    <button class="text-size-button text-size-large" type="button" data-font-size-choice="grande" aria-label="Letra grande" aria-pressed="false">A</button>
                </div>
                <button class="theme-toggle" type="button" data-theme-toggle aria-pressed="false">Modo oscuro</button>
            </div>
        </header>
        <main class="dashboard" id="contenido">
            <section class="dashboard-hero" aria-labelledby="titulo-panel">
                <div class="dashboard-hero-content">
                    <span class="dashboard-eyebrow">FICHA DE RECEPCIÓN DE AUTOS</span>
                    <h1 id="titulo-panel">Bienvenido a AutoGest</h1>
                    <p>Gestiona la información del taller y consulta rápidamente los datos que necesitas.</p>
                    <span class="dashboard-hero-tag"><span aria-hidden="true">●</span> Sesión iniciada como <%= nivel %></span>
                    <span class="dashboard-hero-tag"><span aria-hidden="true">📅</span> Fecha: <%= fechaActual %></span>
                </div>
                <div class="dashboard-image-hint" aria-hidden="true"></div>
            </section>

            
    <script>
        (function () {
            var items = document.querySelectorAll('.topbar .nav-item');

            function closeMenus(except) {
                for (var i = 0; i < items.length; i++) {
                    if (items[i] !== except) {
                        items[i].classList.remove('is-open');
                        var button = items[i].querySelector(':scope > .nav-button');
                        if (button) button.setAttribute('aria-expanded', 'false');
                    }
                }
            }

            for (var i = 0; i < items.length; i++) {
                (function (item) {
                    var button = item.querySelector(':scope > .nav-button');
                    if (!button) return;
                    button.addEventListener('click', function () {
                        var shouldOpen = !item.classList.contains('is-open');
                        closeMenus(item);
                        item.classList.toggle('is-open', shouldOpen);
                        button.setAttribute('aria-expanded', shouldOpen ? 'true' : 'false');
                    });
                })(items[i]);
            }

            document.addEventListener('click', function (event) {
                if (!event.target.closest('.topbar .nav-item')) closeMenus(null);
            });

            document.addEventListener('keydown', function (event) {
                var item = event.target.closest('.topbar .nav-item');
                if (!item) return;
                var button = item.querySelector(':scope > .nav-button');
                var links = item.querySelectorAll('.dropdown-menu a');

                if (event.key === 'Escape') {
                    event.preventDefault();
                    closeMenus(null);
                    if (button) button.focus();
                    return;
                }

                if ((event.key === 'ArrowDown' || event.key === 'ArrowUp') && event.target === button && links.length) {
                    event.preventDefault();
                    closeMenus(item);
                    item.classList.add('is-open');
                    button.setAttribute('aria-expanded', 'true');
                    links[event.key === 'ArrowDown' ? 0 : links.length - 1].focus();
                    return;
                }

                if ((event.key === 'ArrowDown' || event.key === 'ArrowUp' || event.key === 'Home' || event.key === 'End')
                        && event.target.closest('.dropdown-menu a') && links.length) {
                    event.preventDefault();
                    var actual = Array.prototype.indexOf.call(links, event.target.closest('.dropdown-menu a'));
                    var siguiente = event.key === 'Home' ? 0 : (event.key === 'End' ? links.length - 1
                            : (actual + (event.key === 'ArrowDown' ? 1 : links.length - 1)) % links.length);
                    links[siguiente].focus();
                }
            });
        })();
    </script>
</body>
</html>
