<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('san_pham', function (Blueprint $table) {
            // Trạng thái nhà cung cấp hiện tại còn cung cấp sản phẩm này hay không.
            // Khác với TrangThai (ẩn/hiện bán).
            $table->boolean('DangCungCap')->default(true);
        });
    }

    public function down(): void
    {
        Schema::table('san_pham', function (Blueprint $table) {
            $table->dropColumn('DangCungCap');
        });
    }
};
