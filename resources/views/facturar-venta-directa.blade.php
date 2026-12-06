
@extends('layouts.app')

@section('titulo', 'Facturar venta directa')

@push('estilos')
    <link rel="stylesheet" href="{{ asset('css/facturar-venta-directa.css') }}">
@endpush

@section('contenido')

<div class="facturacion-modulo">

    <section class="encabezado">
        <h1>FACTURAR VENTA DIRECTA</h1>
        <p>Registra los datos del cliente y revisa los productos seleccionados.</p>
    </section>

    <section class="panel-facturacion">

        <div class="seccion-factura">
            <h2>Datos del cliente</h2>

            <div class="formulario-cliente">

                <div class="campo">
                    <label for="nombreCliente">Nombre del cliente</label>
                    <input
                        type="text"
                        id="nombreCliente"
                        name="nombre_cliente"
                        placeholder="Nombre completo"
                        required
                    >
                </div>

                <div class="campo">
                    <label for="documentoCliente">Documento</label>
                    <input
                        type="text"
                        id="documentoCliente"
                        name="documento_cliente"
                        placeholder="Número de documento"
                    >
                </div>

                <div class="campo">
                    <label for="telefonoCliente">Teléfono</label>
                    <input
                        type="text"
                        id="telefonoCliente"
                        name="telefono_cliente"
                        placeholder="Número de contacto"
                    >
                </div>

                <div class="campo">
                    <label for="correoCliente">Correo electrónico</label>
                    <input
                        type="email"
                        id="correoCliente"
                        name="correo_cliente"
                        placeholder="Correo electrónico"
                    >
                </div>

            </div>
        </div>

        <div class="seccion-factura">
            <h2>Productos de la venta</h2>

            <div class="tabla-contenedor">
                <table class="tabla-factura">
                    <thead>
                        <tr>
                            <th>Producto</th>
                            <th>Presentación</th>
                            <th>Precio</th>
                            <th>Cantidad</th>
                            <th>Subtotal</th>
                        </tr>
                    </thead>

                    <tbody id="detalleProductosFactura">
                        <tr>
                            <td colspan="5">
                                No hay productos seleccionados.
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="seccion-factura">
            <h2>Información de pago</h2>

            <div class="campo campo-pago">
                <label for="metodoPago">Método de pago</label>

                <select id="metodoPago" name="metodo_pago" required>
                    <option value="">Selecciona un método de pago</option>
                    <option value="Efectivo">Efectivo</option>
                    <option value="Transferencia">Transferencia</option>
                    <option value="Tarjeta">Tarjeta</option>
                </select>
            </div>
        </div>

        <div class="resumen-factura">

            <div class="fila-total">
                <span>Subtotal:</span>
                <strong id="subtotalFactura">$0</strong>
            </div>

            <div class="fila-total">
                <span>IVA (19 %):</span>
                <strong id="ivaFactura">$0</strong>
            </div>

            <div class="fila-total total-final">
                <span>Total:</span>
                <strong id="totalFactura">$0</strong>
            </div>

        </div>

        <div class="acciones-factura">

            <a href="{{ route('catalogos') }}" class="btn-volver">
                Volver al catálogo
            </a>

            <button type="button" id="btnRegistrarFactura" class="btn-registrar-factura" disabled>
                Registrar factura
            </button>

        </div>

        <p id="mensajeFactura" class="mensaje-factura" aria-live="polite"></p>

    </section>

</div>

@endsection

@push('scripts')
    <script src="{{ asset('js/facturar-venta-directa.js') }}" defer></script>
@endpush
