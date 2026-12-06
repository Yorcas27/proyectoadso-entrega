<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class FacturaController extends Controller
{
    public function store(Request $request)
    {
        // Validar la información recibida
        $datos = $request->validate([
            'nombre_cliente' => 'required|string|max:150',
            'documento_cliente' => 'nullable|string|max:50',
            'telefono_cliente' => 'nullable|string|max:30',
            'correo_cliente' => 'nullable|email|max:150',
            'metodo_pago' => 'required|in:Efectivo,Transferencia,Tarjeta',

            'productos' => 'required|array|min:1',
            'productos.*.id' => 'required|integer|distinct|exists:productos,id',
            'productos.*.cantidad' => 'required|integer|min:1',
        ]);

        // Consultar los productos y sus precios reales
        $idsProductos = collect($datos['productos'])
            ->pluck('id')
            ->all();

        return DB::transaction(function () use ($datos, $idsProductos) {

            $productosBD = DB::table('productos')
                ->whereIn('id', $idsProductos)
                ->where('estado', true)
                ->lockForUpdate()
                ->get()
                ->keyBy('id');

            if ($productosBD->count() !== count($idsProductos)) {
                throw ValidationException::withMessages([
                    'productos' => 'Uno o más productos no están disponibles.',
                ]);
            }

            // Calcular los valores utilizando los precios de MySQL
            $subtotalCentavos = 0;
            $detalles = [];

            foreach ($datos['productos'] as $productoSeleccionado) {

                $producto = $productosBD->get($productoSeleccionado['id']);
                $cantidad = (int) $productoSeleccionado['cantidad'];

                $precioCentavos = (int) round(
                    (float) $producto->precio * 100
                );

                $subtotalProductoCentavos = $precioCentavos * $cantidad;

                $subtotalCentavos += $subtotalProductoCentavos;

                $detalles[] = [
                    'producto_id' => $producto->id,
                    'cantidad' => $cantidad,
                    'valor_unitario' => $precioCentavos / 100,
                    'subtotal' => $subtotalProductoCentavos / 100,
                ];
            }

            $ivaCentavos = (int) round($subtotalCentavos * 0.19);
            $totalCentavos = $subtotalCentavos + $ivaCentavos;

            // Generar número único de factura
            $numeroFactura = 'FAC-' . now()->format('ymdHis')
                . Str::upper(Str::random(4));

            // Registrar la factura principal
            $facturaId = DB::table('facturas')->insertGetId([
                'numero_factura' => $numeroFactura,
                'fecha' => now()->toDateString(),
                'nombre_cliente' => $datos['nombre_cliente'],
                'documento_cliente' => $datos['documento_cliente'] ?? null,
                'telefono_cliente' => $datos['telefono_cliente'] ?? null,
                'correo_cliente' => $datos['correo_cliente'] ?? null,
                'metodo_pago' => $datos['metodo_pago'],
                'estado' => 'Pagada',
                'subtotal' => $subtotalCentavos / 100,
                'porcentaje_iva' => 19.00,
                'valor_iva' => $ivaCentavos / 100,
                'total' => $totalCentavos / 100,
                'created_at' => now(),
                'updated_at' => now(),
            ]);

            // Registrar los productos de la factura
            foreach ($detalles as $detalle) {

                DB::table('detalle_facturas')->insert([
                    'factura_id' => $facturaId,
                    'producto_id' => $detalle['producto_id'],
                    'cantidad' => $detalle['cantidad'],
                    'valor_unitario' => $detalle['valor_unitario'],
                    'subtotal' => $detalle['subtotal'],
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
            }

            return response()->json([
                'correcto' => true,
                'mensaje' => 'La factura se registró correctamente.',
                'factura' => [
                    'id' => $facturaId,
                    'numero' => $numeroFactura,
                    'subtotal' => $subtotalCentavos / 100,
                    'iva' => $ivaCentavos / 100,
                    'total' => $totalCentavos / 100,
                ],
            ], 201);
        });
    }
}
