<?php

namespace App\Domains\PhieuNhap\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\PhieuNhap;
use App\Models\ChiTietPhieuNhap;
use App\Models\SanPham;
use App\Models\NhaCungCap;
use App\Models\CapNhatTonKho;
use App\Domains\LoHang\Services\LoHangService;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class PhieuNhapController extends Controller
{
    public function store(Request $request)
    {
        // 1. Validate: Chỉ cần gửi MaNhaCungCap và danh sách sản phẩm kèm số lượng
        // Không cần bắt client gửi DonGia nữa vì Backend sẽ tự động tra cứu từ bảng SAN_PHAM
        $validated = $request->validate([
            'MaNhaCungCap' => 'required|exists:nha_cung_cap,MaNhaCungCap',
            'ChiTiet' => 'required|array|min:1',
            'ChiTiet.*.MaSanPham' => 'required|exists:san_pham,MaSanPham',
            'ChiTiet.*.SoLuong' => 'required|integer|min:1',
        ]);
        $nhaCungCap = NhaCungCap::find($validated['MaNhaCungCap']);
        if (!$nhaCungCap->TrangThai) {
            return response()->json([
                'success' => false,
                'message' => 'Nhà cung cấp đã ngừng hợp tác, không thể lập phiếu nhập.',
            ], 422);
        }
        DB::beginTransaction();

        try {
            $tongGiaTri = 0;
            $chiTietData = [];

            // 2. DUYỆT QUA VÀ TỰ ĐỘNG LẤY ĐƠN GIÁ NHẬP TỪ BẢNG SẢN PHẨM
            foreach ($validated['ChiTiet'] as $item) {
                $sanPham = SanPham::find($item['MaSanPham']);

                $daCoPhieu = ChiTietPhieuNhap::where('MaSanPham', $item['MaSanPham'])
                    ->whereHas('phieuNhap', fn ($q) => $q->whereIn('TrangThai', [1, 2]))
                    ->exists();

                if ($daCoPhieu) {
                    throw new \Exception("Sản phẩm '{$sanPham->TenSanPham}' đang nằm trong một phiếu nhập chưa nhận hàng.");
                }

                // Kiểm tra xem sản phẩm có thực sự thuộc về nhà cung cấp này không (tùy chọn nhưng an toàn)
                if ($sanPham->MaNhaCungCap != $validated['MaNhaCungCap']) {
                    throw new \Exception("Sản phẩm '{$sanPham->TenSanPham}' không thuộc nhà cung cấp này.");
                }

                if ($sanPham->DangCungCap === false) {
                    throw new \DomainException("Sản phẩm '{$sanPham->TenSanPham}' đã ngừng hợp tác với nhà cung cấp, không thể nhập hàng.");
                }

                $soLuong = $item['SoLuong'];
                $donGiaNhap = $sanPham->DonGiaNhap; // 👈 Tự động lấy giá nhập chuẩn từ bảng sản phẩm

                // Không cho nhập vượt mức tồn tối đa còn lại của sản phẩm
                $toiDa = (int) ($sanPham->TonKhoToiDa ?? 0);
                if ($toiDa > 0) {
                    $toiDaConLai = $toiDa - (int) $sanPham->SoLuongHienTai;
                    if ($soLuong > $toiDaConLai) {
                        throw new \DomainException(
                            "Sản phẩm '{$sanPham->TenSanPham}': số lượng nhập vượt mức tồn tối đa (còn được nhập tối đa {$toiDaConLai})."
                        );
                    }
                }
                
                // Backend tự tính: Tổng giá dòng = Số lượng * Đơn giá nhập
                $tongGiaDung = $soLuong * $donGiaNhap; 

                // Cộng dồn vào tổng giá trị của cả phiếu nhập
                $tongGiaTri += $tongGiaDung;

                // Gom dữ liệu chi tiết
                $chiTietData[] = [
                    'MaSanPham'     => $item['MaSanPham'],
                    'TenSanPham'    => $sanPham->TenSanPham, // Snapshot tên sản phẩm
                    'SoLuong'  => $soLuong,
                    'DonGia'   => $donGiaNhap,     // Lưu đơn giá nhập tại thời điểm tạo
                    'TongGia'  => $tongGiaDung,    // Lưu tổng giá dòng
                ];
            }

            $user = $request->user();
            $maTaiKhoan = $user ? $user->MaTaiKhoan : null;

            // 3. Tạo phiếu nhập chính (Header)
            $phieuNhap = PhieuNhap::create([
                'MaNhaCungCap' => $validated['MaNhaCungCap'],
                'MaTaiKhoan'   => $maTaiKhoan,
                'NgayLap'      => now(),
                'TrangThai'    => 1, // 1 = Chờ duyệt
                'TongGiaTri'   => $tongGiaTri, // Tổng tiền tự động cộng dồn
            ]);

            // 4. Lưu danh sách chi tiết vào database (Detail)
            foreach ($chiTietData as $chiTiet) {
                $chiTiet['MaPhieuNhap'] = $phieuNhap->MaPhieuNhap;
                ChiTietPhieuNhap::create($chiTiet);
            }

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Lập phiếu nhập hàng tự động thành công!',
                'data'    => $phieuNhap->load('chiTietPhieuNhap')
            ], 201);

        } catch (\DomainException $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => $e->getMessage(),
            ], 422);
        } catch (\Exception $e) {
            DB::rollBack();
            
            Log::error('Lỗi tạo phiếu nhập: ' . $e->getMessage());

            return response()->json([
                'success' => false,
                'message' => 'Lập phiếu nhập thất bại: ' . $e->getMessage(),
            ], 500);
        }
    }

    public function duyetPhieuNhap(Request $request, $id)
    {
        DB::beginTransaction();

        try {
            // 1. Khóa dòng để tránh 2 người duyệt/hủy cùng lúc
            $phieuNhap = PhieuNhap::lockForUpdate()->findOrFail($id);

            // 2. Chỉ phiếu đang chờ duyệt (TrangThai = 1) mới được duyệt
            if ((int) $phieuNhap->TrangThai !== 1) {
                $message = match ((int) $phieuNhap->TrangThai) {
                    2 => 'Phiếu nhập này đã được duyệt trước đó!',
                    3 => 'Phiếu nhập đã bị hủy, không thể duyệt.',
                    4 => 'Phiếu nhập đã được nhận hàng, không thể duyệt.',
                    default => 'Phiếu nhập không ở trạng thái chờ duyệt.',
                };

                DB::rollBack();

                return response()->json([
                    'success' => false,
                    'message' => $message,
                ], 400);
            }

            // 3. Chỉ thực hiện thay đổi trạng thái thành "Đã duyệt" (Ví dụ: TrangThai = 2)
            $phieuNhap->TrangThai = 2;
            $phieuNhap->MaTaiKhoanDuyet = $request->user()->MaTaiKhoan;
            $phieuNhap->NgayDuyet = now();
            $phieuNhap->save();

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Duyệt phiếu nhập thành công!',
                'data'    => $phieuNhap
            ], 200);

        } catch (\Exception $e) {
            DB::rollBack();

            Log::error('Lỗi duyệt phiếu nhập: ' . $e->getMessage());

            return response()->json([
                'success' => false,
                'message' => 'Duyệt phiếu thất bại: ' . $e->getMessage(),
            ], 500);
        }
    }

    public function huyPhieuNhap($id)
    {
        DB::beginTransaction();

        try {
            // 1. Khóa dòng để tránh 2 người thao tác cùng lúc
            $phieuNhap = PhieuNhap::lockForUpdate()->findOrFail($id);

            // 2. Chỉ phiếu đang chờ duyệt (TrangThai = 1) mới được hủy
            if ((int) $phieuNhap->TrangThai !== 1) {
                $message = match ((int) $phieuNhap->TrangThai) {
                    2 => 'Phiếu nhập đã được duyệt, không thể hủy.',
                    3 => 'Phiếu nhập này đã bị hủy trước đó rồi!',
                    4 => 'Phiếu nhập đã được nhận hàng, không thể hủy.',
                    default => 'Phiếu nhập không ở trạng thái chờ duyệt.',
                };

                DB::rollBack();

                return response()->json([
                    'success' => false,
                    'message' => $message,
                ], 400);
            }

            // 3. Cập nhật trạng thái thành "Đã hủy" (Ví dụ: TrangThai = 3)
            $phieuNhap->TrangThai = 3; 
            $phieuNhap->save();

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => 'Hủy phiếu nhập thành công!',
                'data'    => $phieuNhap
            ], 200);

        } catch (\Exception $e) {
            DB::rollBack();

            Log::error('Lỗi hủy phiếu nhập: ' . $e->getMessage());

            return response()->json([
                'success' => false,
                'message' => 'Hủy phiếu thất bại: ' . $e->getMessage(),
            ], 500);
        }
    }

    public function index(Request $request)
    {
        try {
            $laNhanVien = (int) $request->user()->MaVaiTro === 3;

            $tuNgay = $this->ngayHopLe($request->query('TuNgay'));
            $denNgay = $this->ngayHopLe($request->query('DenNgay'));
            $maNhaCungCap = (int) $request->query('MaNhaCungCap');
            $tim = trim((string) $request->query('Tim', ''));

            // Bộ lọc của người dùng — áp cho cả danh sách lẫn số đếm theo trạng thái
            $loc = function ($query) use ($tuNgay, $denNgay, $maNhaCungCap, $tim) {
                if ($tuNgay) {
                    $query->whereDate('NgayLap', '>=', $tuNgay);
                }
                if ($denNgay) {
                    $query->whereDate('NgayLap', '<=', $denNgay);
                }
                if ($maNhaCungCap > 0) {
                    $query->where('MaNhaCungCap', $maNhaCungCap);
                }
                if ($tim !== '') {
                    // Mã phiếu mặc định có tiền tố PN nên chỉ gõ phần số vẫn tìm được
                    $maPhieuLike = preg_match('/^pn/i', $tim) ? $tim : 'PN' . $tim;
                    $tokens = preg_split('/\s+/u', $tim, -1, PREG_SPLIT_NO_EMPTY);

                    $query->where(function ($q2) use ($maPhieuLike, $tokens) {
                        $q2->where('MaPhieuNhap', 'ilike', $maPhieuLike . '%')
                            ->orWhereHas('chiTietPhieuNhap.sanPham', function ($sp) use ($tokens) {
                                // Khớp đầu từ trong tên SP, bỏ dấu, không phân biệt hoa/thường
                                foreach ($tokens as $t) {
                                    $sp->whereRaw(
                                        'EXISTS (SELECT 1 FROM regexp_split_to_table(unaccent(lower("TenSanPham")), \'[^a-z0-9]+\') AS w'
                                        . ' WHERE w LIKE unaccent(lower(?)) || \'%\')',
                                        [$t]
                                    );
                                }
                            });
                    });
                }
            };

            $dem = PhieuNhap::query();
            if ($laNhanVien) {
                $dem->whereIn('TrangThai', [2, 4]);
            }
            $loc($dem);
            $dem = $dem->selectRaw('"TrangThai", COUNT(*) as so')
                ->groupBy('TrangThai')
                ->pluck('so', 'TrangThai')
                ->mapWithKeys(fn ($so, $tt) => [(int) $tt => (int) $so]);

            $counts = [
                'tong'      => (int) $dem->sum(),
                'cho_duyet' => (int) ($dem[1] ?? 0),
                'cho_nhan'  => (int) ($dem[2] ?? 0),
                'da_huy'    => (int) ($dem[3] ?? 0),
                'da_nhan'   => (int) ($dem[4] ?? 0),
            ];

            $query = PhieuNhap::with([
                    'nhaCungCap',
                    'taikhoan:MaTaiKhoan,HoTen',
                    'nguoiDuyet:MaTaiKhoan,HoTen',
                    'nguoiNhan:MaTaiKhoan,HoTen',
                    'chiTietPhieuNhap.loHang',
                    'chiTietPhieuNhap.sanPham:MaSanPham,TenSanPham,HinhAnh,CanhBaoHSD',
                ])
                ->orderBy('created_at', 'desc');

            // Nhân viên (vai trò 3) chỉ thấy phiếu đã duyệt (2) và đã nhận hàng (4)
            if ($laNhanVien) {
                $query->whereIn('TrangThai', [2, 4]);
            }

            $loc($query);

            $trangThai = (int) $request->query('TrangThai');
            if (in_array($trangThai, [1, 2, 3, 4], true)) {
                $query->where('TrangThai', $trangThai);
            }

            return response()->json([
                'success' => true,
                'message' => 'Lấy danh sách phiếu nhập thành công!',
                'data'    => $query->paginate(10),
                'counts'  => $counts,
            ], 200);
        } catch (\Exception $e) {
            Log::error('Lỗi lấy danh sách phiếu nhập: ' . $e->getMessage());

            return response()->json([
                'success' => false,
                'message' => 'Lấy danh sách thất bại: ' . $e->getMessage(),
            ], 500);
        }
    }

    private function ngayHopLe($value): ?string
    {
        return is_string($value) && preg_match('/^\d{4}-\d{2}-\d{2}$/', $value) ? $value : null;
    }

    public function xacNhanNhanHang(Request $request, LoHangService $loHang, $id)
    {
        $validated = $request->validate([
            'ChiTiet'                      => 'required|array|min:1',
            'ChiTiet.*.MaChiTietPhieuNhap' => 'required|integer',
            'ChiTiet.*.SoLuongNhan'        => 'required|integer|min:1',
            'ChiTiet.*.HanSuDung'          => 'nullable|date_format:Y-m-d|after_or_equal:today',
        ], [
            'ChiTiet.*.SoLuongNhan.required' => 'Thiếu số lượng nhận hàng.',
            'ChiTiet.*.SoLuongNhan.integer'  => 'Số lượng nhận hàng không hợp lệ.',
            'ChiTiet.*.SoLuongNhan.min'      => 'Số lượng nhận hàng phải ít nhất là 1.',
            'ChiTiet.*.HanSuDung.after_or_equal' => 'Hạn sử dụng không được trước ngày hôm nay (hàng đã hết hạn không thể nhập kho).',
            'ChiTiet.*.HanSuDung.date_format'    => 'Hạn sử dụng không hợp lệ.',
        ]);

        $maTaiKhoan = $request->user()->MaTaiKhoan;
        $han = collect($validated['ChiTiet'])->mapWithKeys(
            fn ($c) => [(int) $c['MaChiTietPhieuNhap'] => $c['HanSuDung'] ?? null]
        );
        $nhan = collect($validated['ChiTiet'])->mapWithKeys(
            fn ($c) => [(int) $c['MaChiTietPhieuNhap'] => (int) $c['SoLuongNhan']]
        );

        try {
            $phieu = DB::transaction(function () use ($id, $han, $nhan, $loHang, $maTaiKhoan) {
                $phieuNhap = PhieuNhap::with('chiTietPhieuNhap')->where('MaPhieuNhap', $id)->lockForUpdate()->first();
                if (!$phieuNhap) {
                    throw new \DomainException('Không tìm thấy phiếu nhập.', 404);
                }
                if ($phieuNhap->TrangThai == 4) {
                    throw new \DomainException('Phiếu nhập này đã được xác nhận nhận hàng trước đó rồi!', 400);
                }
                if ($phieuNhap->TrangThai != 2) {
                    throw new \DomainException('Phiếu nhập chưa được duyệt hoặc không ở trạng thái hợp lệ để nhận hàng!', 400);
                }

                $ids = $phieuNhap->chiTietPhieuNhap->pluck('MaChiTietPhieuNhap')->map(fn ($v) => (int) $v);
                if ($han->keys()->diff($ids)->isNotEmpty()) {
                    throw new \DomainException('Có dòng chi tiết không thuộc phiếu nhập này.', 422);
                }
                foreach ($ids as $maCT) {
                    if (!$han->has($maCT)) {
                        throw new \DomainException("Thiếu thông tin hạn sử dụng cho dòng chi tiết #{$maCT}.", 422);
                    }
                }

                // Chỉ được giảm số lượng so với số đặt, không được tăng hoặc nhận 0
                foreach ($phieuNhap->chiTietPhieuNhap as $ct) {
                    $soNhan = $nhan->get((int) $ct->MaChiTietPhieuNhap);
                    if ($soNhan === null) {
                        throw new \DomainException("Thiếu số lượng nhận cho dòng chi tiết #{$ct->MaChiTietPhieuNhap}.", 422);
                    }
                    if ($soNhan < 1 || $soNhan > (int) $ct->SoLuong) {
                        throw new \DomainException(
                            "Sản phẩm '{$ct->TenSanPham}': số lượng nhận phải từ 1 đến {$ct->SoLuong}.",
                            422
                        );
                    }
                }

                // Hạn sử dụng phải còn NHIỀU HƠN số ngày cảnh báo của sản phẩm
                $nguong = SanPham::whereIn('MaSanPham', $phieuNhap->chiTietPhieuNhap->pluck('MaSanPham')->unique())
                    ->pluck('CanhBaoHSD', 'MaSanPham')
                    ->mapWithKeys(fn ($v, $k) => [(string) $k => (int) $v]);

                foreach ($phieuNhap->chiTietPhieuNhap as $ct) {
                    $hanSD = $han->get((int) $ct->MaChiTietPhieuNhap);
                    $soNgayCanhBao = (int) ($nguong[(string) $ct->MaSanPham] ?? 0);
                    if ($hanSD === null || $soNgayCanhBao <= 0) {
                        continue;
                    }
                    $conLai = (int) round(now()->startOfDay()->diffInDays(Carbon::parse($hanSD)->startOfDay()));
                    if ($conLai <= $soNgayCanhBao) {
                        throw new \DomainException(
                            "Sản phẩm '{$ct->TenSanPham}': hạn sử dụng chỉ còn {$conLai} ngày, phải nhiều hơn {$soNgayCanhBao} ngày cảnh báo.",
                            422
                        );
                    }
                }

                // Mỗi dòng nhận hàng tạo một lô riêng theo số lượng thực nhận
                $tongMoi = 0;
                foreach ($phieuNhap->chiTietPhieuNhap->sortBy('MaSanPham') as $ct) {
                    $soNhan = $nhan->get((int) $ct->MaChiTietPhieuNhap);

                    // Giữ lại số đặt gốc để đối chiếu, ghi đè số lượng bằng số thực nhận
                    $ct->SoLuongDat = (int) $ct->SoLuong;
                    $ct->SoLuong = $soNhan;
                    $ct->TongGia = $soNhan * (float) $ct->DonGia;
                    $ct->save();
                    $tongMoi += (float) $ct->TongGia;

                    $loHang->nhapLo(
                        (int) $ct->MaSanPham,
                        $soNhan,
                        $han->get((int) $ct->MaChiTietPhieuNhap),
                        "Nhận hàng - phiếu nhập {$phieuNhap->MaPhieuNhap}",
                        $maTaiKhoan,
                        (string) $phieuNhap->MaPhieuNhap,
                        (int) $ct->MaChiTietPhieuNhap
                    );
                }

                // Tổng giá trị phiếu theo số thực nhận
                $phieuNhap->TongGiaTri = round($tongMoi, 2);

                // Giữ nguyên người lập và ngày lập của phiếu
                $phieuNhap->TrangThai = 4;
                $phieuNhap->MaTaiKhoanNhan = $maTaiKhoan;
                $phieuNhap->NgayNhan = now();
                $phieuNhap->save();

                return $phieuNhap->load('chiTietPhieuNhap.loHang');
            });
        } catch (\DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], $e->getCode() ?: 400);
        } catch (\Throwable $e) {
            Log::error('Lỗi xác nhận nhận hàng: ' . $e->getMessage());
            return response()->json(['success' => false, 'message' => 'Xác nhận nhận hàng thất bại: ' . $e->getMessage()], 500);
        }

        return response()->json(['success' => true, 'message' => 'Xác nhận nhận hàng thành công!', 'data' => $phieu], 200);
    }
}