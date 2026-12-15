<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page session="true"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso | AutoGest</title>
    <script src="js/tema.js"></script>
    <link href="graficos/unidad.ico" rel="shortcut icon">
    <link href="estetica/autogest.css" rel="stylesheet" type="text/css">
</head>
<body>
    <main class="login-page">
        <div class="accessibility-tools">
            <div class="text-size-controls" role="group" aria-label="Tamaño del texto">
                <button class="text-size-button text-size-small" type="button" data-font-size-choice="pequena" aria-label="Letra pequeña" aria-pressed="false">A</button>
                <button class="text-size-button text-size-normal" type="button" data-font-size-choice="normal" aria-label="Letra mediana" aria-pressed="true">A</button>
                <button class="text-size-button text-size-large" type="button" data-font-size-choice="grande" aria-label="Letra grande" aria-pressed="false">A</button>
            </div>
            <button class="theme-toggle" type="button" data-theme-toggle aria-pressed="false">Modo oscuro</button>
        </div>
        <section class="login-card">
            <aside class="login-visual">
                <a class="brand" href="gui_acceso.jsp">
                    <span class="brand-mark">
                    <img src="graficos/logo.png" alt="Logo de AutoGest">
                    </span>
<span>AutoGest</span>
            </a>
                
            </aside>

            <div class="login-panel">
                <p class="eyebrow">Sistema de gestión vehicular</p>
                <h2>Bienvenido</h2>
                <p class="login-subtitle">Ingresa con tu cuenta para continuar al panel principal.</p>

                <% if (request.getParameter("error") != null) { %>
                    <div class="alert" role="alert">
                        <%= request.getParameter("error") %>
                    </div>
                <% } %>

                <form action="sql_acceso.jsp" method="post" autocomplete="off">
                    <div class="field">
                        <label for="usuario">Usuario</label>
                        <div class="input-wrap">
                            <span class="input-icon" aria-hidden="true">●</span>
                            <input id="usuario" name="usuario" type="text"
                                   placeholder="Escribe tu usuario" autocomplete="username" required autofocus>
                        </div>
                    </div>

                    <div class="field">
                        <label for="clave">Contraseña</label>
                        <div class="input-wrap">
                            <span class="input-icon" aria-hidden="true">◆</span>
                            <input id="clave" name="clave" type="password"
                                   placeholder="Escribe tu contraseña" autocomplete="current-password" required>
                        </div>
                    </div>

                    <button class="primary-button" type="submit">Ingresar al sistema</button>
                </form>

                <p class="security-note">Acceso protegido · La cuenta se bloquea luego de 3 intentos fallidos</p>
            </div>
        </section>
    </main>
</body>
</html>
