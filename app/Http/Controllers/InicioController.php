<?php

namespace App\Http\Controllers;

class InicioController extends Controller
{
    public function index()
    {
        return view('inicio', [
            'nombreProyecto' => 'Proyecto ADSO',

            'descripcion' => 'Sistema de gestión comercial para la administración de catálogos, ventas directas y facturación.',

            'modulos' => [
                'Catálogos',
                'Facturar venta directa',
                'Generar factura'
            ]
        ]);
    }
}
