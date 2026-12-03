export interface SupplierCategory {
    MaDanhMuc: number;
    TenDanhMuc: string;
}

export interface SupplierItem {
    MaNhaCungCap: number;
    TenNhaCungCap: string;
    DiaChi: string;
    SoDienThoai: string;
    TrangThai?: boolean | number;
    danh_muc?: SupplierCategory[];
}

export interface SupplierPayload {
    TenNhaCungCap: string;
    DiaChi: string;
    SoDienThoai: string;
    DanhMuc: number[];
}

/** Một sản phẩm gắn với nhà cung cấp: đang phụ trách và/hoặc từng có trong phiếu nhập. */
export interface SupplierProduct {
    MaSanPham: number;
    TenSanPham: string;
    hinh_anh_url: string | null;
    /** Sản phẩm đang được bán (cột TrangThai) */
    dang_ban: boolean;
    /** Sản phẩm hiện thuộc nhà cung cấp đang xem */
    thuoc_ncc: boolean;
    /** Nhà cung cấp hiện tại còn hợp tác cung cấp sản phẩm này */
    dang_cung_cap: boolean;
    so_phieu: number;
    tong_so_luong: number;
}