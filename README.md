# Proyecto ADSO – Sistema de ventas y facturación

## Descripción

Aplicativo web desarrollado como proyecto formativo del programa de Análisis y Desarrollo de Software (ADSO). Su propósito es facilitar la consulta de productos, el registro de ventas directas y la generación y consulta de facturas.

El sistema permite organizar la información de los productos y registrar las operaciones de venta mediante una interfaz web conectada a una base de datos MySQL.

## Tecnologías utilizadas

- **Backend:** PHP y Laravel 12.
- **Frontend:** HTML, CSS, JavaScript y Blade.
- **Base de datos:** MySQL.
- **Servidor de desarrollo:** XAMPP o un entorno compatible con Laravel.
- **Gestión de dependencias:** Composer.

## Funcionalidades principales

### 1. Inicio

Página principal para acceder a las funcionalidades del aplicativo.

### 2. Catálogo de productos

- Consulta de productos disponibles.
- Visualización de imágenes, descripciones y precios.
- Búsqueda y filtros por categoría y presentación.
- Selección de productos y cantidades para una venta.

### 3. Facturación de venta directa

- Registro de información del cliente.
- Selección del método de pago.
- Cálculo de subtotales e IVA del 19 %.
- Registro de la factura y sus productos asociados.

### 4. Consulta de facturas

- Visualización del listado de facturas registradas.
- Consulta de los datos de cada factura.
- Visualización de productos, cantidades, valores e impuestos.

## Estructura y funcionamiento

El proyecto utiliza la arquitectura MVC de Laravel para organizar sus componentes:

- **Rutas:** definen las direcciones y operaciones disponibles.
- **Controladores:** procesan las solicitudes y gestionan la información.
- **Vistas:** presentan las interfaces mediante plantillas Blade.
- **Base de datos:** almacena la información de productos, clientes, facturas y detalles de facturación.

Las consultas a la base de datos se realizan mediante Laravel Query Builder.

## Base de datos

El proyecto utiliza MySQL y dispone de un archivo SQL para la creación y carga de la base de datos.

- **Archivo:** `database/proyecto_adso.sql`
- **Nombre de la base de datos:** `proyecto_adso`

## Requisitos

- PHP 8.2 o superior.
- Composer.
- MySQL.
- Laravel 12.
- Node.js y npm, si se requiere compilar los recursos del frontend.

## Documentación de instalación

Para conocer el procedimiento de instalación, configuración de la base de datos y ejecución del aplicativo, consultar el archivo [README_ENTREGA.md](README_ENTREGA.md).

## Seguridad

El archivo `.env` contiene información de configuración y credenciales del entorno local. No debe compartirse ni publicarse en el repositorio.

---

**Proyecto formativo – Análisis y Desarrollo de Software (ADSO).**