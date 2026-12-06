<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class CatalogoSeeder extends Seeder
{
    public function run(): void
    {
        DB::transaction(function () {

            $ahora = now();

            // Registrar categorías
            DB::table('categorias')->updateOrInsert(
                ['nombre' => 'Tortas'],
                [
                    'descripcion' => 'Productos de repostería: tortas.',
                    'estado' => true,
                    'updated_at' => $ahora,
                    'created_at' => $ahora,
                ]
            );

            DB::table('categorias')->updateOrInsert(
                ['nombre' => 'Cupcakes'],
                [
                    'descripcion' => 'Productos de repostería: cupcakes.',
                    'estado' => true,
                    'updated_at' => $ahora,
                    'created_at' => $ahora,
                ]
            );

            $categorias = DB::table('categorias')
                ->pluck('id', 'nombre');

            // Productos: nombre, categoría, imagen y presentaciones
            $productos = [
                [
                    'nombre' => 'Torta Combinada',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/bf25373034c19104370de9e1162ec848.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Banano',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/6739e02130b1d9383bc71187a11cf0f3.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Brownie',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/4b0fb5fb59182b9f9e16032e7d92cd2c.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Chocolate',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/e366dc4053b0142b26979ba9f0fafd91.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Chocolate (Blanco)',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/c6c6a744d24cb05e72bf8cd0d0ee267d.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Naranja',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/6733fc2a64988b40c8233282ea1cac95.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Vainilla',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/8353145e9d34c9d5de8159ba1c1caa09.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta De Zanahoria',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/3d1efd79320b70dd59bdda0cdae8ce99.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Torta Maria Luisa',
                    'categoria' => 'Tortas',
                    'imagen' => 'uploads/productos/80e5077d870768cca2743532cf1da031.png',
                    'presentaciones' => [
                        'Pequeña' => 15000,
                        'Mediana' => 28000,
                        'Grande' => 45000,
                    ],
                ],
                [
                    'nombre' => 'Cupcakes De Arequipe',
                    'categoria' => 'Cupcakes',
                    'imagen' => 'uploads/productos/8a11cd43f9b03115013d7a36a89556cf.png',
                    'presentaciones' => [
                        'Pequeña' => 3500,
                        'Mediana' => 6000,
                    ],
                ],
                [
                    'nombre' => 'Cupcakes De Chocolate',
                    'categoria' => 'Cupcakes',
                    'imagen' => 'uploads/productos/676777fcf27a6708508fdef6a1e295f5.png',
                    'presentaciones' => [
                        'Pequeña' => 3500,
                        'Mediana' => 6000,
                    ],
                ],
                [
                    'nombre' => 'Cupcakes De Vainilla',
                    'categoria' => 'Cupcakes',
                    'imagen' => 'uploads/productos/24c0ded9f45429d16ee80bfc5e185162.png',
                    'presentaciones' => [
                        'Pequeña' => 3500,
                        'Mediana' => 6000,
                    ],
                ],
                [
                    'nombre' => 'Cupcakes De Zanahoria',
                    'categoria' => 'Cupcakes',
                    'imagen' => 'uploads/productos/75af80d5ee1dcafdc99af5717ba85397.png',
                    'presentaciones' => [
                        'Pequeña' => 3500,
                        'Mediana' => 6000,
                    ],
                ],
            ];

            foreach ($productos as $producto) {

                foreach ($producto['presentaciones'] as $presentacion => $precio) {

                    DB::table('productos')->updateOrInsert(
                        [
                            'nombre' => $producto['nombre'],
                            'presentacion' => $presentacion,
                            'categoria_id' => $categorias[$producto['categoria']],
                        ],
                        [
                            'descripcion' => $producto['nombre'] . ' - ' . $presentacion,
                            'precio' => $precio,
                            'imagen' => $producto['imagen'],
                            'estado' => true,
                            'updated_at' => $ahora,
                            'created_at' => $ahora,
                        ]
                    );
                }
            }
        });
    }
}
