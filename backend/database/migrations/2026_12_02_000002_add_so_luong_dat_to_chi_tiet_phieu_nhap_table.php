<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('chi_tiet_phieu_nhap', function (Blueprint $table) {
            // Số lượng đặt ban đầu, giữ lại khi nhận hàng với số lượng thực nhận ít hơn
            $table->integer('SoLuongDat')->nullable();
        });
    }

    public function down(): void
    {
        Schema::table('chi_tiet_phieu_nhap', function (Blueprint $table) {
            $table->dropColumn('SoLuongDat');
        });
    }
};
