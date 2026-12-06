
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('facturas', function (Blueprint $table) {
            $table->id();
            $table->string('numero_factura', 20)->unique();
            $table->date('fecha');
            $table->string('nombre_cliente', 150);
            $table->string('documento_cliente', 50)->nullable();
            $table->string('telefono_cliente', 30)->nullable();
            $table->string('correo_cliente', 150)->nullable();
            $table->string('metodo_pago', 50);
            $table->enum('estado', ['Pendiente', 'Pagada', 'Anulada'])
                ->default('Pagada');
            $table->decimal('subtotal', 10, 2);
            $table->decimal('porcentaje_iva', 5, 2)->default(19.00);
            $table->decimal('valor_iva', 10, 2);
            $table->decimal('total', 10, 2);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('facturas');
    }
};
