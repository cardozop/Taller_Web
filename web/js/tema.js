(function () {
    var clavePreferencia = 'autogest-tema';
    var claveTamanoTexto = 'autogest-tamano-texto';
    var temaGuardado = 'claro';
    var tamanoGuardado = 'normal';

    try {
        temaGuardado = window.localStorage.getItem(clavePreferencia) || 'claro';
    } catch (error) {
        temaGuardado = 'claro';
    }

    try {
        tamanoGuardado = window.localStorage.getItem(claveTamanoTexto) || 'normal';
    } catch (error) {
        tamanoGuardado = 'normal';
    }

    var tamanosValidos = {pequena: '0.9', normal: '1', grande: '1.2'};
    if (!tamanosValidos[tamanoGuardado]) tamanoGuardado = 'normal';
    document.documentElement.setAttribute('data-text-size', tamanoGuardado);

    function aplicarTema(tema) {
        var oscuro = tema === 'oscuro';
        document.documentElement.setAttribute('data-theme', oscuro ? 'dark' : 'light');
        var botones = document.querySelectorAll('[data-theme-toggle]');
        for (var i = 0; i < botones.length; i++) {
            botones[i].setAttribute('aria-pressed', oscuro ? 'true' : 'false');
            botones[i].setAttribute('aria-label', oscuro ? 'Activar modo claro' : 'Activar modo oscuro');
            botones[i].textContent = oscuro ? '\u2600 Modo claro' : '\u263e Modo oscuro';
        }
    }

    function aplicarTamanoTexto(tamano) {
        if (!tamanosValidos[tamano]) tamano = 'normal';
        document.documentElement.setAttribute('data-text-size', tamano);
        if (document.body) document.body.style.zoom = tamanosValidos[tamano];
        var botones = document.querySelectorAll('[data-font-size-choice]');
        for (var i = 0; i < botones.length; i++) {
            var seleccionado = botones[i].getAttribute('data-font-size-choice') === tamano;
            botones[i].setAttribute('aria-pressed', seleccionado ? 'true' : 'false');
        }
    }

    aplicarTema(temaGuardado === 'oscuro' ? 'oscuro' : 'claro');

    document.addEventListener('DOMContentLoaded', function () {
        aplicarTema(document.documentElement.getAttribute('data-theme') === 'dark' ? 'oscuro' : 'claro');
        aplicarTamanoTexto(tamanoGuardado);
        var botones = document.querySelectorAll('[data-theme-toggle]');
        for (var i = 0; i < botones.length; i++) {
            botones[i].addEventListener('click', function () {
                var nuevoTema = document.documentElement.getAttribute('data-theme') === 'dark' ? 'claro' : 'oscuro';
                aplicarTema(nuevoTema);
                try {
                    window.localStorage.setItem(clavePreferencia, nuevoTema);
                } catch (error) {
                    // La apariencia sigue funcionando aunque el navegador bloquee el almacenamiento local.
                }
            });
        }

        var botonesTamano = document.querySelectorAll('[data-font-size-choice]');
        for (var j = 0; j < botonesTamano.length; j++) {
            botonesTamano[j].addEventListener('click', function () {
                tamanoGuardado = tamanosValidos[this.getAttribute('data-font-size-choice')] ? this.getAttribute('data-font-size-choice') : 'normal';
                aplicarTamanoTexto(tamanoGuardado);
                try {
                    window.localStorage.setItem(claveTamanoTexto, tamanoGuardado);
                } catch (error) {
                    // El selector sigue funcionando aunque el navegador no permita guardar la preferencia.
                }
            });
        }
    });
})();
