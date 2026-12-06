<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\DB;

class CatalogoController extends Controller
{
    public function index()
    {
        $categorias = DB::table('categorias')
            ->where('estado', true)
            ->orderBy('nombre')
            ->get();

        $productos = DB::table('productos')
            ->join('categorias', 'productos.categoria_id', '=', 'categorias.id')
            ->select(
                'productos.id',
                'productos.nombre',
                'productos.presentacion',
                'productos.categoria_id',
                'categorias.nombre as categoria',
                'productos.descripcion',
                'productos.precio',
                'productos.imagen'
            )
            ->where('productos.estado', true)
            ->where('categorias.estado', true)
            ->orderBy('productos.nombre')
            ->orderByRaw("FIELD(productos.presentacion, 'Pequeña', 'Mediana', 'Grande')")
            ->get();

        return view('catalogos.index', compact(
            'categorias',
            'productos'
        ));
    }
}
