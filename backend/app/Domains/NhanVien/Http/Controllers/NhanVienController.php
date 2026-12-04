<?php

namespace App\Domains\NhanVien\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use App\Models\TaiKhoan;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class NhanVienController extends Controller
{
    public const MAT_KHAU_MAC_DINH = '123123';

    /**
     * Lấy danh sách nhân viên
     */
    public function index(Request $request): JsonResponse
    {
        $query = TaiKhoan::query();

        // Quản lý không thấy tài khoản Chủ doanh nghiệp
        if ((int) $request->user()->MaVaiTro === 2) {
            $query->where('MaVaiTro', '!=', '1');
        }

        $danhSach = $query->get();

        return response()->json([
            'message' => 'Lấy danh sách nhân viên thành công!',
            'data' => $danhSach, // Thay bằng $danhSach sau khi có bảng
        ]);
    }

    /**
     * Xem chi tiết một nhân viên theo ID
     */
    public function show($id): JsonResponse
    {
        // $nhanVien = NhanVien::find($id);
        // if (!$nhanVien) {
        //     return response()->json(['message' => 'Không tìm thấy nhân viên.'], 404);
        // }

        return response()->json([
            'message' => 'Lấy chi tiết nhân viên thành công!',
            'data' => ['id' => $id]
        ]);
    }

    private function laChu(Request $request): bool
    {
        return (int) $request->user()->MaVaiTro === 1;
    }

    public function store(Request $request): JsonResponse
{
    $validated = $request->validate([
        'TenDangNhap' => 'required|string|unique:tai__khoan,TenDangNhap',
        // Không bắt buộc: bỏ trống thì dùng mật khẩu mặc định
        'MatKhau'     => 'nullable|string|min:6',
        'HoTen'       => 'required|string|max:255',
        'Email'       => 'required|email|unique:tai__khoan,Email',
        'SoDienThoai' => 'nullable|string|max:20',
        'MaVaiTro'    => 'required|integer|in:1,2,3',
    ]);

    if ((int) $validated['MaVaiTro'] === 1) {
        return response()->json(['message' => 'Không thể tạo tài khoản Chủ doanh nghiệp — hệ thống chỉ có một Chủ doanh nghiệp.'], 403);
    }

    $nhanVien = TaiKhoan::create([
        ...$validated,
        'MatKhau'   => Hash::make($validated['MatKhau'] ?? self::MAT_KHAU_MAC_DINH),
        'TrangThai' => true,
    ]);

    return response()->json(['message' => 'Thêm nhân viên thành công!', 'data' => $nhanVien], 201);
}

    /** Đặt lại mật khẩu của một nhân viên về mật khẩu mặc định (thu hồi mọi phiên đăng nhập). */
    public function datLaiMatKhau(Request $request, $id): JsonResponse
    {
        $nhanVien = TaiKhoan::find($id);
        if (!$nhanVien) {
            return response()->json(['message' => 'Không tìm thấy nhân viên.'], 404);
        }

        // Tự đặt lại mật khẩu của mình sẽ bỏ qua bước nhập mật khẩu cũ.
        if ((int) $request->user()->MaTaiKhoan === (int) $nhanVien->MaTaiKhoan) {
            return response()->json([
                'message' => 'Hãy đổi mật khẩu của bạn ở trang thông tin cá nhân.',
            ], 400);
        }

        $nhanVien->update(['MatKhau' => Hash::make(self::MAT_KHAU_MAC_DINH)]);
        $nhanVien->tokens()->delete();

        return response()->json([
            'message' => 'Đã đặt lại mật khẩu về ' . self::MAT_KHAU_MAC_DINH . '. Nhân viên cần đăng nhập lại.',
        ]);
    }

    public function update(Request $request, $id): JsonResponse
{
    $nhanVien = TaiKhoan::find($id);
    if (!$nhanVien) {
        return response()->json(['message' => 'Không tìm thấy nhân viên.'], 404);
    }

    $validated = $request->validate([
        'HoTen'       => 'sometimes|required|string|max:255',
        'Email'       => ['sometimes', 'required', 'email',
            Rule::unique('tai__khoan', 'Email')->ignore($id, 'MaTaiKhoan')],
        'SoDienThoai' => 'sometimes|nullable|string|max:20',
        'MaVaiTro'    => 'sometimes|required|integer|in:1,2,3',
        'TrangThai'   => 'sometimes|boolean',
    ]);

    // Quản lý: không được đụng vào tài khoản chủ, không đổi trạng thái khóa
    if (!$this->laChu($request)) {
        if ((int) $nhanVien->MaVaiTro === 1) {
            return response()->json(['message' => 'Chỉ chủ doanh nghiệp được sửa tài khoản của chủ.'], 403);
        }
        if (array_key_exists('TrangThai', $validated) && (bool) $validated['TrangThai'] !== (bool) $nhanVien->TrangThai) {
            return response()->json(['message' => 'Bạn không có quyền khóa hoặc mở khóa tài khoản.'], 403);
        }
    }

    // Không cho tự khóa hoặc tự đổi vai trò của chính mình
    if ($request->user()->MaTaiKhoan == $nhanVien->MaTaiKhoan) {
        if (array_key_exists('TrangThai', $validated) && !$validated['TrangThai']) {
            return response()->json(['message' => 'Bạn không thể tự khóa tài khoản của mình.'], 400);
        }
        if (isset($validated['MaVaiTro']) && (int) $validated['MaVaiTro'] !== (int) $nhanVien->MaVaiTro) {
            return response()->json(['message' => 'Bạn không thể tự đổi vai trò của mình.'], 400);
        }
    }

    // Không ai được gán vai trò Chủ doanh nghiệp cho tài khoản khác
    if (isset($validated['MaVaiTro']) && (int) $validated['MaVaiTro'] === 1 && (int) $nhanVien->MaVaiTro !== 1) {
        return response()->json(['message' => 'Không thể gán vai trò Chủ doanh nghiệp — hệ thống chỉ có một Chủ doanh nghiệp.'], 403);
    }

    $nhanVien->update($validated);

    // Khóa hoặc đổi vai trò: thu hồi mọi token, buộc họ đăng nhập lại
    $biKhoa = array_key_exists('TrangThai', $validated) && !$validated['TrangThai'];
    $doiVaiTro = isset($validated['MaVaiTro']) && $nhanVien->wasChanged('MaVaiTro');
    if ($biKhoa || $doiVaiTro) {
        $nhanVien->tokens()->delete();
    }

    return response()->json(['message' => 'Cập nhật thành công!', 'data' => $nhanVien]);
}

    public function destroy($id): JsonResponse
    {
        $nhanVien = TaiKhoan::find($id);

        if (!$nhanVien) {
            return response()->json([
                'message' => 'Không tìm thấy nhân viên cần xóa.'
            ], 404);
        }

        $nhanVien->delete();

        return response()->json([
            'message' => 'Xóa nhân viên thành công!',
            'id' => $id
        ]);
    }
}