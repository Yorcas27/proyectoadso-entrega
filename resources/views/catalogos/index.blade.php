
@extends('layouts.app')

@section('titulo', 'Catálogo de productos')

@push('estilos')
    <link rel="stylesheet" href="{{ asset('css/catalogos.css') }}">
@endpush

@section('contenido')

<div class="catalogos-modulo">

    <section class="encabezado">
        <h1>CATÁLOGO DE PRODUCTOS</h1>
        <p>Consulta nuestro catálogo completo de productos.</p>
    </section>

    <section class="panel">

        <div class="panel-header">
            <div>
                <h2>Catálogo de productos</h2>
                <p>Consulta los productos, sus presentaciones y precios.</p>
            </div>

            <div class="barra-acciones">
                <input
                    type="text"
                    id="buscarProducto"
                    class="buscar"
                    placeholder="Buscar producto..."
                    autocomplete="off"
                >

                <button type="button" class="btn-buscar" onclick="buscarProductos()">
                    Buscar
                </button>

                <button type="button" class="btn-refrescar" onclick="refrescarProductos()">
                    Refrescar
                </button>
            </div>
        </div>

        {{-- FILTROS --}}
        <div class="filtros-catalogo">

            <div class="filtro-grupo">
                <label for="filtroCategoria">Categoría</label>

                <select id="filtroCategoria" class="selector-filtro">
                    <option value="">Todas las categorías</option>

                    @foreach($categorias as $categoria)
                        <option value="{{ $categoria->nombre }}">
                            {{ $categoria->nombre }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="filtro-grupo">
                <label for="filtroPresentacion">Presentación</label>

                <select id="filtroPresentacion" class="selector-filtro">
                    <option value="">Todas las presentaciones</option>
                    <option value="Pequeña">Pequeña</option>
                    <option value="Mediana">Mediana</option>
                    <option value="Grande">Grande</option>
                </select>
            </div>

        </div>

        {{-- RESUMEN DE VENTA --}}
        <div id="resumenVenta" class="resumen-venta">

            <strong>Productos agregados:</strong>
            <span id="cantidadCarrito">0</span>

            <button
                type="button"
                class="btn-seleccionar"
                onclick="continuarFacturacion()">
                Continuar a facturar
            </button>

            <button
                type="button"
                class="btn-vaciar"
                onclick="vaciarCarrito()">
                Vaciar selección
            </button>

            <div id="detalleCarrito" class="detalle-carrito">
                Todavía no has agregado productos.
            </div>

        </div>

        <form id="formVenta" method="POST">
            <div id="productosCarrito"></div>
        </form>

        {{-- CATÁLOGO DINÁMICO --}}
        <div class="catalogo-grid" id="catalogoProductos">

            @foreach($productos->groupBy('nombre') as $nombre => $presentaciones)

                @php
                    $producto = $presentaciones->first();

                    $disponibles = [
                        'Torta Combinada',
                        'Cupcakes De Zanahoria',
                        'Torta De Naranja',
                        'Torta De Banano'
                    ];

                    $estaDisponible = in_array($nombre, $disponibles, true);
                @endphp

                <article
                    class="producto-card"
                    data-categoria="{{ $producto->categoria }}"
                    data-presentaciones="{{ $presentaciones->pluck('presentacion')->implode('|') }}"
                    data-disponible="{{ $estaDisponible ? '1' : '0' }}"
                >

                    <div class="producto-imagen">
                        @if($producto->imagen)
                            <img
                                src="{{ asset($producto->imagen) }}"
                                alt="{{ $nombre }}"
                                loading="lazy"
                            >
                        @else
                            <div class="sin-imagen">
                                Imagen no disponible
                            </div>
                        @endif
                    </div>

                    <div class="producto-info">

                        <span class="producto-codigo">
                            {{ $producto->categoria }}
                        </span>

                        <h3>{{ $nombre }}</h3>

                        <p class="producto-descripcion">
                            {{ $producto->descripcion }}
                        </p>

                        @if($estaDisponible)

                            <span class="estado-producto disponible">
                                Disponible
                            </span>

                            <label class="etiqueta-presentacion">
                                Presentación
                            </label>

                            <select
                                class="selector-presentacion"
                                onchange="actualizarPresentacion(this)"
                            >
                                @foreach($presentaciones as $presentacion)
                                    <option
                                        value="{{ $presentacion->id }}"
                                        data-precio="{{ $presentacion->precio }}"
                                        data-nombre="{{ $presentacion->presentacion }}"
                                    >
                                        {{ $presentacion->presentacion }}
                                    </option>
                                @endforeach
                            </select>

                            <strong class="precio-producto">
                                ${{ number_format($presentaciones->first()->precio, 0, ',', '.') }}
                            </strong>

                            <label class="etiqueta-cantidad">
                                Cantidad
                            </label>

                            <input
                                type="number"
                                class="cantidad-producto"
                                value="1"
                                min="1"
                                step="1"
                            >

                            <button
                                type="button"
                                class="btn-seleccionar"
                                onclick="agregarProducto(this)">
                                Agregar a venta
                            </button>

                        @else

                            <span class="estado-producto no-disponible">
                                No disponible
                            </span>

                            <p class="producto-descripcion">
                                Este producto no está disponible actualmente para venta directa.
                            </p>

                        @endif

                    </div>

                </article>

            @endforeach

        </div>

        <div id="sinResultados" class="sin-resultados" hidden>
            No se encontraron productos para los filtros seleccionados.
        </div>

    </section>

</div>

@endsection

@push('scripts')
    <script src="{{ asset('js/catalogos.js') }}" defer></script>
@endpush
