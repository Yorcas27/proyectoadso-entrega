
document.addEventListener('DOMContentLoaded', () => {

    const detalle = document.getElementById('detalleProductosFactura');
    const subtotalElemento = document.getElementById('subtotalFactura');
    const ivaElemento = document.getElementById('ivaFactura');
    const totalElemento = document.getElementById('totalFactura');

    const nombreCliente = document.getElementById('nombreCliente');
    const documentoCliente = document.getElementById('documentoCliente');
    const telefonoCliente = document.getElementById('telefonoCliente');
    const correoCliente = document.getElementById('correoCliente');
    const metodoPago = document.getElementById('metodoPago');

    const botonRegistrar = document.getElementById('btnRegistrarFactura');
    const mensaje = document.getElementById('mensajeFactura');

    const tokenCSRF = document.querySelector(
        'meta[name="csrf-token"]'
    )?.content;

    const IVA = 0.19;
    let productosCarrito = [];
    let facturaRegistrada = false;

    function formatearPrecio(valor) {
        return new Intl.NumberFormat('es-CO', {
            style: 'currency',
            currency: 'COP',
            maximumFractionDigits: 0
        }).format(valor);
    }

    function mostrarMensaje(texto) {
        mensaje.textContent = texto;
    }

    function cargarCarrito() {
        try {
            const datos = sessionStorage.getItem('carritoVentaDirecta');
            return datos ? JSON.parse(datos) : [];
        } catch (error) {
            return [];
        }
    }

    function crearCelda(fila, contenido) {
        const celda = document.createElement('td');
        celda.textContent = contenido;
        fila.appendChild(celda);
    }

    function calcularTotales() {
        const subtotal = productosCarrito.reduce((acumulado, producto) => {
            return acumulado +
                (Number(producto.precio) * Number(producto.cantidad));
        }, 0);

        const valorIVA = Math.round(subtotal * IVA);
        const total = subtotal + valorIVA;

        subtotalElemento.textContent = formatearPrecio(subtotal);
        ivaElemento.textContent = formatearPrecio(valorIVA);
        totalElemento.textContent = formatearPrecio(total);

        return {
            subtotal,
            valorIVA,
            total
        };
    }

    function validarProductos(carrito) {
        if (!Array.isArray(carrito) || carrito.length === 0) {
            return false;
        }

        return carrito.every(producto =>
            Number.isInteger(Number(producto.id)) &&
            Number(producto.id) > 0 &&
            Number.isInteger(Number(producto.cantidad)) &&
            Number(producto.cantidad) > 0 &&
            Number.isFinite(Number(producto.precio)) &&
            Number(producto.precio) > 0
        );
    }

    function actualizarBoton() {
        const datosValidos =
            productosCarrito.length > 0 &&
            nombreCliente.value.trim() !== '' &&
            metodoPago.value !== '' &&
            !facturaRegistrada;

        botonRegistrar.disabled = !datosValidos;
    }

    function mostrarProductos() {
        const carrito = cargarCarrito();

        detalle.innerHTML = '';
        productosCarrito = [];

        if (!validarProductos(carrito)) {
            const fila = document.createElement('tr');
            const celda = document.createElement('td');

            celda.colSpan = 5;
            celda.textContent = 'No hay productos válidos seleccionados.';

            fila.appendChild(celda);
            detalle.appendChild(fila);

            subtotalElemento.textContent = formatearPrecio(0);
            ivaElemento.textContent = formatearPrecio(0);
            totalElemento.textContent = formatearPrecio(0);

            botonRegistrar.disabled = true;

            mostrarMensaje(
                'Regresa al catálogo y selecciona productos para continuar.'
            );

            return;
        }

        productosCarrito = carrito;

        productosCarrito.forEach(producto => {
            const precio = Number(producto.precio);
            const cantidad = Number(producto.cantidad);
            const subtotalProducto = precio * cantidad;

            const fila = document.createElement('tr');

            crearCelda(fila, producto.nombre || '');
            crearCelda(fila, producto.presentacion || '');
            crearCelda(fila, formatearPrecio(precio));
            crearCelda(fila, String(cantidad));
            crearCelda(fila, formatearPrecio(subtotalProducto));

            detalle.appendChild(fila);
        });

        calcularTotales();

        mostrarMensaje('Revisa los datos antes de registrar la factura.');

        actualizarBoton();
    }

    async function registrarFactura() {

        if (facturaRegistrada) {
            return;
        }

        if (!validarProductos(productosCarrito)) {
            mostrarMensaje('No hay productos válidos para registrar.');
            return;
        }

        if (!nombreCliente.value.trim()) {
            mostrarMensaje('Ingresa el nombre del cliente.');
            nombreCliente.focus();
            return;
        }

        if (!metodoPago.value) {
            mostrarMensaje('Selecciona un método de pago.');
            metodoPago.focus();
            return;
        }

        if (!tokenCSRF) {
            mostrarMensaje(
                'No se encontró el token de seguridad CSRF. Recarga la página.'
            );
            return;
        }

        const datosFactura = {
            nombre_cliente: nombreCliente.value.trim(),
            documento_cliente: documentoCliente.value.trim() || null,
            telefono_cliente: telefonoCliente.value.trim() || null,
            correo_cliente: correoCliente.value.trim() || null,
            metodo_pago: metodoPago.value,

            productos: productosCarrito.map(producto => ({
                id: Number(producto.id),
                cantidad: Number(producto.cantidad)
            }))
        };

        botonRegistrar.disabled = true;
        botonRegistrar.textContent = 'Registrando...';

        mostrarMensaje('Registrando la factura, espera un momento...');

        try {
            const respuesta = await fetch('/facturas', {
                method: 'POST',

                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json',
                    'X-CSRF-TOKEN': tokenCSRF
                },

                body: JSON.stringify(datosFactura)
            });

            const resultado = await respuesta.json();

            if (!respuesta.ok) {

                if (respuesta.status === 422 && resultado.errors) {
                    const errores = Object.values(resultado.errors)
                        .flat()
                        .join(' ');

                    throw new Error(
                        errores || 'Verifica los datos ingresados.'
                    );
                }

                throw new Error(
                    resultado.message ||
                    'No fue posible registrar la factura.'
                );
            }

            facturaRegistrada = true;

            sessionStorage.removeItem('carritoVentaDirecta');

            mostrarMensaje(
                '¡Factura registrada correctamente! Número: ' +
                resultado.factura.numero +
                '. Total: ' +
                formatearPrecio(resultado.factura.total) +
                '. Regresando al catálogo...'
            );

            botonRegistrar.textContent = 'Factura registrada';
            botonRegistrar.disabled = true;

            // Regresar al catálogo después de 3 segundos.
            setTimeout(() => {
                window.location.href = '/catalogos';
            }, 3000);

        } catch (error) {

            mostrarMensaje(
                error.message || 'Ocurrió un error al registrar la factura.'
            );

            botonRegistrar.textContent = 'Registrar factura';
            actualizarBoton();
        }
    }

    botonRegistrar.addEventListener('click', registrarFactura);

    nombreCliente.addEventListener('input', actualizarBoton);
    metodoPago.addEventListener('change', actualizarBoton);

    mostrarProductos();

});
