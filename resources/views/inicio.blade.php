
@extends('layouts.app')

@section('titulo', 'Inicio')

@section('contenido')

    <section>
        <h2>Gestión comercial</h2>
        <p>{{ $descripcion }}</p>
    </section>

    <section>
        <h2>Módulos del sistema</h2>

        <div class="contenedor-tarjetas">

            <a href="{{ url('/inicio') }}" class="tarjeta">
                <h3>Inicio</h3>
                <p>Ir a la página principal</p>
            </a>

            <a href="{{ url('/catalogos') }}" class="tarjeta">
                <h3>Catálogos</h3>
                <p>Consultar los catálogos del sistema</p>
            </a>

            <a href="{{ url('/facturar-venta-directa') }}" class="tarjeta">
                <h3>Facturar venta directa</h3>
                <p>Registrar una venta directa</p>
            </a>

            <a href="{{ url('/generar-factura') }}" class="tarjeta">
                <h3>Generar factura</h3>
                <p>Gestionar la generación de facturas</p>
            </a>

        </div>
    </section>

@endsection
