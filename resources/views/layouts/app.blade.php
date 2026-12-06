
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>@yield('titulo') | Proyecto ADSO</title>

    <link rel="stylesheet" href="{{ asset('css/estilos.css') }}">
    @stack('estilos')
</head>
<body>

    <header>
        <h1>Proyecto ADSO</h1>

        <nav>
            <a href="{{ route('inicio') }}">Inicio</a>
            <a href="{{ route('catalogos') }}">Catálogos</a>
            <a href="{{ route('facturar-venta-directa') }}">Facturar venta directa</a>
            <a href="{{ route('generar-factura') }}">Generar factura</a>
        </nav>
    </header>

    <main>
        @yield('contenido')
    </main>

    @stack('scripts')

</body>
</html>
