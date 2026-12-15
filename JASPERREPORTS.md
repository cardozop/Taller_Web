JASPERREPORTS - REPORTES PDF DE AUTOGEST

Esta versión agrega reportes PDF dinámicos para las tablas referenciales de vehículos, funcionarios, tipos de ítem e ítems. Cada PDF se genera con JasperReports 6.20.6 a partir de los datos actuales de FRT2026.

REQUISITOS
- Java 8, como el dominio actual de GlassFish 4.1.
- Maven, para copiar la biblioteca JasperReports y sus dependencias al proyecto.
- Conexión a Internet durante la primera descarga de dependencias.

PREPARAR LAS BIBLIOTECAS
1. Instala Maven si todavía no está instalado: sudo apt install maven
2. Abre una Terminal en la carpeta raíz Taller_W, donde están build.xml y este archivo.
3. Ejecuta: ./instalar_jasper.sh
4. Espera a que Maven descargue JasperReports y sus dependencias dentro de web/WEB-INF/lib.
5. En NetBeans, usa Clean and Build y luego Run para desplegar la aplicación actualizada.

USAR LOS REPORTES
1. Inicia sesión con una cuenta autorizada.
2. Abre Reportes y elige el listado disponible para tu rol.
3. Pulsa Descargar PDF. El navegador descargará el reporte generado por JasperReports.

Los diseños están en web/reportes/*.jrxml y se compilan al generar cada PDF. La autorización por rol coincide con la del listado web. La biblioteca JasperReports 6.20.x se usa para conservar compatibilidad con el entorno Java 8 del proyecto.
