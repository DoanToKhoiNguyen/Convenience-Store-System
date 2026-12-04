<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Domains\Auth\Http\Controllers\AuthController;
use App\Domains\PhieuNhap\Http\Controllers\PhieuNhapController;
use App\Domains\NhanVien\Http\Controllers\NhanVienController;
use App\Domains\SanPham\Http\Controllers\SanPhamController;
use App\Domains\BanHang\Http\Controllers\HoaDonController;
use App\Domains\NhaCungCap\Http\Controllers\NhaCungCapController;
use App\Domains\CaLamViec\Http\Controllers\LichDangKyController;
use App\Domains\KhuyenMai\Http\Controllers\KhuyenMaiController;
use App\Domains\BaoCao\Http\Controllers\BaoCaoController;
use App\Domains\SanPham\Http\Controllers\SanPhamCongKhaiController;
use App\Domains\DanhMuc\Http\Controllers\DanhMucController;
use App\Domains\LoHang\Http\Controllers\LoHangController;
use App\Domains\ThongBao\Http\Controllers\ThongBaoController;
use App\Models\SanPham;
use Illuminate\Routing\Router;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::post('/login', [AuthController::class, 'login'])->middleware('throttle:10,1');


// Route yêu cầu phải có Token hợp lệ mới được gọi
Route::middleware(['auth:sanctum' , 'active'])->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);
    Route::put('/me', [AuthController::class, 'capNhatThongTin']);
    Route::put('/me/mat-khau', [AuthController::class, 'doiMatKhau']);
    Route::get('/thong-bao', [ThongBaoController::class, 'chiSo']);

    Route::middleware(['role:1,2'])->group(function () {
        Route::get('/nhan-vien', [NhanVienController::class, 'index']);      // Xem danh sách nhân viên
        Route::get('/nhan-vien/{id}', [NhanVienController::class, 'show']); // Xem chi tiết 1 nhân viên
        Route::post('/nhan-vien', [NhanVienController::class, 'store']);    // Thêm nhân viên
        Route::put('/nhan-vien/{id}', [NhanVienController::class, 'update']); // Sửa nhân viên
        Route::post('/phieu-nhap/{id}/duyet', [PhieuNhapController::class, 'duyetPhieuNhap']);
        Route::post('/phieu-nhap/{id}/huy', [PhieuNhapController::class, 'huyPhieuNhap']);
        Route::post('/san-pham', [SanPhamController::class, 'store']);
        Route::put('/san-pham/{id}', [SanPhamController::class, 'update']);
        Route::get('/nha-cung-cap', [NhaCungCapController::class, 'index']);
        Route::delete('/san-pham/{id}', [SanPhamController::class, 'destroy']);
        Route::post('/san-pham/{id}/hien-thi', [SanPhamController::class, 'hienLai']);
        Route::get('/nha-cung-cap', [NhaCungCapController::class, 'index']);
        Route::post('/nha-cung-cap', [NhaCungCapController::class, 'store']);
        Route::get('/nha-cung-cap/{id}/san-pham', [NhaCungCapController::class, 'sanPham']);
        Route::post('/nha-cung-cap/{id}/san-pham/hop-tac', [NhaCungCapController::class, 'capNhatHopTacSanPham']);
        Route::put('/nha-cung-cap/{id}', [NhaCungCapController::class, 'update']);
        Route::delete('/nha-cung-cap/{id}', [NhaCungCapController::class, 'destroy']);
        Route::post('/nha-cung-cap/{id}/hien-thi', [NhaCungCapController::class, 'hienLai']);
        Route::get('/lich-lam-viec', [LichDangKyController::class, 'thoiKhoaBieu']);
        Route::post('/khuyen-mai', [KhuyenMaiController::class, 'store']);
        Route::put('/khuyen-mai/{id}', [KhuyenMaiController::class, 'update']);
        Route::delete('/khuyen-mai/{id}', [KhuyenMaiController::class, 'destroy']);
        Route::post('/khuyen-mai/{id}/bat-lai', [KhuyenMaiController::class, 'batLai']);
        Route::get('/lich-su-ton-kho', [SanPhamController::class, 'danhSachLichSuTonKho']);
        Route::get('/bao-cao/doanh-thu', [BaoCaoController::class, 'doanhThu']);
        Route::post('/san-pham/{id}/hinh-anh', [SanPhamController::class, 'taiHinhAnh']);
        Route::delete('/san-pham/{id}/hinh-anh', [SanPhamController::class, 'xoaHinhAnh']);
        Route::get('/danh-muc', [DanhMucController::class, 'index']);
        Route::post('/danh-muc', [DanhMucController::class, 'store']);
        Route::put('/danh-muc/{id}', [DanhMucController::class, 'update']);
        Route::delete('/danh-muc/{id}', [DanhMucController::class, 'destroy']);
        Route::put('/lo-hang/{id}/han-su-dung', [LoHangController::class, 'capNhatHan']);
    });

    Route::middleware(['role:1'])->group(function () {
        Route::delete('/nhan-vien/{id}', [NhanVienController::class, 'destroy']); 
        Route::post('/nhan-vien/{id}/dat-lai-mat-khau', [NhanVienController::class, 'datLaiMatKhau']);
        Route::get('/bao-cao/nhap-hang', [BaoCaoController::class, 'nhapHang']);
    });

    Route::middleware(['role:1,2,3'])->group(function () {
        Route::get('/san-pham/canh-bao', [SanPhamController::class, 'danhSachCanhBao']);
        Route::get('/phieu-nhap', [PhieuNhapController::class, 'index']);
        Route::post('/phieu-nhap', [PhieuNhapController::class, 'store']);
        Route::post('/hoa-don', [HoaDonController::class, 'store']);                  // Bước 1: Tạo hóa đơn nháp
        Route::post('/hoa-don/{maHD}/chi-tiet', [HoaDonController::class, 'addChiTiet']); // Bước 2: Thêm sản phẩm vào chi tiết
        Route::put('/hoa-don/{maHD}/thanh-toan', [HoaDonController::class, 'thanhToan']); // Bước 3: Thanh toán & Trừ kho
        Route::put('/san-pham/{maSanPham}/ton-kho', [SanPhamController::class, 'capNhatTonKho']);
        Route::put('/phieu-nhap/{id}/nhan-hang', [PhieuNhapController::class, 'xacNhanNhanHang']);
        Route::get('/hoa-don', [HoaDonController::class, 'index']);
        Route::delete('/hoa-don/{maHD}', [HoaDonController::class, 'huyNhap']);
        Route::get('/hoa-don', [HoaDonController::class, 'index']);
        Route::post('/hoa-don/{maHD}/cho-thanh-toan', [HoaDonController::class, 'chuyenVaoHangDoi']);
        Route::post('/hoa-don/{maHD}/huy', [HoaDonController::class, 'huy']);
        Route::get('/ca-lam-viec', [LichDangKyController::class, 'danhSachCa']);
        Route::get('/dang-ky-ca/tuan-sau', [LichDangKyController::class, 'tuanSau']);
        Route::put('/dang-ky-ca/tuan-sau', [LichDangKyController::class, 'luuTuanSau']);
        Route::get('/khuyen-mai', [KhuyenMaiController::class, 'index']);
        Route::get('/khuyen-mai/uoc-tinh', [KhuyenMaiController::class, 'uocTinh']);
        Route::get('/san-pham/tra-cuu', [SanPhamController::class, 'search']);
        Route::get('/san-pham/', [SanPhamController::class, 'index']);
        Route::get('/san-pham/{id}', [SanPhamController::class, 'show']);
        Route::get('/lo-hang/canh-bao', [LoHangController::class, 'canhBao']);
        Route::get('/lo-hang/da-loai', [LoHangController::class, 'daLoai']);
    });
});
#Route::get('/san-pham/tra-cuu', [SanPhamController::class, 'search']);
#Route::get('/san-pham/', [SanPhamController::class, 'index']);
#Route::get('/san-pham/{id}', [SanPhamController::class, 'show']);
Route::get('/cong-khai/san-pham', [SanPhamCongKhaiController::class, 'index'])->middleware('throttle:60,1');