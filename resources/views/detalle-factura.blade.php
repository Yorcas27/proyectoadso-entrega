
@extends('layouts.app')

@section('titulo', 'Detalle de factura')

@push('estilos')
    <link rel="stylesheet" href="{{ asset('css/detalle-factura.css') }}">
@endpush

@section('contenido')

<div class="detalle-factura">

    <div class="acciones-factura">
        <a href="{{ route('generar-factura') }}" class="btn-volver">
            Volver al listado
        </a>
    </div>

    <section class="documento-factura">

        <header class="encabezado-documento">
            <div>
                <h1>FACTURA DE VENTA</h1>
                <p>Proyecto ADSO</p>
            </div>

            <div class="numero-documento">
                <strong>{{ $factura->numero_factura }}</strong>
                <span>Fecha: {{ \Carbon\Carbon::parse($factura->fecha)->format('d/m/Y') }}</span>
                <span>Estado: {{ $factura->estado }}</span>
            </div>
        </header>

        <section class="datos-cliente">
            <h2>Información del cliente</h2>

            <p><strong>Nombre:</strong> {{ $factura->nombre_cliente }}</p>

            @if($factura->documento_cliente)
                <p><strong>Documento:</strong> {{ $factura->documento_cliente }}</p>
            @endif

            @if($factura->telefono_cliente)
                <p><strong>Teléfono:</strong> {{ $factura->telefono_cliente }}</p>
            @endif

            @if($factura->correo_cliente)
                <p><strong>Correo:</strong> {{ $factura->correo_cliente }}</p>
            @endif

            <p><strong>Método de pago:</strong> {{ $factura->metodo_pago }}</p>
        </section>

        <section class="productos-factura">
            <h2>Detalle de productos</h2>

            <div class="tabla-detalle-contenedor">
                <table class="tabla-detalle">
                    <thead>
                        <tr>
                            <th>Producto</th>
                            <th>Presentación</th>
                            <th>Cantidad</th>
                            <th>Valor unitario</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>

                    <tbody>
                        @forelse($detalles as $detalle)
                            <tr>
                                <td>{{ $detalle->nombre }}</td>
                                <td>{{ $detalle->presentacion }}</td>
                                <td>{{ $detalle->cantidad }}</td>
                                <td>${{ number_format($detalle->valor_unitario, 0, ',', '.') }}</td>
                                <td>${{ number_format($detalle->subtotal, 0, ',', '.') }}</td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="5">No hay productos asociados a esta factura.</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </section>

        <section class="totales-factura">
            <p>
                <span>Subtotal:</span>
                <strong>${{ number_format($factura->subtotal, 0, ',', '.') }}</strong>
            </p>

            <p>
                <span>IVA ({{ number_format($factura->porcentaje_iva, 0) }} %):</span>
                <strong>${{ number_format($factura->valor_iva, 0, ',', '.') }}</strong>
            </p>

            <p class="total-final">
                <span>TOTAL:</span>
                <strong>${{ number_format($factura->total, 0, ',', '.') }}</strong>
            </p>
        </section>

        <footer class="pie-factura">
            <p>Gracias por su compra.</p>
        </footer>

    </section>
</div>

@endsection
