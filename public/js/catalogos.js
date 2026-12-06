
document.addEventListener('DOMContentLoaded', () => {

    const buscador = document.getElementById('buscarProducto');
    const catalogo = document.getElementById('catalogoProductos');
    const sinResultados = document.getElementById('sinResultados');
    const cantidadCarrito = document.getElementById('cantidadCarrito');
    const detalleCarrito = document.getElementById('detalleCarrito');
    const productosCarrito = document.getElementById('productosCarrito');

    const filtroCategoria = document.getElementById('filtroCategoria');
    const filtroPresentacion = document.getElementById('filtroPresentacion');

    if (!catalogo) return;

    const carrito = {};

    function normalizarTexto(texto) {
        return texto
            .toLowerCase()
            .normalize('NFD')
            .replace(/[\u0300-\u036f]/g, '');
    }

    function formatearPrecio(valor) {
        return new Intl.NumberFormat('es-CO', {
            style: 'currency',
            currency: 'COP',
            maximumFractionDigits: 0
        }).format(valor);
    }

    function obtenerDatos(selector) {
        const opcion = selector.options[selector.selectedIndex];

        return {
            id: opcion.value,
            nombre: opcion.dataset.nombre,
            precio: Number(opcion.dataset.precio) || 0
        };
    }

    function actualizarPresentacion(selector) {
        const tarjeta = selector.closest('.producto-card');

        if (tarjeta.dataset.disponible !== '1') return;

        const datos = obtenerDatos(selector);

        tarjeta.querySelector('.precio-producto').textContent =
            formatearPrecio(datos.precio);

        tarjeta.querySelector('.cantidad-producto').value = 1;
    }

    function actualizarCarrito() {
        let unidades = 0;

        detalleCarrito.innerHTML = '';
        productosCarrito.innerHTML = '';

        Object.values(carrito).forEach(producto => {

            unidades += producto.cantidad;

            const item = document.createElement('div');
            item.className = 'item-carrito';

            const texto = document.createElement('span');
            texto.textContent =
                `${producto.nombre} (${producto.presentacion}) - ` +
                `${producto.cantidad} x ${formatearPrecio(producto.precio)}`;

            const boton = document.createElement('button');
            boton.type = 'button';
            boton.className = 'btn-quitar';
            boton.textContent = 'Quitar';
            boton.dataset.quitar = producto.id;

            item.appendChild(texto);
            item.appendChild(boton);

            detalleCarrito.appendChild(item);

            const campoProducto = document.createElement('input');
            campoProducto.type = 'hidden';
            campoProducto.name = 'productos[]';
            campoProducto.value = producto.id;

            const campoCantidad = document.createElement('input');
            campoCantidad.type = 'hidden';
            campoCantidad.name = 'cantidades[]';
            campoCantidad.value = producto.cantidad;

            productosCarrito.appendChild(campoProducto);
            productosCarrito.appendChild(campoCantidad);
        });

        cantidadCarrito.textContent = unidades;

        if (unidades === 0) {
            detalleCarrito.textContent =
                'Todavía no has agregado productos.';
        }
    }

    function agregarProducto(boton) {
        const tarjeta = boton.closest('.producto-card');

        if (tarjeta.dataset.disponible !== '1') {
            alert('Este producto no está disponible para la venta.');
            return;
        }

        const selector = tarjeta.querySelector('.selector-presentacion');
        const cantidadInput = tarjeta.querySelector('.cantidad-producto');

        const datos = obtenerDatos(selector);
        const cantidad = Number(cantidadInput.value);

        if (!Number.isInteger(cantidad) || cantidad < 1) {
            alert('Ingresa una cantidad válida.');
            return;
        }

        const id = datos.id;
        const cantidadActual = carrito[id]?.cantidad || 0;

        carrito[id] = {
            id: id,
            nombre: tarjeta.querySelector('h3').textContent.trim(),
            presentacion: datos.nombre,
            precio: datos.precio,
            cantidad: cantidadActual + cantidad
        };

        actualizarCarrito();

        alert('Producto agregado a la selección.');
    }

    function quitarProducto(id) {
        delete carrito[id];
        actualizarCarrito();
    }

    function vaciarCarrito() {
        Object.keys(carrito).forEach(id => delete carrito[id]);
        actualizarCarrito();
    }

    function buscarProductos() {
        const texto = normalizarTexto(buscador.value.trim());
        const categoria = normalizarTexto(filtroCategoria.value);
        const presentacion = normalizarTexto(filtroPresentacion.value);

        const tarjetas = catalogo.querySelectorAll('.producto-card');

        let encontrados = 0;

        tarjetas.forEach(tarjeta => {

            const nombre = normalizarTexto(
                tarjeta.querySelector('h3').textContent
            );

            const categoriaProducto = normalizarTexto(
                tarjeta.dataset.categoria
            );

            const presentaciones = tarjeta.dataset.presentaciones
                .split('|')
                .map(normalizarTexto);

            const coincideTexto =
                nombre.includes(texto) ||
                categoriaProducto.includes(texto) ||
                presentaciones.some(item => item.includes(texto));

            const coincideCategoria =
                categoria === '' || categoriaProducto === categoria;

            const coincidePresentacion =
                presentacion === '' || presentaciones.includes(presentacion);

            const mostrar =
                coincideTexto &&
                coincideCategoria &&
                coincidePresentacion;

            tarjeta.hidden = !mostrar;

            if (mostrar) {
                encontrados++;
            }
        });

        sinResultados.hidden = encontrados > 0;
    }

    function refrescarProductos() {
        buscador.value = '';
        filtroCategoria.value = '';
        filtroPresentacion.value = '';

        buscarProductos();
    }

    // Transferir el carrito a Facturar venta directa
    function continuarFacturacion() {
        if (Object.keys(carrito).length === 0) {
            alert('Primero debes agregar productos a la venta.');
            return;
        }

        try {
            sessionStorage.setItem(
                'carritoVentaDirecta',
                JSON.stringify(Object.values(carrito))
            );

            window.location.href = '/facturar-venta-directa';

        } catch (error) {
            alert('No fue posible transferir los productos. Intenta nuevamente.');
        }
    }

    // Funciones disponibles para Blade
    window.actualizarPresentacion = actualizarPresentacion;
    window.agregarProducto = agregarProducto;
    window.quitarProducto = quitarProducto;
    window.vaciarCarrito = vaciarCarrito;
    window.buscarProductos = buscarProductos;
    window.refrescarProductos = refrescarProductos;
    window.continuarFacturacion = continuarFacturacion;

    // Quitar productos del carrito
    detalleCarrito.addEventListener('click', event => {
        const boton = event.target.closest('[data-quitar]');

        if (boton) {
            quitarProducto(boton.dataset.quitar);
        }
    });

    // Búsqueda y filtros automáticos
    buscador.addEventListener('input', buscarProductos);
    filtroCategoria.addEventListener('change', buscarProductos);
    filtroPresentacion.addEventListener('change', buscarProductos);

    // Configurar precios iniciales
    catalogo.querySelectorAll('.selector-presentacion').forEach(selector => {
        actualizarPresentacion(selector);
    });

    actualizarCarrito();
    buscarProductos();

});
