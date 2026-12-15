/* CRUD Bootstrap compartido por los referenciales y el catálogo de ítems. */
(function ($) {
    "use strict";
    var config = window.REFERENCIAL;
    var seleccionado = null;
    var operacion = "";

    function peticion(accion, datos) {
        datos = datos || {};
        datos.entidad = config.entidad;
        datos.accion = accion;
        return $.ajax({
            url: "crud_referencial.jsp",
            method: "POST",
            data: datos,
            dataType: "json"
        });
    }

    function mensajeError(xhr) {
        var texto = "No se pudo completar la operación.";
        if (xhr.responseJSON && xhr.responseJSON.mensaje) texto = xhr.responseJSON.mensaje;
        alertify.alert(texto);
    }

    function cargar(filtro) {
        peticion("listar", {filtro: filtro || ""})
            .done(function (respuesta) {
                var cuerpo = $("#grilla tbody").empty();
                $.each(respuesta.registros, function (indice, registro) {
                    var fila = $("<tr>").attr("data-codigo", registro[config.codigo])
                        .attr("tabindex", indice === 0 ? "0" : "-1");
                    $.each(config.campos, function (_, campo) {
                        fila.attr("data-" + campo, registro[campo]);
                    });
                    fila.append($("<td>").text(registro[config.codigo]));
                    $.each(config.columnas || config.campos, function (_, columna) {
                        fila.append($("<td>").text(registro[columna]));
                    });
                    cuerpo.append(fila);
                });
                seleccionado = null;
                $("#btnModificar, #btnBorrar").prop("disabled", true);
            }).fail(mensajeError);
    }

    function limpiar() {
        $("#codigo").val("");
        $.each(config.campos, function (_, campo) { $("#" + campo).val(""); });
        $("#grilla tbody tr").removeClass("selected");
        seleccionado = null;
    }

    function modoEdicion(activo) {
        $.each(config.campos, function (_, campo) { $("#" + campo).prop("disabled", !activo); });
        $("#btnAgregar, #btnBuscar, #txtbuscador").prop("disabled", activo);
        $("#btnModificar, #btnBorrar").prop("disabled", true);
        $("#btnGrabar, #btnCancelar").prop("hidden", !activo);
        $("#estado").text(activo ? "Completa los campos obligatorios." : "");
    }

    function cancelar() {
        modoEdicion(false);
        limpiar();
        cargar($("#txtbuscador").val());
    }

    function datosFormulario() {
        var datos = {};
        var valido = true;
        $.each(config.campos, function (_, campo) {
            var valor = $.trim($("#" + campo).val());
            if (!valor) valido = false;
            datos[campo] = valor;
        });
        if (!valido) {
            alertify.alert("Completa todos los campos obligatorios.");
            return null;
        }
        if (config.tipoDropdown && $("#" + config.tipoDropdown + " option").length < 2) {
            alertify.alert("No hay tipos de ítem registrados para elegir.");
            return null;
        }
        return datos;
    }

    $(function () {
        cargar("");
        if (config.tipoDropdown) {
            peticion("tipos").done(function (respuesta) {
                var selector = $("#" + config.tipoDropdown).empty();
                selector.append($("<option>").val("").text("Selecciona un tipo"));
                $.each(respuesta.tipos, function (_, tipo) {
                    selector.append($("<option>").val(tipo.tipo_cod)
                        .text(tipo.tipo_descripcion + " (cód. " + tipo.tipo_cod + ")"));
                });
            }).fail(mensajeError);
        }

        $("#btnAgregar").on("click", function () {
            limpiar();
            operacion = "insertar";
            modoEdicion(true);
            $("#" + config.campos[0]).focus();
        });

        $("#btnModificar").on("click", function () {
            if (!seleccionado) return;
            operacion = "editar";
            modoEdicion(true);
            $("#" + config.campos[0]).focus();
        });

        $("#btnBorrar").on("click", function () {
            if (!seleccionado) return;
            alertify.confirm("¿Deseas eliminar el registro seleccionado?", function (confirmado) {
                if (!confirmado) return;
                peticion("borrar", {codigo: seleccionado[config.codigo]})
                    .done(function (r) { alertify.alert(r.mensaje); cancelar(); })
                    .fail(mensajeError);
            });
        });

        $("#btnGrabar").on("click", function () {
            var datos = datosFormulario();
            if (!datos) return;
            if (operacion === "editar") datos.codigo = seleccionado[config.codigo];
            alertify.confirm(operacion === "insertar" ? "¿Guardar el nuevo registro?" : "¿Guardar los cambios?", function (confirmado) {
                if (!confirmado) return;
                peticion(operacion, datos)
                    .done(function (r) { alertify.alert(r.mensaje); cancelar(); })
                    .fail(mensajeError);
            });
        });

        $("#btnCancelar").on("click", cancelar);
        $("#btnBuscar").on("click", function () { cargar($("#txtbuscador").val()); });
        $("#txtbuscador").on("keydown", function (e) {
            if (e.key === "Enter") { e.preventDefault(); cargar($(this).val()); }
        });

        $("#grilla tbody").on("click", "tr", function () {
            seleccionarFila($(this), false);
        });

        function seleccionarFila(fila, moverAFoco) {
            seleccionado = {};
            seleccionado[config.codigo] = fila.attr("data-codigo");
            $.each(config.campos, function (_, campo) {
                seleccionado[campo] = fila.attr("data-" + campo);
            });
            $("#grilla tbody tr").removeClass("selected");
            fila.addClass("selected");
            $("#grilla tbody tr").attr("tabindex", "-1");
            fila.attr("tabindex", "0");
            $("#codigo").val(seleccionado[config.codigo]);
            $.each(config.campos, function (_, campo) { $("#" + campo).val(seleccionado[campo]); });
            $("#btnModificar, #btnBorrar").prop("disabled", false);
            $("#estado-tabla").text("Registro " + seleccionado[config.codigo] + " seleccionado.");
            if (moverAFoco) $("#btnModificar").trigger("focus");
        }

        $("#grilla tbody").on("keydown", "tr", function (e) {
            var filas = $("#grilla tbody tr");
            var indice = filas.index(this);
            var destino = -1;
            if (e.key === "Enter" || e.key === " ") {
                e.preventDefault();
                seleccionarFila($(this), true);
                return;
            }
            if (e.key === "ArrowDown") destino = Math.min(indice + 1, filas.length - 1);
            else if (e.key === "ArrowUp") destino = Math.max(indice - 1, 0);
            else if (e.key === "Home") destino = 0;
            else if (e.key === "End") destino = filas.length - 1;
            if (destino >= 0 && filas.length) {
                e.preventDefault();
                filas.attr("tabindex", "-1").eq(destino).attr("tabindex", "0").trigger("focus");
            }
        });
    });
})(jQuery);
