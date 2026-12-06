
<?php

use App\Http\Controllers\InicioController;
use App\Http\Controllers\CatalogoController;
use App\Http\Controllers\FacturaController;
use App\Http\Controllers\GenerarFacturaController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return redirect('/inicio');
});

Route::get('/inicio', [InicioController::class, 'index'])
    ->name('inicio');

Route::get('/catalogos', [CatalogoController::class, 'index'])
    ->name('catalogos');

Route::view('/facturar-venta-directa', 'facturar-venta-directa')
    ->name('facturar-venta-directa');

Route::post('/facturas', [FacturaController::class, 'store'])
    ->name('facturas.store');

// Módulo de generación y consulta de facturas
Route::get('/generar-factura', [GenerarFacturaController::class, 'index'])
    ->name('generar-factura');

Route::get('/generar-factura/{id}', [GenerarFacturaController::class, 'show'])
    ->name('generar-factura.detalle');
