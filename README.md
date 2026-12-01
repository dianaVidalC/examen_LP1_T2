# Bembos Perú - Gestión de Sucursales (Examen T2)

Aplicación web desarrollada para el examen práctico T2 del curso **Lenguaje de Programación I** (Cibertec). Permite registrar y listar sucursales de Bembos utilizando el patrón **MVC** y **DAOFactory** con persistencia en MySQL.

## Tecnologías utilizadas

- **Backend:** Java 21, Jakarta Servlets, JSP, JDBC
- **Base de datos:** MySQL
- **Servidor:** Apache Tomcat 11
- **Frontend:** Bootstrap 5.3, Font Awesome 6, jQuery & jQuery Validation

## Funcionalidades principales

- **Registro de sucursales:** Formulario con validaciones del lado del cliente (campos obligatorios y DNI de 8 dígitos) y fecha de registro tomada automáticamente del servidor (`dd-MM-yyyy`).
- **Listado dinámico:** Carga automática de todas las sucursales registradas en una tabla responsiva con formato de fecha y estado visual (`Abierto` / `Cerrado`).
- **Prevención de duplicados:** Implementación del patrón **PRG (Post-Redirect-Get)** con alertas de confirmación en sesión.

## Configuración y ejecución

1. **Base de datos:** Ejecuta el script SQL incluido en el proyecto para crear la base de datos y la tabla `branches`.
2. **Conexión JDBC:** Verifica las credenciales de tu servidor MySQL (usuario y contraseña) en la clase de conexión (`MySQLConexion.java`).
3. **Despliegue:**
   - Importa el proyecto en **Eclipse** como *Dynamic Web Project*.
   - Ejecuta `sucursal.jsp` con **Run on Server** en Apache Tomcat 11.

## Autora

- **Erika Diana Vidal Capillo**