
@extends('layouts.app')

@section('titulo', 'Generar factura')

@push('estilos')
    <link rel="stylesheet" href="{{ asset('css/generar-factura.css') }}">
@endpush

@section('contenido')

<div class="modulo-facturas">

    <section class="encabezado-facturas">
        <h1>GENERAR FACTURA</h1>
        <p>Consulta las facturas correspondientes a las ventas registradas.</p>
    </section>

    <section class="panel-facturas">

        <div class="titulo-panel">
            <h2>Facturas registradas</h2>
            <span>Total de registros: {{ $facturas->total() }}</span>
        </div>

        @if($facturas->count() > 0)

            <div class="tabla-contenedor">
                <table class="tabla-facturas">
                    <thead>
                        <tr>
                            <th>Número</th>
                            <th>Fecha</th>
                            <th>Cliente</th>
                            <th>Método de pago</th>
                            <th>Estado</th>
                            <th>Total</th>
                            <th>Acción</th>
                        </tr>
                    </thead>

                    <tbody>
                        @foreach($facturas as $factura)
                            <tr>
                                <td>{{ $factura->numero_factura }}</td>

                                <td>
                                    {{ \Carbon\Carbon::parse($factura->fecha)->format('d/m/Y') }}
                                </td>

                                <td>{{ $factura->nombre_cliente }}</td>

                                <td>{{ $factura->metodo_pago }}</td>

                                <td>
                                    <span class="estado-factura">
                                        {{ $factura->estado }}
                                    </span>
                                </td>

                                <td>
                                    ${{ number_format($factura->total, 0, ',', '.') }}
                                </td>

                                <td>
                                    <a
                                        href="{{ route('generar-factura.detalle', $factura->id) }}"
                                        class="btn-ver-factura"
                                    >
                                        Ver factura
                                    </a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            <div class="paginacion-facturas">
                {{ $facturas->links() }}
            </div>

        @else

            <div class="sin-facturas">
                <h3>No hay facturas registradas</h3>
                <p>Cuando registres una venta, su factura aparecerá aquí.</p>

                <a href="{{ route('catalogos') }}">
                    Ir al catálogo
                </a>
            </div>

        @endif

    </section>

</div>

@endsection
