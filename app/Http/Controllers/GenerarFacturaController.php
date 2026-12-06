<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;

class GenerarFacturaController extends Controller
{
    public function index()
    {
        $facturas = DB::table('facturas')
            ->orderByDesc('id')
            ->paginate(10);

        return view('generar-factura', compact('facturas'));
    }

    public function show($id)
    {
        $factura = DB::table('facturas')
            ->where('id', $id)
            ->first();

        if (!$factura) {
            abort(404, 'La factura no existe.');
        }

        $detalles = DB::table('detalle_facturas')
            ->join(
                'productos',
                'detalle_facturas.producto_id',
                '=',
                'productos.id'
            )
            ->where('detalle_facturas.factura_id', $id)
            ->select(
                'productos.nombre',
                'productos.presentacion',
                'detalle_facturas.cantidad',
                'detalle_facturas.valor_unitario',
                'detalle_facturas.subtotal'
            )
            ->get();

        return view('detalle-factura', compact('factura', 'detalles'));
    }
}
