
# PROYECTO ADSO

## 1. Descripción

Sistema desarrollado con Laravel para la gestión de ventas y facturación.

El proyecto cuenta con tres módulos:

- Catálogos.
- Facturar venta directa.
- Generar factura.

## 2. Requisitos

- PHP 8.2 o superior.
- Composer.
- MySQL.
- Laravel 12.
- Servidor local (XAMPP u otro compatible).
- Node.js y npm (si se requiere compilar recursos).

## 3. Instalación

1. Copiar la carpeta del proyecto al equipo.
2. Abrir una terminal en la carpeta principal.
3. Instalar dependencias:

   composer install

4. Crear el archivo de configuración:

   Copiar `.env.example` y renombrarlo como `.env`.

5. Configurar en `.env` los datos de conexión a MySQL:

   - DB_DATABASE=proyecto_adso
   - DB_USERNAME=usuario local
   - DB_PASSWORD=contraseña local

6. Generar la clave de Laravel:

   php artisan key:generate

7. Crear la base de datos `proyecto_adso` en MySQL.
8. Importar el archivo `database/proyecto_adso.sql`.

## 4. Ejecución

Desde la carpeta principal ejecutar:

   php artisan serve

Abrir en el navegador:

   http://127.0.0.1:8000

## 5. Módulos disponibles

- Catálogos: consulta y selección de productos.
- Facturar venta directa: registro de ventas y cálculo del IVA del 19 %.
- Generar factura: consulta de facturas registradas y sus detalles.

## 6. Base de datos

El proyecto incluye una copia de la base de datos en:

   database/proyecto_adso.sql

## 7. Seguridad

El archivo `.env` contiene las credenciales locales y no debe compartirse.

Para configurar el proyecto se debe utilizar `.env.example` y registrar las credenciales propias del equipo.
