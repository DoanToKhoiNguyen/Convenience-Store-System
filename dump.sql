--
-- PostgreSQL database dump
--

\restrict Z0y3KbwS1zFwj96ApPcW8WhMltl0jFvx84ax7K3bLXTJwfdzbUgjI8FdDwKKWlz

-- Dumped from database version 16.15 (Debian 16.15-1.pgdg13+2)
-- Dumped by pg_dump version 16.15 (Debian 16.15-1.pgdg13+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: unaccent; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;


--
-- Name: EXTENSION unaccent; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION unaccent IS 'text search dictionary that removes accents';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ca_lam_viec; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.ca_lam_viec (
    "MaCa" bigint NOT NULL,
    "TenCa" character varying(255) NOT NULL,
    "GioBatDau" time(0) without time zone NOT NULL,
    "GioKetThuc" time(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.ca_lam_viec OWNER TO admin;

--
-- Name: ca_lam_viec_MaCa_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."ca_lam_viec_MaCa_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."ca_lam_viec_MaCa_seq" OWNER TO admin;

--
-- Name: ca_lam_viec_MaCa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."ca_lam_viec_MaCa_seq" OWNED BY public.ca_lam_viec."MaCa";


--
-- Name: cache; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache OWNER TO admin;

--
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration bigint NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO admin;

--
-- Name: cap_nhat_ton_kho; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.cap_nhat_ton_kho (
    "MaCapNhat" bigint NOT NULL,
    "ThoiGianCapNhat" timestamp(0) without time zone DEFAULT '2026-11-25 09:43:49'::timestamp without time zone NOT NULL,
    "SoLuongMoi" integer NOT NULL,
    "SoLuongHienTai" integer NOT NULL,
    "LyDoCapNhat" character varying(255) NOT NULL,
    "MaTaiKhoan" bigint,
    "MaSanPham" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.cap_nhat_ton_kho OWNER TO admin;

--
-- Name: cap_nhat_ton_kho_MaCapNhat_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."cap_nhat_ton_kho_MaCapNhat_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."cap_nhat_ton_kho_MaCapNhat_seq" OWNER TO admin;

--
-- Name: cap_nhat_ton_kho_MaCapNhat_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."cap_nhat_ton_kho_MaCapNhat_seq" OWNED BY public.cap_nhat_ton_kho."MaCapNhat";


--
-- Name: chi_tiet_hoa_don; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.chi_tiet_hoa_don (
    "MaChiTietHoaDon" bigint NOT NULL,
    "TenSanPham" character varying(255) NOT NULL,
    "SoLuong" integer NOT NULL,
    "ThanhTien" numeric(12,2) NOT NULL,
    "MaHoaDon" bigint NOT NULL,
    "MaSanPham" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    "GiaVon" numeric(12,2) DEFAULT '0'::numeric NOT NULL
);


ALTER TABLE public.chi_tiet_hoa_don OWNER TO admin;

--
-- Name: chi_tiet_hoa_don_MaChiTietHoaDon_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."chi_tiet_hoa_don_MaChiTietHoaDon_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."chi_tiet_hoa_don_MaChiTietHoaDon_seq" OWNER TO admin;

--
-- Name: chi_tiet_hoa_don_MaChiTietHoaDon_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."chi_tiet_hoa_don_MaChiTietHoaDon_seq" OWNED BY public.chi_tiet_hoa_don."MaChiTietHoaDon";


--
-- Name: chi_tiet_phieu_nhap; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.chi_tiet_phieu_nhap (
    "MaChiTietPhieuNhap" bigint NOT NULL,
    "TenSanPham" character varying(255) NOT NULL,
    "SoLuong" integer NOT NULL,
    "DonGia" numeric(12,2) NOT NULL,
    "TongGia" numeric(12,2) NOT NULL,
    ngay_san_xuat date,
    "MaPhieuNhap" character varying(10) NOT NULL,
    "MaSanPham" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    "SoLuongDat" integer
);


ALTER TABLE public.chi_tiet_phieu_nhap OWNER TO admin;

--
-- Name: chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq" OWNER TO admin;

--
-- Name: chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq" OWNED BY public.chi_tiet_phieu_nhap."MaChiTietPhieuNhap";


--
-- Name: danh_muc; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.danh_muc (
    "MaDanhMuc" bigint NOT NULL,
    "TenDanhMuc" character varying(255) NOT NULL,
    "MoTa" character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.danh_muc OWNER TO admin;

--
-- Name: danh_muc_MaDanhMuc_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."danh_muc_MaDanhMuc_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."danh_muc_MaDanhMuc_seq" OWNER TO admin;

--
-- Name: danh_muc_MaDanhMuc_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."danh_muc_MaDanhMuc_seq" OWNED BY public.danh_muc."MaDanhMuc";


--
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection character varying(255) NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO admin;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO admin;

--
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- Name: hoa_don; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.hoa_don (
    "MaHoaDon" bigint NOT NULL,
    "NgayLap" timestamp(0) without time zone DEFAULT '2026-11-25 09:43:49'::timestamp without time zone NOT NULL,
    "TongTien" numeric(12,2) NOT NULL,
    "MaGiaoDich" character varying(255),
    "TenGiaoDich" character varying(255),
    "TrangThaiHoaDon" boolean DEFAULT true NOT NULL,
    "TienGiamGia" numeric(12,2) DEFAULT '0'::numeric NOT NULL,
    "MaTaiKhoan" bigint NOT NULL,
    "MaKhuyenMai" bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    "DaGiuHang" boolean DEFAULT false NOT NULL,
    "HanThanhToan" timestamp(0) without time zone,
    "DaHuy" boolean DEFAULT false NOT NULL,
    "LyDoHuy" character varying(255),
    "NgayThanhToan" timestamp(0) without time zone,
    "TongTienHang" numeric(12,2) DEFAULT '0'::numeric NOT NULL
);


ALTER TABLE public.hoa_don OWNER TO admin;

--
-- Name: hoa_don_MaHoaDon_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."hoa_don_MaHoaDon_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."hoa_don_MaHoaDon_seq" OWNER TO admin;

--
-- Name: hoa_don_MaHoaDon_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."hoa_don_MaHoaDon_seq" OWNED BY public.hoa_don."MaHoaDon";


--
-- Name: hoa_don_lo; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.hoa_don_lo (
    "MaHoaDonLo" bigint NOT NULL,
    "MaChiTietHoaDon" bigint NOT NULL,
    "MaLoHang" bigint NOT NULL,
    "SoLuong" integer NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.hoa_don_lo OWNER TO admin;

--
-- Name: hoa_don_lo_MaHoaDonLo_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."hoa_don_lo_MaHoaDonLo_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."hoa_don_lo_MaHoaDonLo_seq" OWNER TO admin;

--
-- Name: hoa_don_lo_MaHoaDonLo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."hoa_don_lo_MaHoaDonLo_seq" OWNED BY public.hoa_don_lo."MaHoaDonLo";


--
-- Name: job_batches; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO admin;

--
-- Name: jobs; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO admin;

--
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO admin;

--
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- Name: khuyen_mai; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.khuyen_mai (
    "MaKhuyenMai" bigint NOT NULL,
    "TenChuongTrinh" character varying(255) NOT NULL,
    "GiaTriGiam" numeric(10,2) NOT NULL,
    "DieuKienApDung" numeric(12,2) DEFAULT '0'::numeric NOT NULL,
    "NgayBatDau" timestamp(0) without time zone NOT NULL,
    "NgayKetThuc" timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    "LoaiGiam" character varying(20) DEFAULT 'phan_tram'::character varying NOT NULL,
    "GiamToiDa" numeric(12,2),
    "TrangThai" boolean DEFAULT true NOT NULL
);


ALTER TABLE public.khuyen_mai OWNER TO admin;

--
-- Name: khuyen_mai_MaKhuyenMai_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."khuyen_mai_MaKhuyenMai_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."khuyen_mai_MaKhuyenMai_seq" OWNER TO admin;

--
-- Name: khuyen_mai_MaKhuyenMai_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."khuyen_mai_MaKhuyenMai_seq" OWNED BY public.khuyen_mai."MaKhuyenMai";


--
-- Name: lich_dang_ky; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.lich_dang_ky (
    "MaDangKy" bigint NOT NULL,
    "NgayDangKy" date NOT NULL,
    "TrangThai" integer NOT NULL,
    "MaTaiKhoan" bigint NOT NULL,
    "MaCa" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.lich_dang_ky OWNER TO admin;

--
-- Name: lich_dang_ky_MaDangKy_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."lich_dang_ky_MaDangKy_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."lich_dang_ky_MaDangKy_seq" OWNER TO admin;

--
-- Name: lich_dang_ky_MaDangKy_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."lich_dang_ky_MaDangKy_seq" OWNED BY public.lich_dang_ky."MaDangKy";


--
-- Name: lo_hang; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.lo_hang (
    "MaLoHang" bigint NOT NULL,
    "MaLo" character varying(30) NOT NULL,
    "MaSanPham" bigint NOT NULL,
    "MaPhieuNhap" character varying(10),
    "MaChiTietPhieuNhap" bigint,
    "NgayNhap" timestamp(0) without time zone NOT NULL,
    "HanSuDung" date,
    "SoLuongNhap" integer NOT NULL,
    "SoLuongCon" integer NOT NULL,
    "GhiChu" character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.lo_hang OWNER TO admin;

--
-- Name: lo_hang_MaLoHang_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."lo_hang_MaLoHang_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."lo_hang_MaLoHang_seq" OWNER TO admin;

--
-- Name: lo_hang_MaLoHang_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."lo_hang_MaLoHang_seq" OWNED BY public.lo_hang."MaLoHang";


--
-- Name: lo_hang_da_loai; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.lo_hang_da_loai (
    "MaLoai" bigint NOT NULL,
    "MaLoHang" bigint NOT NULL,
    "MaSanPham" bigint NOT NULL,
    "TenSanPham" character varying(255) NOT NULL,
    "MaLo" character varying(30) NOT NULL,
    "HanSuDung" date,
    "SoLuongLoai" integer NOT NULL,
    "ThoiGianLoai" timestamp(0) without time zone NOT NULL,
    "MaTaiKhoan" bigint,
    "LyDo" character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.lo_hang_da_loai OWNER TO admin;

--
-- Name: lo_hang_da_loai_MaLoai_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."lo_hang_da_loai_MaLoai_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."lo_hang_da_loai_MaLoai_seq" OWNER TO admin;

--
-- Name: lo_hang_da_loai_MaLoai_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."lo_hang_da_loai_MaLoai_seq" OWNED BY public.lo_hang_da_loai."MaLoai";


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO admin;

--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO admin;

--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: model_has_permissions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.model_has_permissions (
    permission_id bigint NOT NULL,
    model_type character varying(255) NOT NULL,
    model_id bigint NOT NULL
);


ALTER TABLE public.model_has_permissions OWNER TO admin;

--
-- Name: model_has_roles; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.model_has_roles (
    role_id bigint NOT NULL,
    model_type character varying(255) NOT NULL,
    model_id bigint NOT NULL
);


ALTER TABLE public.model_has_roles OWNER TO admin;

--
-- Name: nha_cung_cap; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.nha_cung_cap (
    "MaNhaCungCap" bigint NOT NULL,
    "TenNhaCungCap" character varying(255) NOT NULL,
    "DiaChi" character varying(255) NOT NULL,
    "SoDienThoai" character varying(255) NOT NULL,
    "TrangThai" boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.nha_cung_cap OWNER TO admin;

--
-- Name: nha_cung_cap_MaNhaCungCap_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."nha_cung_cap_MaNhaCungCap_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."nha_cung_cap_MaNhaCungCap_seq" OWNER TO admin;

--
-- Name: nha_cung_cap_MaNhaCungCap_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."nha_cung_cap_MaNhaCungCap_seq" OWNED BY public.nha_cung_cap."MaNhaCungCap";


--
-- Name: nha_cung_cap_danh_muc; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.nha_cung_cap_danh_muc (
    "MaNhaCungCap" bigint NOT NULL,
    "MaDanhMuc" bigint NOT NULL
);


ALTER TABLE public.nha_cung_cap_danh_muc OWNER TO admin;

--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO admin;

--
-- Name: permissions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.permissions (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    guard_name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.permissions OWNER TO admin;

--
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.permissions_id_seq OWNER TO admin;

--
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name text NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp(0) without time zone,
    expires_at timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO admin;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO admin;

--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- Name: phan_cong; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.phan_cong (
    "MaPhanCong" bigint NOT NULL,
    "NgayLamViec" date NOT NULL,
    "TrangThai" boolean DEFAULT true NOT NULL,
    "MaTaiKhoan" bigint NOT NULL,
    "MaCa" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.phan_cong OWNER TO admin;

--
-- Name: phan_cong_MaPhanCong_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."phan_cong_MaPhanCong_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."phan_cong_MaPhanCong_seq" OWNER TO admin;

--
-- Name: phan_cong_MaPhanCong_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."phan_cong_MaPhanCong_seq" OWNED BY public.phan_cong."MaPhanCong";


--
-- Name: phieu_nhap; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.phieu_nhap (
    "MaPhieuNhap" character varying(10) NOT NULL,
    "NgayLap" timestamp(0) without time zone DEFAULT '2026-11-25 09:43:49'::timestamp without time zone NOT NULL,
    "TrangThai" integer NOT NULL,
    "TongGiaTri" numeric(12,2) DEFAULT '0'::numeric NOT NULL,
    "MaTaiKhoan" bigint NOT NULL,
    "MaNhaCungCap" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    "MaTaiKhoanDuyet" bigint,
    "NgayDuyet" timestamp(0) without time zone,
    "MaTaiKhoanNhan" bigint,
    "NgayNhan" timestamp(0) without time zone
);


ALTER TABLE public.phieu_nhap OWNER TO admin;

--
-- Name: quyen; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.quyen (
    "MaQuyen" bigint NOT NULL,
    "TenQuyen" character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.quyen OWNER TO admin;

--
-- Name: quyen_MaQuyen_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."quyen_MaQuyen_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."quyen_MaQuyen_seq" OWNER TO admin;

--
-- Name: quyen_MaQuyen_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."quyen_MaQuyen_seq" OWNED BY public.quyen."MaQuyen";


--
-- Name: role_has_permissions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.role_has_permissions (
    permission_id bigint NOT NULL,
    role_id bigint NOT NULL
);


ALTER TABLE public.role_has_permissions OWNER TO admin;

--
-- Name: roles; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    guard_name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.roles OWNER TO admin;

--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO admin;

--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: san_pham; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.san_pham (
    "MaSanPham" bigint NOT NULL,
    "TenSanPham" character varying(255) NOT NULL,
    "DonGiaBan" numeric(12,2),
    "DonGiaNhap" numeric(12,2),
    "TonKhoToiThieu" integer,
    "TonKhoToiDa" integer,
    "CanhBaoHSD" integer,
    "SoLuongHienTai" integer NOT NULL,
    "TenThuongHieu" character varying(255),
    "MoTa" character varying(255),
    "TrangThai" boolean,
    "ThanhPhan" character varying(255),
    "LoaiSanPham" character varying(255),
    "MaNhaCungCap" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    "HinhAnh" character varying(255),
    "MaDanhMuc" bigint,
    "TienToLo" character varying(10),
    "SoLoCuoi" integer DEFAULT 0 NOT NULL,
    "DangCungCap" boolean DEFAULT true NOT NULL
);


ALTER TABLE public.san_pham OWNER TO admin;

--
-- Name: san_pham_MaSanPham_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."san_pham_MaSanPham_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."san_pham_MaSanPham_seq" OWNER TO admin;

--
-- Name: san_pham_MaSanPham_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."san_pham_MaSanPham_seq" OWNED BY public.san_pham."MaSanPham";


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO admin;

--
-- Name: tai__khoan; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.tai__khoan (
    "MaTaiKhoan" bigint NOT NULL,
    "TenDangNhap" character varying(255) NOT NULL,
    "MatKhau" character varying(255) NOT NULL,
    "HoTen" character varying(255) NOT NULL,
    "Email" character varying(255) NOT NULL,
    "SoDienThoai" character varying(255),
    "TrangThai" boolean DEFAULT true NOT NULL,
    "MaVaiTro" character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.tai__khoan OWNER TO admin;

--
-- Name: tai__khoan_MaTaiKhoan_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."tai__khoan_MaTaiKhoan_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."tai__khoan_MaTaiKhoan_seq" OWNER TO admin;

--
-- Name: tai__khoan_MaTaiKhoan_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."tai__khoan_MaTaiKhoan_seq" OWNED BY public.tai__khoan."MaTaiKhoan";


--
-- Name: tai_khoan_vai_tro; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.tai_khoan_vai_tro (
    id bigint NOT NULL,
    "MaTaiKhoan" bigint NOT NULL,
    "MaVaiTro" bigint NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.tai_khoan_vai_tro OWNER TO admin;

--
-- Name: tai_khoan_vai_tro_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.tai_khoan_vai_tro_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tai_khoan_vai_tro_id_seq OWNER TO admin;

--
-- Name: tai_khoan_vai_tro_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.tai_khoan_vai_tro_id_seq OWNED BY public.tai_khoan_vai_tro.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO admin;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO admin;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: vai_tro; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.vai_tro (
    "MaVaiTro" bigint NOT NULL,
    "TenVaiTro" character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.vai_tro OWNER TO admin;

--
-- Name: vai_tro_MaVaiTro_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public."vai_tro_MaVaiTro_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."vai_tro_MaVaiTro_seq" OWNER TO admin;

--
-- Name: vai_tro_MaVaiTro_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public."vai_tro_MaVaiTro_seq" OWNED BY public.vai_tro."MaVaiTro";


--
-- Name: ca_lam_viec MaCa; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.ca_lam_viec ALTER COLUMN "MaCa" SET DEFAULT nextval('public."ca_lam_viec_MaCa_seq"'::regclass);


--
-- Name: cap_nhat_ton_kho MaCapNhat; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cap_nhat_ton_kho ALTER COLUMN "MaCapNhat" SET DEFAULT nextval('public."cap_nhat_ton_kho_MaCapNhat_seq"'::regclass);


--
-- Name: chi_tiet_hoa_don MaChiTietHoaDon; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_hoa_don ALTER COLUMN "MaChiTietHoaDon" SET DEFAULT nextval('public."chi_tiet_hoa_don_MaChiTietHoaDon_seq"'::regclass);


--
-- Name: chi_tiet_phieu_nhap MaChiTietPhieuNhap; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_phieu_nhap ALTER COLUMN "MaChiTietPhieuNhap" SET DEFAULT nextval('public."chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq"'::regclass);


--
-- Name: danh_muc MaDanhMuc; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.danh_muc ALTER COLUMN "MaDanhMuc" SET DEFAULT nextval('public."danh_muc_MaDanhMuc_seq"'::regclass);


--
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- Name: hoa_don MaHoaDon; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don ALTER COLUMN "MaHoaDon" SET DEFAULT nextval('public."hoa_don_MaHoaDon_seq"'::regclass);


--
-- Name: hoa_don_lo MaHoaDonLo; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don_lo ALTER COLUMN "MaHoaDonLo" SET DEFAULT nextval('public."hoa_don_lo_MaHoaDonLo_seq"'::regclass);


--
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- Name: khuyen_mai MaKhuyenMai; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.khuyen_mai ALTER COLUMN "MaKhuyenMai" SET DEFAULT nextval('public."khuyen_mai_MaKhuyenMai_seq"'::regclass);


--
-- Name: lich_dang_ky MaDangKy; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lich_dang_ky ALTER COLUMN "MaDangKy" SET DEFAULT nextval('public."lich_dang_ky_MaDangKy_seq"'::regclass);


--
-- Name: lo_hang MaLoHang; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang ALTER COLUMN "MaLoHang" SET DEFAULT nextval('public."lo_hang_MaLoHang_seq"'::regclass);


--
-- Name: lo_hang_da_loai MaLoai; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang_da_loai ALTER COLUMN "MaLoai" SET DEFAULT nextval('public."lo_hang_da_loai_MaLoai_seq"'::regclass);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: nha_cung_cap MaNhaCungCap; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.nha_cung_cap ALTER COLUMN "MaNhaCungCap" SET DEFAULT nextval('public."nha_cung_cap_MaNhaCungCap_seq"'::regclass);


--
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- Name: phan_cong MaPhanCong; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phan_cong ALTER COLUMN "MaPhanCong" SET DEFAULT nextval('public."phan_cong_MaPhanCong_seq"'::regclass);


--
-- Name: quyen MaQuyen; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.quyen ALTER COLUMN "MaQuyen" SET DEFAULT nextval('public."quyen_MaQuyen_seq"'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: san_pham MaSanPham; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.san_pham ALTER COLUMN "MaSanPham" SET DEFAULT nextval('public."san_pham_MaSanPham_seq"'::regclass);


--
-- Name: tai__khoan MaTaiKhoan; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai__khoan ALTER COLUMN "MaTaiKhoan" SET DEFAULT nextval('public."tai__khoan_MaTaiKhoan_seq"'::regclass);


--
-- Name: tai_khoan_vai_tro id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai_khoan_vai_tro ALTER COLUMN id SET DEFAULT nextval('public.tai_khoan_vai_tro_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: vai_tro MaVaiTro; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vai_tro ALTER COLUMN "MaVaiTro" SET DEFAULT nextval('public."vai_tro_MaVaiTro_seq"'::regclass);


--
-- Data for Name: ca_lam_viec; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.ca_lam_viec ("MaCa", "TenCa", "GioBatDau", "GioKetThuc", created_at, updated_at) FROM stdin;
1	Ca sáng	06:00:00	14:00:00	2026-11-05 09:56:59	2026-11-05 09:56:59
2	Ca chiều	14:00:00	22:00:00	2026-11-05 09:56:59	2026-11-05 09:56:59
3	Ca tối	22:00:00	06:00:00	2026-11-05 09:56:59	2026-11-05 09:56:59
\.


--
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.cache (key, value, expiration) FROM stdin;
laravel-cache-captcha:e716454373d0598a5ed68b4a9601e72f	s:64:"5a7621fa4b1285c9129b4e7fa31e149040af72e439fac85402864ab9b85740ef";	1795150548
laravel-cache-captcha:c06298d36bf39df8944ddf93fb53e593	s:64:"152ada451e9727dc864303b864bdc301744b7f7f2c15a07fac56e6aea1817905";	1795148219
laravel-cache-captcha:351cc07ee37d00041e4cc44c836dd36c	s:64:"48fd7b8c76a39018685524ccbf84e5c5259cfe2b3c954ddb9bc152beffe20398";	1795443235
laravel-cache-captcha:7ed10c0fa72c7e68159e26e7e3c03048	s:64:"5a91c08f2cf47be25676057312fec6f36193f43acac48ef1ecb526e622bc7a27";	1795443438
laravel-cache-captcha:fd59737cb9c204e216b220895f9283f6	s:64:"de03b8bfc9f3ed259f5c32d9b22952f59695751e423104324881d27a691d0470";	1795443452
laravel-cache-b7ad7f2b04bd98f199a2b8c016e37e66c831b866:timer	i:1796220054;	1796220054
laravel-cache-b7ad7f2b04bd98f199a2b8c016e37e66c831b866	i:1;	1796220054
\.


--
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- Data for Name: cap_nhat_ton_kho; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.cap_nhat_ton_kho ("MaCapNhat", "ThoiGianCapNhat", "SoLuongMoi", "SoLuongHienTai", "LyDoCapNhat", "MaTaiKhoan", "MaSanPham", created_at, updated_at) FROM stdin;
51	2026-11-25 09:54:40	200	0	Nhận hàng - phiếu nhập PN12 (lô STT-003)	1	5	2026-11-25 09:54:40	2026-11-25 09:54:40
52	2026-11-25 09:54:40	600	0	Nhận hàng - phiếu nhập PN12 (lô NKT-002)	1	8	2026-11-25 09:54:40	2026-11-25 09:54:40
53	2026-11-25 09:54:40	300	4	Nhận hàng - phiếu nhập PN12 (lô KCS-002)	1	9	2026-11-25 09:54:40	2026-11-25 09:54:40
57	2026-11-27 11:56:27	100	0	Nhận hàng - phiếu nhập PN13 (lô BMS-001)	2	14	2026-11-27 11:56:27	2026-11-27 11:56:27
58	2026-11-27 22:10:59	50	0	Nhận hàng - phiếu nhập PN17 (lô NHK-001)	2	25	2026-11-27 22:10:59	2026-11-27 22:10:59
59	2026-11-27 22:10:59	50	0	Nhận hàng - phiếu nhập PN17 (lô DXC-001)	2	26	2026-11-27 22:10:59	2026-11-27 22:10:59
71	2026-11-27 22:24:01	99	100	Bán hàng - hóa đơn #21 [BMS-001×1]	2	14	2026-11-27 22:24:01	2026-11-27 22:24:01
75	2026-11-28 00:19:06	98	99	Bán hàng - hóa đơn #23 [BMQ-001×1]	2	21	2026-11-28 00:19:06	2026-11-28 00:19:06
77	2026-11-30 20:46:28	0	50	Bán hàng - hóa đơn #24 [BBN-001×50]	1	15	2026-11-30 20:46:28	2026-11-30 20:46:28
81	2026-11-30 20:55:55	48	49	Bán hàng - hóa đơn #27 [BBN-002×1]	1	15	2026-11-30 20:55:55	2026-11-30 20:55:55
85	2026-11-30 21:08:35	100	0	Nhận hàng - phiếu nhập PN21 (lô BBP-002)	1	20	2026-11-30 21:08:35	2026-11-30 21:08:35
89	2026-11-30 22:03:11	200	100	Hoàn kho - hủy hóa đơn #29: Quá hạn thanh toán (tự động hủy sau 1 giờ)	1	20	2026-11-30 22:03:11	2026-11-30 22:03:11
90	2026-12-02 09:58:02	0	49	Hết hạn - tự động loại lô BBN-002	\N	15	2026-12-02 09:58:02	2026-12-02 09:58:02
94	2026-12-02 10:30:18	247	248	Bán hàng - hóa đơn #33 [BQC-001×1]	3	7	2026-12-02 10:30:18	2026-12-02 10:30:18
98	2026-12-02 11:37:22	49	48	Nhận hàng - phiếu nhập PN27 (lô CHB-002)	1	18	2026-12-02 11:37:22	2026-12-02 11:37:22
99	2026-12-02 11:37:22	99	96	Nhận hàng - phiếu nhập PN27 (lô BMQ-002)	1	21	2026-12-02 11:37:22	2026-12-02 11:37:22
101	2026-12-03 10:21:30	142	145	Hết hạn - tự động loại lô PTN-001	\N	11	2026-12-03 10:21:30	2026-12-03 10:21:30
54	2026-11-25 10:11:48	1000	0	Nhận hàng - phiếu nhập PN11 (lô MTH-003)	1	2	2026-11-25 10:11:48	2026-11-25 10:11:48
55	2026-11-25 10:11:48	400	0	Nhận hàng - phiếu nhập PN11 (lô TXK-002)	1	6	2026-11-25 10:11:48	2026-11-25 10:11:48
60	2026-11-27 22:13:53	50	0	Nhận hàng - phiếu nhập PN16 (lô MDP-001)	3	23	2026-11-27 22:13:53	2026-11-27 22:13:53
61	2026-11-27 22:13:53	60	0	Nhận hàng - phiếu nhập PN16 (lô MTS-001)	3	24	2026-11-27 22:13:53	2026-11-27 22:13:53
72	2026-11-27 22:34:26	48	50	Bán hàng - hóa đơn #22 [CHB-001×2]	2	18	2026-11-27 22:34:26	2026-11-27 22:34:26
76	2026-11-28 00:20:02	97	98	Kiểm kho	1	21	2026-11-28 00:20:02	2026-11-28 00:20:02
78	2026-11-30 20:46:44	96	97	Bán hàng - hóa đơn #25 [BMQ-001×1]	1	21	2026-11-30 20:46:44	2026-11-30 20:46:44
82	2026-11-30 20:56:33	0	100	Bán hàng - hóa đơn #28 [CNO-001×100]	1	13	2026-11-30 20:56:33	2026-11-30 20:56:33
86	2026-11-30 21:18:01	0	99	Bán hàng - hóa đơn #30 [BMS-001×99]	1	14	2026-11-30 21:18:01	2026-11-30 21:18:01
91	2026-12-02 10:24:08	3	93	Bán hàng - hóa đơn #31 [BQC-001×90]	3	7	2026-12-02 10:24:08	2026-12-02 10:24:08
95	2026-12-02 10:39:49	50	0	Nhận hàng - phiếu nhập PN24 (lô BBN-003)	1	15	2026-12-02 10:39:49	2026-12-02 10:39:49
100	2026-12-02 11:38:47	49	0	Nhận hàng - phiếu nhập PN25 (lô BBN-004)	1	15	2026-12-02 11:38:47	2026-12-02 11:38:47
56	2026-11-25 12:07:29	590	600	Bán hàng - hóa đơn #20 [NKT-002×10]	1	8	2026-11-25 12:07:29	2026-11-25 12:07:29
62	2026-11-27 22:14:16	50	0	Nhận hàng - phiếu nhập PN15 (lô GTS-001)	3	22	2026-11-27 22:14:16	2026-11-27 22:14:16
73	2026-11-27 22:59:30	99	100	Hàng hỏng	2	21	2026-11-27 22:59:30	2026-11-27 22:59:30
79	2026-11-30 20:47:49	50	0	Nhận hàng - phiếu nhập PN18 (lô BBN-002)	1	15	2026-11-30 20:47:49	2026-11-30 20:47:49
83	2026-11-30 21:00:43	100	0	Nhận hàng - phiếu nhập PN20 (lô CNO-002)	1	13	2026-11-30 21:00:43	2026-11-30 21:00:43
87	2026-11-30 21:36:37	100	0	Nhận hàng - phiếu nhập PN22 (lô BMS-002)	1	14	2026-11-30 21:36:37	2026-11-30 21:36:37
92	2026-12-02 10:26:21	250	3	Nhận hàng - phiếu nhập PN23 (lô BQC-002)	3	7	2026-12-02 10:26:21	2026-12-02 10:26:21
96	2026-12-02 10:42:00	0	50	Bán hàng - hóa đơn #34 [BBN-003×50]	1	15	2026-12-02 10:42:00	2026-12-02 10:42:00
1	2026-11-04 12:04:09	0	150	Hàng hỏng	1	1	2026-11-04 12:04:09	2026-11-04 12:04:09
2	2026-11-04 21:15:55	299	300	Hàng hỏng	1	2	2026-11-04 21:15:55	2026-11-04 21:15:55
3	2026-11-04 21:34:17	298	299	Kiểm kho	1	2	2026-11-04 21:34:17	2026-11-04 21:34:17
4	2026-11-05 09:36:12	499	500	Bán hàng - hóa đơn #2	1	1	2026-11-05 09:36:12	2026-11-05 09:36:12
5	2026-11-05 09:36:12	119	120	Bán hàng - hóa đơn #2	1	3	2026-11-05 09:36:12	2026-11-05 09:36:12
6	2026-11-05 11:23:02	148	150	Bán hàng - hóa đơn #3	1	1	2026-11-05 11:23:02	2026-11-05 11:23:02
7	2026-11-09 10:34:35	0	300	Kiểm kho	1	2	2026-11-09 10:34:35	2026-11-09 10:34:35
8	2026-11-09 10:36:01	1000	0	Nhận hàng - phiếu nhập #2	1	2	2026-11-09 10:36:01	2026-11-09 10:36:01
9	2026-11-09 10:57:36	110	120	Kiểm kho	3	3	2026-11-09 10:57:36	2026-11-09 10:57:36
10	2026-11-13 10:01:23	208	210	Bán hàng - hóa đơn #4	1	6	2026-11-13 10:01:23	2026-11-13 10:01:23
11	2026-11-13 10:01:23	94	95	Bán hàng - hóa đơn #4	1	7	2026-11-13 10:01:23	2026-11-13 10:01:23
12	2026-11-14 20:45:47	0	148	Hàng hết hạn (lô NNC-001)	1	1	2026-11-14 20:45:47	2026-11-14 20:45:47
13	2026-11-14 20:46:29	500	0	Nhận hàng - phiếu nhập #3 (lô NNC-002)	1	1	2026-11-14 20:46:29	2026-11-14 20:46:29
14	2026-11-14 20:47:09	10	500	Kiểm kho	1	1	2026-11-14 20:47:09	2026-11-14 20:47:09
15	2026-11-14 20:47:41	500	10	Nhận hàng - phiếu nhập #4 (lô NNC-003)	1	1	2026-11-14 20:47:41	2026-11-14 20:47:41
16	2026-11-14 20:48:24	499	500	Bán hàng - hóa đơn #5 [NNC-002×1]	1	1	2026-11-14 20:48:24	2026-11-14 20:48:24
17	2026-11-15 10:42:15	109	110	Giữ hàng cho hóa đơn #6 [BSK-001×1]	1	3	2026-11-15 10:42:15	2026-11-15 10:42:15
18	2026-11-15 10:52:38	60	65	Giữ hàng cho hóa đơn #7 [PTN-001×5]	1	11	2026-11-15 10:52:38	2026-11-15 10:52:38
19	2026-11-15 11:01:54	0	1000	Kiểm kho	1	2	2026-11-15 11:01:54	2026-11-15 11:01:54
20	2026-11-15 11:02:05	10	80	Điều chỉnh số liệu	1	5	2026-11-15 11:02:05	2026-11-15 11:02:05
21	2026-11-15 11:03:14	1000	0	Nhận hàng - phiếu nhập #5 (lô MTH-002)	1	2	2026-11-15 11:03:14	2026-11-15 11:03:14
22	2026-11-15 11:03:26	200	10	Nhận hàng - phiếu nhập #6 (lô STT-002)	1	5	2026-11-15 11:03:26	2026-11-15 11:03:26
23	2026-11-15 16:09:38	110	109	Hoàn kho - hủy hóa đơn #6: Quá hạn thanh toán (tự động hủy sau 1 giờ)	1	3	2026-11-15 16:09:38	2026-11-15 16:09:38
24	2026-11-15 16:09:38	65	60	Hoàn kho - hủy hóa đơn #7: Quá hạn thanh toán (tự động hủy sau 1 giờ)	1	11	2026-11-15 16:09:38	2026-11-15 16:09:38
25	2026-11-18 21:49:04	60	65	Bán hàng - hóa đơn #8 [PTN-001×5]	1	11	2026-11-18 21:49:04	2026-11-18 21:49:04
26	2026-11-18 21:55:09	999	1000	Bán hàng - hóa đơn #9 [MTH-002×1]	1	2	2026-11-18 21:55:09	2026-11-18 21:55:09
27	2026-11-18 21:55:09	199	200	Bán hàng - hóa đơn #9 [STT-001×1]	1	5	2026-11-18 21:55:09	2026-11-18 21:55:09
28	2026-11-18 21:55:09	129	130	Bán hàng - hóa đơn #9 [KCS-001×1]	1	9	2026-11-18 21:55:09	2026-11-18 21:55:09
29	2026-11-18 21:55:09	59	60	Bán hàng - hóa đơn #9 [PTN-001×1]	1	11	2026-11-18 21:55:09	2026-11-18 21:55:09
30	2026-11-19 22:05:33	93	94	Bán hàng - hóa đơn #10 [BQC-001×1]	1	7	2026-11-19 22:05:33	2026-11-19 22:05:33
31	2026-11-23 22:14:13	5	59	Điều chỉnh số liệu	1	11	2026-11-23 22:14:13	2026-11-23 22:14:13
32	2026-11-23 22:22:26	150	5	Nhận hàng - phiếu nhập #8 (lô PTN-002)	1	11	2026-11-23 22:22:26	2026-11-23 22:22:26
33	2026-11-23 22:30:02	147	150	Bán hàng - hóa đơn #11 [PTN-002×3]	3	11	2026-11-23 22:30:02	2026-11-23 22:30:02
34	2026-11-23 22:35:16	145	147	Bán hàng - hóa đơn #12 [PTN-001×2]	3	11	2026-11-23 22:35:16	2026-11-23 22:35:16
35	2026-11-24 09:35:55	198	199	Bán hàng - hóa đơn #13 [STT-002×1]	3	5	2026-11-24 09:35:55	2026-11-24 09:35:55
41	2026-11-24 10:03:17	189	198	Hết hạn - tự động loại lô STT-001	\N	5	2026-11-24 10:03:17	2026-11-24 10:03:17
42	2026-11-24 21:37:46	5	110	Bán hàng - hóa đơn #14 [BSK-001×105]	2	3	2026-11-24 21:37:46	2026-11-24 21:37:46
43	2026-11-24 21:46:27	300	5	Nhận hàng - phiếu nhập PN09 (lô BSK-002)	1	3	2026-11-24 21:46:27	2026-11-24 21:46:27
44	2026-11-24 21:49:24	10	499	Điều chỉnh số liệu	3	1	2026-11-24 21:49:24	2026-11-24 21:49:24
45	2026-11-24 21:56:23	500	10	Nhận hàng - phiếu nhập PN10 (lô NNC-004)	3	1	2026-11-24 21:56:23	2026-11-24 21:56:23
46	2026-11-24 22:00:24	0	208	Bán hàng - hóa đơn #15 [TXK-001×208]	3	6	2026-11-24 22:00:24	2026-11-24 22:00:24
47	2026-11-24 22:01:07	0	400	Bán hàng - hóa đơn #16 [NKT-001×400]	3	8	2026-11-24 22:01:07	2026-11-24 22:01:07
48	2026-11-24 22:01:21	0	999	Bán hàng - hóa đơn #17 [MTH-002×999]	3	2	2026-11-24 22:01:21	2026-11-24 22:01:21
49	2026-11-24 22:01:35	0	189	Bán hàng - hóa đơn #18 [STT-002×189]	3	5	2026-11-24 22:01:35	2026-11-24 22:01:35
50	2026-11-24 22:02:21	4	129	Bán hàng - hóa đơn #19 [KCS-001×125]	3	9	2026-11-24 22:02:21	2026-11-24 22:02:21
63	2026-11-27 22:15:06	100	0	Nhận hàng - phiếu nhập PN14 (lô CNO-001)	3	13	2026-11-27 22:15:06	2026-11-27 22:15:06
64	2026-11-27 22:15:06	50	0	Nhận hàng - phiếu nhập PN14 (lô BBN-001)	3	15	2026-11-27 22:15:06	2026-11-27 22:15:06
65	2026-11-27 22:15:06	100	0	Nhận hàng - phiếu nhập PN14 (lô GVC-001)	3	16	2026-11-27 22:15:06	2026-11-27 22:15:06
66	2026-11-27 22:15:06	50	0	Nhận hàng - phiếu nhập PN14 (lô TCS-001)	3	17	2026-11-27 22:15:06	2026-11-27 22:15:06
67	2026-11-27 22:15:06	50	0	Nhận hàng - phiếu nhập PN14 (lô CHB-001)	3	18	2026-11-27 22:15:06	2026-11-27 22:15:06
68	2026-11-27 22:15:06	100	0	Nhận hàng - phiếu nhập PN14 (lô KCT-001)	3	19	2026-11-27 22:15:06	2026-11-27 22:15:06
69	2026-11-27 22:15:06	100	0	Nhận hàng - phiếu nhập PN14 (lô BBP-001)	3	20	2026-11-27 22:15:06	2026-11-27 22:15:06
70	2026-11-27 22:15:06	100	0	Nhận hàng - phiếu nhập PN14 (lô BMQ-001)	3	21	2026-11-27 22:15:06	2026-11-27 22:15:06
80	2026-11-30 20:52:46	49	50	Giữ hàng cho hóa đơn #26 [BBN-002×1]	1	15	2026-11-30 20:52:46	2026-11-30 20:52:46
84	2026-11-30 21:02:36	0	100	Giữ hàng cho hóa đơn #29 [BBP-001×100]	1	20	2026-11-30 21:02:36	2026-11-30 21:02:36
88	2026-11-30 21:53:10	49	48	Hoàn kho - hủy hóa đơn #26: Quá hạn thanh toán (tự động hủy sau 1 giờ)	1	15	2026-11-30 21:53:10	2026-11-30 21:53:10
93	2026-12-02 10:29:28	248	250	Bán hàng - hóa đơn #32 [BQC-001×2]	1	7	2026-12-02 10:29:28	2026-12-02 10:29:28
97	2026-12-02 11:35:30	596	590	Nhận hàng - phiếu nhập PN26 (lô NKT-003)	1	8	2026-12-02 11:35:30	2026-12-02 11:35:30
\.


--
-- Data for Name: chi_tiet_hoa_don; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.chi_tiet_hoa_don ("MaChiTietHoaDon", "TenSanPham", "SoLuong", "ThanhTien", "MaHoaDon", "MaSanPham", created_at, updated_at, "GiaVon") FROM stdin;
25	Nước khoáng thiên nhiên Lavie 500ml	10	60000.00	20	8	2026-11-25 12:07:29	2026-11-25 12:07:29	4000.00
26	Bánh mì Sandwich Thịt nguội	1	20000.00	21	14	2026-11-27 22:23:57	2026-11-27 22:23:57	10000.00
28	Bánh mì que pate	1	15000.00	23	21	2026-11-28 00:19:06	2026-11-28 00:19:06	5000.00
29	Bánh bao nhân Thịt Trứng Cút	50	1250000.00	24	15	2026-11-30 20:46:28	2026-11-30 20:46:28	10000.00
31	Bánh bao nhân Thịt Trứng Cút	1	25000.00	26	15	2026-11-30 20:52:45	2026-11-30 20:52:45	10000.00
33	Cơm nắm Onigiri Cá Hồi Mayo	100	2000000.00	28	13	2026-11-30 20:56:33	2026-11-30 20:56:33	10000.00
35	Bánh mì Sandwich Thịt nguội	99	1980000.00	30	14	2026-11-30 21:18:01	2026-11-30 21:18:01	10000.00
36	Bánh quy Cosy nhân kem bơ	90	1980000.00	31	7	2026-12-02 10:24:05	2026-12-02 10:24:05	18000.00
38	Bánh quy Cosy nhân kem bơ	1	22000.00	33	7	2026-12-02 10:30:15	2026-12-02 10:30:15	18000.00
2	Nước ngọt Coca Cola 330ml	1	10000.00	2	1	2026-11-05 09:36:05	2026-11-05 09:36:05	8000.00
3	Bánh snack khoai tây Oishi	1	6000.00	2	3	2026-11-05 09:36:08	2026-11-05 09:36:08	5000.00
4	Nước ngọt Coca Cola 330ml	2	20000.00	3	1	2026-11-05 11:22:59	2026-11-05 11:22:59	8000.00
5	Bánh quy Cosy nhân kem bơ	1	22000.00	4	7	2026-11-13 10:01:17	2026-11-13 10:01:17	18000.00
6	Trà xanh không độ chai 455ml	2	20000.00	4	6	2026-11-13 10:01:20	2026-11-13 10:01:20	7500.00
7	Nước ngọt Coca Cola 330ml	1	10000.00	5	1	2026-11-14 20:48:24	2026-11-14 20:48:24	8000.00
8	Bánh snack khoai tây Oishi	1	6000.00	6	3	2026-11-15 10:42:15	2026-11-15 10:42:15	5000.00
9	Pin tiểu năng lượng cao Alkaline Maxell AA	5	90000.00	7	11	2026-11-15 10:52:38	2026-11-15 10:52:38	13000.00
10	Pin tiểu năng lượng cao Alkaline Maxell AA	5	90000.00	8	11	2026-11-18 21:49:04	2026-11-18 21:49:04	13000.00
11	Kẹo cao su Lotte Xylitol bạc hà	1	25000.00	9	9	2026-11-18 21:53:48	2026-11-18 21:53:48	20000.00
12	Mì tôm Hảo Hảo chua cay	1	4500.00	9	2	2026-11-18 21:53:48	2026-11-18 21:53:48	3000.00
13	Sữa tươi tiệt trùng Vinamilk 1L	1	32000.00	9	5	2026-11-18 21:53:48	2026-11-18 21:53:48	27000.00
14	Pin tiểu năng lượng cao Alkaline Maxell AA	1	18000.00	9	11	2026-11-18 21:53:48	2026-11-18 21:53:48	13000.00
15	Bánh quy Cosy nhân kem bơ	1	22000.00	10	7	2026-11-19 22:05:30	2026-11-19 22:05:30	18000.00
16	Pin tiểu năng lượng cao Alkaline Maxell AA	3	54000.00	11	11	2026-11-23 22:30:02	2026-11-23 22:30:02	13000.00
17	Pin tiểu năng lượng cao Alkaline Maxell AA	2	36000.00	12	11	2026-11-23 22:35:16	2026-11-23 22:35:16	13000.00
19	Bánh snack khoai tây Oishi	105	630000.00	14	3	2026-11-24 21:37:45	2026-11-24 21:37:45	5000.00
18	Sữa tươi tiệt trùng Vinamilk 1L	1	32000.00	13	5	2026-11-24 09:35:45	2026-11-24 09:35:45	27000.00
20	Trà xanh không độ chai 455ml	208	2080000.00	15	6	2026-11-24 22:00:24	2026-11-24 22:00:24	7500.00
21	Nước khoáng thiên nhiên Lavie 500ml	400	2400000.00	16	8	2026-11-24 22:01:06	2026-11-24 22:01:06	4000.00
22	Mì tôm Hảo Hảo chua cay	999	4495500.00	17	2	2026-11-24 22:01:21	2026-11-24 22:01:21	3000.00
23	Sữa tươi tiệt trùng Vinamilk 1L	189	6048000.00	18	5	2026-11-24 22:01:35	2026-11-24 22:01:35	27000.00
24	Kẹo cao su Lotte Xylitol bạc hà	125	3125000.00	19	9	2026-11-24 22:02:21	2026-11-24 22:02:21	20000.00
27	Cơm hộp Bento Gà Teriyaki	2	120000.00	22	18	2026-11-27 22:34:26	2026-11-27 22:34:26	30000.00
30	Bánh mì que pate	1	15000.00	25	21	2026-11-30 20:46:44	2026-11-30 20:46:44	5000.00
32	Bánh bao nhân Thịt Trứng Cút	1	25000.00	27	15	2026-11-30 20:55:55	2026-11-30 20:55:55	10000.00
34	Burger bò phô mai	100	3500000.00	29	20	2026-11-30 21:02:36	2026-11-30 21:02:36	20000.00
37	Bánh quy Cosy nhân kem bơ	2	44000.00	32	7	2026-12-02 10:29:25	2026-12-02 10:29:25	18000.00
39	Bánh bao nhân Thịt Trứng Cút	50	1250000.00	34	15	2026-12-02 10:42:00	2026-12-02 10:42:00	10000.00
\.


--
-- Data for Name: chi_tiet_phieu_nhap; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.chi_tiet_phieu_nhap ("MaChiTietPhieuNhap", "TenSanPham", "SoLuong", "DonGia", "TongGia", ngay_san_xuat, "MaPhieuNhap", "MaSanPham", created_at, updated_at, "SoLuongDat") FROM stdin;
16	Bánh mì Sandwich Thịt nguội	100	10000.00	1000000.00	\N	PN13	14	2026-11-27 11:54:53	2026-11-27 11:54:53	\N
17	Gà viên chiên giòn	100	30000.00	3000000.00	\N	PN14	16	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
18	Cơm hộp Bento Gà Teriyaki	50	30000.00	1500000.00	\N	PN14	18	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
19	Burger bò phô mai	100	20000.00	2000000.00	\N	PN14	20	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
20	Bánh bao nhân Thịt Trứng Cút	50	10000.00	500000.00	\N	PN14	15	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
21	Thanh cua Surimi ăn liền	50	7000.00	350000.00	\N	PN14	17	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
22	Kimbap cuộn truyền thống	100	7000.00	700000.00	\N	PN14	19	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
23	Cơm nắm Onigiri Cá Hồi Mayo	100	10000.00	1000000.00	\N	PN14	13	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
24	Bánh mì que pate	100	5000.00	500000.00	\N	PN14	21	2026-11-27 22:08:47	2026-11-27 22:08:47	\N
25	Gạo thơm ST25	50	20000.00	1000000.00	\N	PN15	22	2026-11-27 22:08:51	2026-11-27 22:08:51	\N
26	Mì trứng sợi nhỏ cao cấp 500g	60	22000.00	1320000.00	\N	PN16	24	2026-11-27 22:08:54	2026-11-27 22:08:54	\N
27	Miến dong Phia Đén (Gói 200g)	50	17000.00	850000.00	\N	PN16	23	2026-11-27 22:08:54	2026-11-27 22:08:54	\N
28	Đậu xanh cà vỏ 500g	50	20000.00	1000000.00	\N	PN17	26	2026-11-27 22:08:58	2026-11-27 22:08:58	\N
29	Nấm hương khô 100g	50	20000.00	1000000.00	\N	PN17	25	2026-11-27 22:08:58	2026-11-27 22:08:58	\N
30	Bánh bao nhân Thịt Trứng Cút	50	10000.00	500000.00	\N	PN18	15	2026-11-30 20:47:11	2026-11-30 20:47:11	\N
1	Nước ngọt Coca Cola 330ml	500	8000.00	4000000.00	2026-11-01	PN01	1	2026-11-04 12:04:46	2026-11-04 12:04:46	\N
2	Mì tôm Hảo Hảo chua cay	1000	3000.00	3000000.00	2026-11-03	PN02	2	2026-11-09 10:35:02	2026-11-09 10:35:02	\N
3	Nước ngọt Coca Cola 330ml	500	8000.00	4000000.00	\N	PN03	1	2026-11-14 20:46:00	2026-11-14 20:46:00	\N
4	Nước ngọt Coca Cola 330ml	490	8000.00	3920000.00	\N	PN04	1	2026-11-14 20:47:20	2026-11-14 20:47:20	\N
5	Mì tôm Hảo Hảo chua cay	1000	3000.00	3000000.00	\N	PN05	2	2026-11-15 11:02:23	2026-11-15 11:02:23	\N
6	Sữa tươi tiệt trùng Vinamilk 1L	190	27000.00	5130000.00	\N	PN06	5	2026-11-15 11:02:23	2026-11-15 11:02:23	\N
7	Pin tiểu năng lượng cao Alkaline Maxell AA	145	13000.00	1885000.00	\N	PN07	11	2026-11-23 22:14:37	2026-11-23 22:14:37	\N
8	Pin tiểu năng lượng cao Alkaline Maxell AA	145	13000.00	1885000.00	\N	PN08	11	2026-11-23 22:21:47	2026-11-23 22:21:47	\N
9	Bánh snack khoai tây Oishi	295	5000.00	1475000.00	\N	PN09	3	2026-11-24 21:42:43	2026-11-24 21:42:43	\N
10	Nước ngọt Coca Cola 330ml	490	8000.00	3920000.00	\N	PN10	1	2026-11-24 21:50:39	2026-11-24 21:50:39	\N
11	Trà xanh không độ chai 455ml	400	7500.00	3000000.00	\N	PN11	6	2026-11-24 22:39:10	2026-11-24 22:39:10	\N
12	Mì tôm Hảo Hảo chua cay	1000	3000.00	3000000.00	\N	PN11	2	2026-11-24 22:39:10	2026-11-24 22:39:10	\N
13	Nước khoáng thiên nhiên Lavie 500ml	600	4000.00	2400000.00	\N	PN12	8	2026-11-24 22:39:11	2026-11-24 22:39:11	\N
14	Sữa tươi tiệt trùng Vinamilk 1L	200	27000.00	5400000.00	\N	PN12	5	2026-11-24 22:39:11	2026-11-24 22:39:11	\N
15	Kẹo cao su Lotte Xylitol bạc hà	296	20000.00	5920000.00	\N	PN12	9	2026-11-24 22:39:11	2026-11-24 22:39:11	\N
31	Cơm nắm Onigiri Cá Hồi Mayo	100	10000.00	1000000.00	\N	PN19	13	2026-11-30 20:59:29	2026-11-30 20:59:29	\N
32	Cơm nắm Onigiri Cá Hồi Mayo	100	10000.00	1000000.00	\N	PN20	13	2026-11-30 20:59:53	2026-11-30 20:59:53	\N
33	Burger bò phô mai	100	20000.00	2000000.00	\N	PN21	20	2026-11-30 21:07:50	2026-11-30 21:07:50	\N
34	Bánh mì Sandwich Thịt nguội	100	10000.00	1000000.00	\N	PN22	14	2026-11-30 21:18:15	2026-11-30 21:18:15	\N
35	Bánh quy Cosy nhân kem bơ	247	18000.00	4446000.00	\N	PN23	7	2026-12-02 10:25:24	2026-12-02 10:25:24	\N
36	Bánh bao nhân Thịt Trứng Cút	50	10000.00	500000.00	\N	PN24	15	2026-12-02 10:37:27	2026-12-02 10:37:27	\N
38	Nước khoáng thiên nhiên Lavie 500ml	6	4000.00	24000.00	\N	PN26	8	2026-12-02 11:35:18	2026-12-02 11:35:30	10
39	Cơm hộp Bento Gà Teriyaki	1	30000.00	30000.00	\N	PN27	18	2026-12-02 11:35:45	2026-12-02 11:37:22	2
40	Bánh mì que pate	3	5000.00	15000.00	\N	PN27	21	2026-12-02 11:35:45	2026-12-02 11:37:22	3
37	Bánh bao nhân Thịt Trứng Cút	49	10000.00	490000.00	\N	PN25	15	2026-12-02 11:25:37	2026-12-02 11:38:46	50
\.


--
-- Data for Name: danh_muc; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.danh_muc ("MaDanhMuc", "TenDanhMuc", "MoTa", created_at, updated_at) FROM stdin;
1	Sữa & Sản phẩm từ sữa	\N	2026-11-13 20:55:22	2026-11-13 20:55:22
2	Đồ uống	\N	2026-11-13 20:55:22	2026-11-13 20:55:22
3	Đồ ăn vặt	\N	2026-11-13 20:55:22	2026-11-13 20:55:22
4	Thực phẩm nhanh	\N	2026-11-13 20:55:22	2026-11-13 20:55:22
5	Hàng gia dụng	\N	2026-11-13 20:55:22	2026-11-13 20:55:22
6	Thực phẩm khô	\N	2026-11-13 20:55:22	2026-11-13 20:55:22
\.


--
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- Data for Name: hoa_don; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.hoa_don ("MaHoaDon", "NgayLap", "TongTien", "MaGiaoDich", "TenGiaoDich", "TrangThaiHoaDon", "TienGiamGia", "MaTaiKhoan", "MaKhuyenMai", created_at, updated_at, "DaGiuHang", "HanThanhToan", "DaHuy", "LyDoHuy", "NgayThanhToan", "TongTienHang") FROM stdin;
20	2026-11-25 12:07:28	60000.00	\N	Tiền mặt	t	0.00	1	\N	2026-11-25 12:07:28	2026-11-25 12:07:29	f	\N	f	\N	2026-11-25 12:07:29	60000.00
21	2026-11-27 22:23:54	20000.00	\N	Tiền mặt	t	0.00	2	\N	2026-11-27 22:23:54	2026-11-27 22:24:01	f	\N	f	\N	2026-11-27 22:24:01	20000.00
23	2026-11-28 00:19:06	15000.00	\N	Tiền mặt	t	0.00	2	\N	2026-11-28 00:19:06	2026-11-28 00:19:06	f	\N	f	\N	2026-11-28 00:19:06	15000.00
24	2026-11-30 20:46:28	1062500.00	\N	Tiền mặt	t	187500.00	1	2	2026-11-30 20:46:28	2026-11-30 20:46:28	f	\N	f	\N	2026-11-30 20:46:28	1250000.00
28	2026-11-30 20:56:33	1700000.00	\N	Tiền mặt	t	300000.00	1	2	2026-11-30 20:56:33	2026-11-30 20:56:33	f	\N	f	\N	2026-11-30 20:56:33	2000000.00
30	2026-11-30 21:18:01	1683000.00	\N	Tiền mặt	t	297000.00	1	2	2026-11-30 21:18:01	2026-11-30 21:18:01	f	\N	f	\N	2026-11-30 21:18:01	1980000.00
26	2026-11-30 20:52:45	25000.00	\N	\N	f	0.00	1	\N	2026-11-30 20:52:45	2026-11-30 21:53:10	f	\N	t	Quá hạn thanh toán (tự động hủy sau 1 giờ)	\N	25000.00
31	2026-12-02 10:23:59	1980000.00	\N	Tiền mặt	t	0.00	3	\N	2026-12-02 10:23:59	2026-12-02 10:24:08	f	\N	f	\N	2026-12-02 10:24:08	1980000.00
33	2026-12-02 10:30:09	22000.00	\N	Tiền mặt	t	0.00	3	\N	2026-12-02 10:30:09	2026-12-02 10:30:18	f	\N	f	\N	2026-12-02 10:30:18	22000.00
22	2026-11-27 22:34:25	102000.00	\N	Tiền mặt	t	18000.00	2	2	2026-11-27 22:34:25	2026-11-27 22:34:26	f	\N	f	\N	2026-11-27 22:34:26	120000.00
25	2026-11-30 20:46:44	15000.00	\N	Tiền mặt	t	0.00	1	\N	2026-11-30 20:46:44	2026-11-30 20:46:44	f	\N	f	\N	2026-11-30 20:46:44	15000.00
27	2026-11-30 20:55:54	25000.00	\N	Tiền mặt	t	0.00	1	\N	2026-11-30 20:55:54	2026-11-30 20:55:55	f	\N	f	\N	2026-11-30 20:55:55	25000.00
6	2026-11-15 10:42:15	5400.00	\N	\N	f	600.00	1	1	2026-11-15 10:42:15	2026-11-15 16:09:38	f	\N	t	Quá hạn thanh toán (tự động hủy sau 1 giờ)	\N	6000.00
7	2026-11-15 10:52:38	90000.00	\N	\N	f	0.00	1	\N	2026-11-15 10:52:38	2026-11-15 16:09:38	f	\N	t	Quá hạn thanh toán (tự động hủy sau 1 giờ)	\N	90000.00
18	2026-11-24 22:01:35	5443200.00	\N	Tiền mặt	t	604800.00	3	1	2026-11-24 22:01:35	2026-11-24 22:01:35	f	\N	f	\N	2026-11-24 22:01:35	6048000.00
19	2026-11-24 22:02:20	2812500.00	\N	Tiền mặt	t	312500.00	3	1	2026-11-24 22:02:20	2026-11-24 22:02:21	f	\N	f	\N	2026-11-24 22:02:21	3125000.00
2	2026-11-05 09:36:02	16000.00	\N	Tiền mặt	t	0.00	1	\N	2026-11-05 09:36:02	2026-11-11 09:04:38	f	\N	f	\N	2026-11-08 09:04:38	16000.00
3	2026-11-05 11:22:55	18000.00	\N	Tiền mặt	t	2000.00	1	1	2026-11-05 11:22:55	2026-11-11 09:04:47	f	\N	f	\N	2026-09-11 09:04:47	20000.00
4	2026-11-13 10:01:14	37800.00	\N	Tiền mặt	t	4200.00	1	1	2026-11-13 10:01:14	2026-11-13 10:01:23	f	\N	f	\N	2026-11-13 10:01:23	42000.00
5	2026-11-14 20:48:24	9000.00	\N	Tiền mặt	t	1000.00	1	1	2026-11-14 20:48:24	2026-11-14 20:48:24	f	\N	f	\N	2026-11-14 20:48:24	10000.00
8	2026-11-18 21:49:04	90000.00	\N	Tiền mặt	t	0.00	1	\N	2026-11-18 21:49:04	2026-11-18 21:49:04	f	\N	f	\N	2026-11-18 21:49:04	90000.00
9	2026-11-18 21:53:47	79500.00	\N	Chuyển khoản	t	0.00	1	\N	2026-11-18 21:53:47	2026-11-18 21:55:09	f	\N	f	\N	2026-11-18 21:55:09	79500.00
10	2026-11-19 22:05:30	22000.00	\N	Chuyển khoản	t	0.00	1	\N	2026-11-19 22:05:30	2026-11-19 22:05:33	f	\N	f	\N	2026-11-19 22:05:33	22000.00
11	2026-11-23 22:30:02	54000.00	\N	Tiền mặt	t	0.00	3	\N	2026-11-23 22:30:02	2026-11-23 22:30:02	f	\N	f	\N	2026-11-23 22:30:02	54000.00
12	2026-11-23 22:35:16	36000.00	\N	Tiền mặt	t	0.00	3	\N	2026-11-23 22:35:16	2026-11-23 22:35:16	f	\N	f	\N	2026-11-23 22:35:16	36000.00
13	2026-11-24 09:35:22	32000.00	\N	Tiền mặt	t	0.00	3	\N	2026-11-24 09:35:22	2026-11-24 09:35:55	f	\N	f	\N	2026-11-24 09:35:55	32000.00
14	2026-11-24 21:37:45	567000.00	\N	Tiền mặt	t	63000.00	2	1	2026-11-24 21:37:45	2026-11-24 21:37:46	f	\N	f	\N	2026-11-24 21:37:46	630000.00
15	2026-11-24 22:00:23	1872000.00	\N	Tiền mặt	t	208000.00	3	1	2026-11-24 22:00:23	2026-11-24 22:00:24	f	\N	f	\N	2026-11-24 22:00:24	2080000.00
16	2026-11-24 22:01:06	2160000.00	\N	Tiền mặt	t	240000.00	3	1	2026-11-24 22:01:06	2026-11-24 22:01:07	f	\N	f	\N	2026-11-24 22:01:07	2400000.00
17	2026-11-24 22:01:20	4045950.00	\N	Tiền mặt	t	449550.00	3	1	2026-11-24 22:01:20	2026-11-24 22:01:21	f	\N	f	\N	2026-11-24 22:01:21	4495500.00
29	2026-11-30 21:02:35	2975000.00	\N	\N	f	525000.00	1	2	2026-11-30 21:02:35	2026-11-30 22:03:11	f	\N	t	Quá hạn thanh toán (tự động hủy sau 1 giờ)	\N	3500000.00
32	2026-12-02 10:29:22	44000.00	\N	Tiền mặt	t	0.00	1	\N	2026-12-02 10:29:22	2026-12-02 10:29:28	f	\N	f	\N	2026-12-02 10:29:28	44000.00
34	2026-12-02 10:41:59	1250000.00	\N	Tiền mặt	t	0.00	1	\N	2026-12-02 10:41:59	2026-12-02 10:42:00	f	\N	f	\N	2026-12-02 10:42:00	1250000.00
\.


--
-- Data for Name: hoa_don_lo; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.hoa_don_lo ("MaHoaDonLo", "MaChiTietHoaDon", "MaLoHang", "SoLuong", created_at, updated_at) FROM stdin;
1	7	11	1	2026-11-14 20:48:24	2026-11-14 20:48:24
4	10	10	5	2026-11-18 21:49:04	2026-11-18 21:49:04
5	12	13	1	2026-11-18 21:55:09	2026-11-18 21:55:09
6	13	4	1	2026-11-18 21:55:09	2026-11-18 21:55:09
7	11	8	1	2026-11-18 21:55:09	2026-11-18 21:55:09
8	14	10	1	2026-11-18 21:55:09	2026-11-18 21:55:09
9	15	6	1	2026-11-19 22:05:33	2026-11-19 22:05:33
10	16	15	3	2026-11-23 22:30:02	2026-11-23 22:30:02
11	17	10	2	2026-11-23 22:35:16	2026-11-23 22:35:16
12	18	14	1	2026-11-24 09:35:55	2026-11-24 09:35:55
13	19	3	105	2026-11-24 21:37:46	2026-11-24 21:37:46
14	20	5	208	2026-11-24 22:00:24	2026-11-24 22:00:24
15	21	7	400	2026-11-24 22:01:07	2026-11-24 22:01:07
16	22	13	999	2026-11-24 22:01:21	2026-11-24 22:01:21
17	23	14	189	2026-11-24 22:01:35	2026-11-24 22:01:35
18	24	8	125	2026-11-24 22:02:21	2026-11-24 22:02:21
19	25	19	10	2026-11-25 12:07:29	2026-11-25 12:07:29
20	26	23	1	2026-11-27 22:24:01	2026-11-27 22:24:01
21	27	33	2	2026-11-27 22:34:26	2026-11-27 22:34:26
22	28	36	1	2026-11-28 00:19:06	2026-11-28 00:19:06
23	29	30	50	2026-11-30 20:46:28	2026-11-30 20:46:28
24	30	36	1	2026-11-30 20:46:44	2026-11-30 20:46:44
26	32	37	1	2026-11-30 20:55:55	2026-11-30 20:55:55
27	33	29	100	2026-11-30 20:56:33	2026-11-30 20:56:33
29	35	23	99	2026-11-30 21:18:01	2026-11-30 21:18:01
30	36	6	90	2026-12-02 10:24:08	2026-12-02 10:24:08
31	37	6	2	2026-12-02 10:29:28	2026-12-02 10:29:28
32	38	6	1	2026-12-02 10:30:18	2026-12-02 10:30:18
33	39	42	50	2026-12-02 10:42:00	2026-12-02 10:42:00
\.


--
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- Data for Name: khuyen_mai; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.khuyen_mai ("MaKhuyenMai", "TenChuongTrinh", "GiaTriGiam", "DieuKienApDung", "NgayBatDau", "NgayKetThuc", created_at, updated_at, "LoaiGiam", "GiamToiDa", "TrangThai") FROM stdin;
1	Khuyến mãi khai trương giảm 10%	10.00	200000.00	2026-10-30 00:00:00	2026-11-29 23:59:59	2026-11-04 12:01:48	2026-11-15 10:52:16	phan_tram	\N	t
2	Đại tiệc cuối tuần giảm 15%	15.00	100000.00	2026-11-25 00:00:00	2026-12-01 23:59:59	2026-11-04 12:01:48	2026-11-25 09:53:58	phan_tram	\N	t
\.


--
-- Data for Name: lich_dang_ky; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.lich_dang_ky ("MaDangKy", "NgayDangKy", "TrangThai", "MaTaiKhoan", "MaCa", created_at, updated_at) FROM stdin;
1	2026-11-13	1	3	1	2026-11-05 10:02:45	2026-11-05 10:02:45
2	2026-11-13	1	3	2	2026-11-05 10:02:45	2026-11-05 10:02:45
3	2026-11-14	1	3	2	2026-11-05 10:02:45	2026-11-05 10:02:45
4	2026-11-15	1	3	2	2026-11-05 10:02:45	2026-11-05 10:02:45
8	2026-11-29	1	1	1	2026-11-19 22:54:17	2026-11-19 22:54:17
9	2026-11-29	1	1	2	2026-11-19 22:54:17	2026-11-19 22:54:17
10	2026-11-29	1	1	3	2026-11-19 22:54:17	2026-11-19 22:54:17
11	2026-11-25	1	1	1	2026-11-19 22:54:17	2026-11-19 22:54:17
12	2026-11-26	1	1	2	2026-11-19 22:54:17	2026-11-19 22:54:17
13	2026-11-24	1	1	3	2026-11-19 22:54:17	2026-11-19 22:54:17
19	2026-11-23	1	4	1	2026-11-20 11:19:45	2026-11-20 11:19:45
20	2026-11-23	1	4	2	2026-11-20 11:19:45	2026-11-20 11:19:45
21	2026-11-23	1	4	3	2026-11-20 11:19:45	2026-11-20 11:19:45
22	2026-11-24	1	4	1	2026-11-20 11:19:45	2026-11-20 11:19:45
23	2026-11-24	1	4	2	2026-11-20 11:19:45	2026-11-20 11:19:45
24	2026-11-24	1	4	3	2026-11-20 11:19:45	2026-11-20 11:19:45
30	2026-11-25	1	3	2	2026-11-20 11:42:48	2026-11-20 11:42:48
31	2026-11-26	1	3	2	2026-11-20 11:42:48	2026-11-20 11:42:48
32	2026-11-23	1	3	2	2026-11-20 11:42:48	2026-11-20 11:42:48
33	2026-11-23	1	3	3	2026-11-20 11:42:48	2026-11-20 11:42:48
34	2026-11-23	1	3	1	2026-11-20 11:42:48	2026-11-20 11:42:48
35	2026-11-24	1	3	1	2026-11-20 11:42:48	2026-11-20 11:42:48
38	2026-11-30	1	2	1	2026-11-23 21:17:27	2026-11-23 21:17:27
39	2026-11-30	1	3	1	2026-11-23 21:50:07	2026-11-23 21:50:07
40	2026-12-01	1	3	1	2026-11-23 21:50:07	2026-11-23 21:50:07
41	2026-11-30	1	4	1	2026-11-23 21:51:15	2026-11-23 21:51:15
42	2026-12-01	1	4	1	2026-11-23 21:51:15	2026-11-23 21:51:15
\.


--
-- Data for Name: lo_hang; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.lo_hang ("MaLoHang", "MaLo", "MaSanPham", "MaPhieuNhap", "MaChiTietPhieuNhap", "NgayNhap", "HanSuDung", "SoLuongNhap", "SoLuongCon", "GhiChu", created_at, updated_at) FROM stdin;
18	STT-003	5	PN12	14	2026-11-25 09:54:40	2027-01-26	200	200	\N	2026-11-25 09:54:40	2026-11-25 09:54:40
20	KCS-002	9	PN12	15	2026-11-25 09:54:40	2027-02-03	296	296	\N	2026-11-25 09:54:40	2026-11-25 09:54:40
21	MTH-003	2	PN11	12	2026-11-25 10:11:48	2027-01-27	1000	1000	\N	2026-11-25 10:11:48	2026-11-25 10:11:48
22	TXK-002	6	PN11	11	2026-11-25 10:11:48	2027-01-27	400	400	\N	2026-11-25 10:11:48	2026-11-25 10:11:48
19	NKT-002	8	PN12	13	2026-11-25 09:54:40	2027-01-27	600	590	\N	2026-11-25 09:54:40	2026-11-25 12:07:29
24	NHK-001	25	PN17	29	2026-11-27 22:10:59	2027-01-28	50	50	\N	2026-11-27 22:10:59	2026-11-27 22:10:59
25	DXC-001	26	PN17	28	2026-11-27 22:10:59	2027-02-26	50	50	\N	2026-11-27 22:10:59	2026-11-27 22:10:59
26	MDP-001	23	PN16	27	2026-11-27 22:13:53	2026-12-23	50	50	\N	2026-11-27 22:13:53	2026-11-27 22:13:53
27	MTS-001	24	PN16	26	2026-11-27 22:13:53	2026-12-17	60	60	\N	2026-11-27 22:13:53	2026-11-27 22:13:53
28	GTS-001	22	PN15	25	2026-11-27 22:14:16	2027-01-29	50	50	\N	2026-11-27 22:14:16	2026-11-27 22:14:16
31	GVC-001	16	PN14	17	2026-11-27 22:15:06	2027-01-28	100	100	\N	2026-11-27 22:15:06	2026-11-27 22:15:06
32	TCS-001	17	PN14	21	2026-11-27 22:15:06	2027-01-28	50	50	\N	2026-11-27 22:15:06	2026-11-27 22:15:06
34	KCT-001	19	PN14	22	2026-11-27 22:15:06	2026-12-24	100	100	\N	2026-11-27 22:15:06	2026-11-27 22:15:06
41	BQC-002	7	PN23	35	2026-12-02 10:26:21	2027-02-26	247	247	\N	2026-12-02 10:26:21	2026-12-02 10:26:21
33	CHB-001	18	PN14	18	2026-11-27 22:15:06	2026-12-31	50	48	\N	2026-11-27 22:15:06	2026-11-27 22:34:26
6	BQC-001	7	\N	\N	2026-11-14 10:17:31	2027-01-12	94	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-12-02 10:30:18
42	BBN-003	15	PN24	36	2026-12-02 10:39:49	2026-12-31	50	0	\N	2026-12-02 10:39:49	2026-12-02 10:42:00
30	BBN-001	15	PN14	20	2026-11-27 22:15:06	2026-12-11	50	0	\N	2026-11-27 22:15:06	2026-11-30 20:46:28
36	BMQ-001	21	PN14	24	2026-11-27 22:15:06	2026-12-12	100	96	\N	2026-11-27 22:15:06	2026-11-30 20:46:44
43	NKT-003	8	PN26	38	2026-12-02 11:35:30	2026-12-20	6	6	\N	2026-12-02 11:35:30	2026-12-02 11:35:30
44	CHB-002	18	PN27	39	2026-12-02 11:37:22	2026-12-20	1	1	\N	2026-12-02 11:37:22	2026-12-02 11:37:22
29	CNO-001	13	PN14	23	2026-11-27 22:15:06	2026-12-10	100	0	\N	2026-11-27 22:15:06	2026-11-30 20:56:33
9	XXA-001	10	\N	\N	2026-11-14 10:17:31	\N	110	110	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-14 10:17:31
1	NNC-001	1	\N	\N	2026-11-14 10:17:31	\N	148	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-14 20:45:47
2	MTH-001	2	\N	\N	2026-11-14 10:17:31	\N	1000	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-15 11:01:54
15	PTN-002	11	PN08	8	2026-11-23 22:22:26	2026-12-09	145	142	\N	2026-11-23 22:22:26	2026-11-23 22:30:02
4	STT-001	5	\N	\N	2026-11-14 10:17:31	2026-11-20	80	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-24 10:03:17
3	BSK-001	3	\N	\N	2026-11-14 10:17:31	2026-12-31	110	5	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-24 21:37:46
16	BSK-002	3	PN09	9	2026-11-24 21:46:27	2027-01-18	295	295	\N	2026-11-24 21:46:27	2026-11-24 21:46:27
11	NNC-002	1	PN03	3	2026-11-14 20:46:29	2026-12-18	500	0	\N	2026-11-14 20:46:29	2026-11-24 21:49:24
12	NNC-003	1	PN04	4	2026-11-14 20:47:41	2026-12-31	490	10	\N	2026-11-14 20:47:41	2026-11-24 21:49:24
17	NNC-004	1	PN10	10	2026-11-24 21:56:23	2027-01-28	490	490	\N	2026-11-24 21:56:23	2026-11-24 21:56:23
5	TXK-001	6	\N	\N	2026-11-14 10:17:31	2027-01-28	208	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-24 22:00:24
7	NKT-001	8	\N	\N	2026-11-14 10:17:31	\N	400	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-24 22:01:07
13	MTH-002	2	PN05	5	2026-11-15 11:03:14	2026-12-26	1000	0	\N	2026-11-15 11:03:14	2026-11-24 22:01:21
14	STT-002	5	PN06	6	2026-11-15 11:03:26	2026-12-25	190	0	\N	2026-11-15 11:03:26	2026-11-24 22:01:35
8	KCS-001	9	\N	\N	2026-11-14 10:17:31	\N	130	4	Tồn đầu kỳ	2026-11-14 10:17:31	2026-11-24 22:02:21
38	CNO-002	13	PN20	32	2026-11-30 21:00:43	2026-12-20	100	100	\N	2026-11-30 21:00:43	2026-11-30 21:02:17
45	BMQ-002	21	PN27	40	2026-12-02 11:37:22	2026-12-20	3	3	\N	2026-12-02 11:37:22	2026-12-02 11:37:22
39	BBP-002	20	PN21	33	2026-11-30 21:08:35	2026-12-31	100	100	\N	2026-11-30 21:08:35	2026-11-30 21:08:35
23	BMS-001	14	PN13	16	2026-11-27 11:56:27	2026-12-26	100	0	\N	2026-11-27 11:56:27	2026-11-30 21:18:01
40	BMS-002	14	PN22	34	2026-11-30 21:36:37	2027-01-09	100	100	\N	2026-11-30 21:36:37	2026-11-30 21:36:58
46	BBN-004	15	PN25	37	2026-12-02 11:38:47	2027-01-09	49	49	\N	2026-12-02 11:38:47	2026-12-02 11:38:47
35	BBP-001	20	PN14	19	2026-11-27 22:15:06	2027-01-29	100	100	\N	2026-11-27 22:15:06	2026-11-30 22:03:11
37	BBN-002	15	PN18	30	2026-11-30 20:47:49	2026-12-01	50	0	\N	2026-11-30 20:47:49	2026-12-02 09:58:02
10	PTN-001	11	\N	\N	2026-11-14 10:17:31	2026-12-02	65	0	Tồn đầu kỳ	2026-11-14 10:17:31	2026-12-03 10:21:30
\.


--
-- Data for Name: lo_hang_da_loai; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.lo_hang_da_loai ("MaLoai", "MaLoHang", "MaSanPham", "TenSanPham", "MaLo", "HanSuDung", "SoLuongLoai", "ThoiGianLoai", "MaTaiKhoan", "LyDo", created_at, updated_at) FROM stdin;
1	4	5	Sữa tươi tiệt trùng Vinamilk 1L	STT-001	2026-11-20	9	2026-11-24 10:03:17	\N	Hết hạn sử dụng	2026-11-24 10:03:17	2026-11-24 10:03:17
3	36	21	Bánh mì que pate	BMQ-001	2026-12-12	1	2026-11-28 00:20:02	1	Điều chỉnh tồn kho: Kiểm kho	2026-11-28 00:20:02	2026-11-28 00:20:02
4	37	15	Bánh bao nhân Thịt Trứng Cút	BBN-002	2026-12-01	49	2026-12-02 09:58:02	\N	Hết hạn sử dụng	2026-12-02 09:58:02	2026-12-02 09:58:02
5	10	11	Pin tiểu năng lượng cao Alkaline Maxell AA	PTN-001	2026-12-02	3	2026-12-03 10:21:30	\N	Hết hạn sử dụng	2026-12-03 10:21:30	2026-12-03 10:21:30
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_10_22_130752_create_personal_access_tokens_table	1
5	2026_10_22_133916_create_permission_tables	1
6	2026_10_24_134833_create_vai_tro_table	1
7	2026_10_24_135051_create_quyen_table	1
8	2026_10_24_135311_create_tai__khoan_table	1
9	2026_10_24_135923_create_tai_khoan_vai_tro_table	1
10	2026_10_24_140000_create_nha_cung_cap	1
11	2026_10_24_141309_san_pham	1
12	2026_10_24_142146_create_cap_nhat_ton_kho	1
13	2026_10_24_143450_create_phieu_nhap_table	1
14	2026_10_24_143857_create_chi_tiet_phieu_nhap_table	1
15	2026_10_24_144531_create_khuyen_mai_table	1
16	2026_10_24_144653_create_hoa_don_table	1
17	2026_10_24_145126_create_chi_tiet_hoa_don_table	1
18	2026_10_24_145402_create_ca_lam_viec_table	1
19	2026_10_24_145449_create_phan_cong_table	1
20	2026_10_24_145625_create_lich_dang_ky_table	1
21	2026_11_04_033147_add_hang_doi_to_hoa_don_table	1
22	2026_11_05_025129_add_unique_to_lich_dang_ky_table	1
23	2026_11_05_033217_add_khuyen_mai_columns	1
24	2026_11_11_015841_add_gia_von_to_chi_tiet_hoa_don_table	1
25	2026_11_11_150912_add_hinh_anh_to_san_pham_table	1
26	2026_11_13_135354_create_danh_muc_table	1
27	2026_11_14_031530_create_lo_hang_tables	1
28	2026_11_16_031046_create_nha_cung_cap_danh_muc_table	1
29	2026_11_23_000001_add_index_ngay_ca_to_lich_dang_ky_table	1
30	2026_11_24_000001_create_lo_hang_da_loai_table	1
31	2026_11_24_000002_make_ma_tai_khoan_nullable_on_cap_nhat_ton_kho	1
32	2026_11_24_000003_doi_ma_phieu_nhap_sang_chuoi	1
33	2026_11_24_100000_add_nguoi_duyet_nhan_to_phieu_nhap_table	1
34	2026_11_24_120000_chuyen_gio_sang_mui_gio_viet_nam	2
35	2026_11_25_090000_chuan_hoa_ngay_ket_thuc_khuyen_mai	2
36	2026_11_25_100000_bat_extension_unaccent	3
37	2026_12_02_000001_add_dang_cung_cap_to_san_pham_table	4
38	2026_12_02_000002_add_so_luong_dat_to_chi_tiet_phieu_nhap_table	5
\.


--
-- Data for Name: model_has_permissions; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.model_has_permissions (permission_id, model_type, model_id) FROM stdin;
\.


--
-- Data for Name: model_has_roles; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.model_has_roles (role_id, model_type, model_id) FROM stdin;
\.


--
-- Data for Name: nha_cung_cap; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.nha_cung_cap ("MaNhaCungCap", "TenNhaCungCap", "DiaChi", "SoDienThoai", "TrangThai", created_at, updated_at) FROM stdin;
1	Công ty TNHH Nước Giải Khát Coca-Cola Việt Nam	Thành phố Thủ Đức, TP. Hồ Chí Minh	02838966000	t	2026-11-04 12:01:48	2026-11-04 12:01:48
2	Công ty Cổ phần Acecook Việt Nam	Khu công nghiệp Tân Bình, TP. Hồ Chí Minh	02838154064	t	2026-11-04 12:01:48	2026-11-04 12:01:48
5	Công ty TNHH Phát triển Việt Quốc Tế	11 Bis Nguyễn Gia Thiều, Hồ Chí Minh	08345678431	t	2026-11-15 21:54:18	2026-11-15 21:54:18
6	Công ty CP Thực phẩm Thiên Nhiên King Green	ENTERPRISE TOWER, Bến Vân Đồn/290 Đ. Vĩnh Hội, Phường, Vĩnh Hội, Hồ Chí Minh 70000	18008012	t	2026-11-27 11:35:30	2026-11-27 11:35:30
7	Công ty CP Thực phẩm Bích Chi	45 Đ Nguyễn Sinh Sắc, Sa Đéc, Đồng Tháp	0277 3861 910	t	2026-11-27 11:35:59	2026-11-27 11:35:59
8	Công ty TNHH Thực phẩm Việt San	85C Đường Lê Ngung, Tân Tạo, Hồ Chí Minh	0827 833 388	t	2026-11-27 11:36:33	2026-11-27 11:36:33
9	Công ty CP Việt Nam Kỹ Nghệ Súc Sản	420 Nơ Trang Long, Phường Bình Lợi Trung, TP. Hồ Chí Minh	02835533888	t	2026-11-27 11:37:53	2026-11-27 11:37:53
3	Thực Phẩm Thiên An Sinh	Khu B, Đường D4 An Hạ, KCN, Tân Vĩnh Lộc, Hồ Chí Minh, Vietnam	0912345567	t	2026-11-15 21:52:23	2026-12-02 11:24:38
\.


--
-- Data for Name: nha_cung_cap_danh_muc; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.nha_cung_cap_danh_muc ("MaNhaCungCap", "MaDanhMuc") FROM stdin;
2	6
2	2
2	4
1	3
1	2
1	1
3	4
5	5
6	6
7	6
8	6
9	6
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.permissions (id, name, guard_name, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
92	App\\Models\\TaiKhoan	1	auth_token	d932833d8cf467ad2608c058edd74a4ca9f33a5f707f1d5cfa7a52a0deb54704	["*"]	\N	\N	2026-12-02 11:19:20	2026-12-02 11:19:20
89	App\\Models\\TaiKhoan	1	auth_token	1a9e726acf66f9a4f3242b2d656d8a49cd2846eb77f3eea4ef71b9acced88648	["*"]	2026-12-01 22:57:36	\N	2026-12-01 22:00:39	2026-12-01 22:57:36
54	App\\Models\\TaiKhoan	1	auth_token	563f83f9f67a6fbd57f172bb5941171e72750c2fc19733bccac08afe2babd909	["*"]	2026-11-24 03:50:28	\N	2026-11-24 02:18:35	2026-11-24 03:50:28
30	App\\Models\\TaiKhoan	1	auth_token	9b0ed67c65b207a907c506e0799b4f57d7744c39f14e3192e7171370e6dc88b1	["*"]	2026-11-18 16:30:06	\N	2026-11-18 14:38:30	2026-11-18 16:30:06
24	App\\Models\\TaiKhoan	1	auth_token	d6f63f2be632b76d08aba7c2da9300139b83fa59d78f707f68fe85f696c77330	["*"]	2026-11-15 09:15:34	\N	2026-11-15 09:15:06	2026-11-15 09:15:34
55	App\\Models\\TaiKhoan	3	auth_token	e3a6e452317b62e18cbceca5df7300ccace5979310eda973e60f62102b1f4e4b	["*"]	2026-11-24 03:50:40	\N	2026-11-24 02:33:08	2026-11-24 03:50:40
60	App\\Models\\TaiKhoan	2	auth_token	a8f7a524ebb888cc76e71202fde553400b8876ce00fa62828a24a35cab5fb49c	["*"]	2026-11-24 15:40:21	\N	2026-11-24 13:52:02	2026-11-24 15:40:21
59	App\\Models\\TaiKhoan	1	auth_token	1ea39dc3f0fc7803f829f6407ef041e5c4865e3d3f28d3f60325eb06c65d274b	["*"]	2026-11-24 15:40:32	\N	2026-11-24 13:49:56	2026-11-24 15:40:32
28	App\\Models\\TaiKhoan	1	auth_token	3773e5d0622aa49a7b23c6e23aa6e2749e945ffbcab27a4f302bbd95b66c6466	["*"]	2026-11-15 14:55:32	\N	2026-11-15 14:44:44	2026-11-15 14:55:32
50	App\\Models\\TaiKhoan	1	auth_token	60d38229355e6368165a5471ce3592d320cc673adf39fdd871681310ddd8d015	["*"]	2026-11-23 15:35:27	\N	2026-11-23 14:38:40	2026-11-23 15:35:27
53	App\\Models\\TaiKhoan	3	auth_token	eff43ef1d700e0b398f8d62e9c02d80d5723317f0eaf830aacba2111eb500c95	["*"]	2026-11-23 15:35:53	\N	2026-11-23 15:13:01	2026-11-23 15:35:53
29	App\\Models\\TaiKhoan	1	auth_token	eac8c4312b1966a2954a11f6dbadb294990ee83a3aa31166ef806815dd87b3d7	["*"]	2026-11-16 03:39:12	\N	2026-11-16 02:56:36	2026-11-16 03:39:12
34	App\\Models\\TaiKhoan	1	auth_token	c64a0e3dba8efec29a9a7213dd0b898753855080c3349f61cedab8cbe434a1a6	["*"]	2026-11-19 16:16:59	\N	2026-11-19 15:59:16	2026-11-19 16:16:59
61	App\\Models\\TaiKhoan	3	auth_token	92c1505ba317263c84261bf22bca8ca438c327b7221fb01c23d191322b910375	["*"]	2026-11-24 15:38:19	\N	2026-11-24 14:45:59	2026-11-24 15:38:19
25	App\\Models\\TaiKhoan	1	auth_token	97051f173329947b12cab63e8769e522b8bbebd22d62d2615f2f89c1cd7a334a	["*"]	2026-11-15 09:26:48	\N	2026-11-15 09:18:21	2026-11-15 09:26:48
27	App\\Models\\TaiKhoan	1	auth_token	7ffc518776ecd7b7ea0592531db9b140146241cfd79cd592fdf62b2d0d314d1f	["*"]	2026-11-15 09:27:43	\N	2026-11-15 09:27:40	2026-11-15 09:27:43
22	App\\Models\\TaiKhoan	1	auth_token	c9e82f974a8d7079a64205f7ad9ad54d9565be7b8dbff8067bc5936b7dd11ec0	["*"]	2026-11-15 09:10:07	\N	2026-11-15 09:08:40	2026-11-15 09:10:07
32	App\\Models\\TaiKhoan	1	auth_token	803363996a8fe89d8de28fe7f192a4c57dd139f84af90891eb8851c36456b470	["*"]	2026-11-19 16:06:12	\N	2026-11-19 15:30:04	2026-11-19 16:06:12
46	App\\Models\\TaiKhoan	1	auth_token	85dee9c4f47f07c418e5fb04ab5bc5d0499aa414fd98f00c23ea6a0fe7b5b7b0	["*"]	2026-11-23 14:37:50	\N	2026-11-23 14:17:42	2026-11-23 14:37:50
72	App\\Models\\TaiKhoan	1	auth_token	c0f0eb8b99daf07717d1e1381fb2ed924efcd8ef06d42dab4a3ad3af6fc99d31	["*"]	2026-11-27 11:28:26	\N	2026-11-27 11:23:00	2026-11-27 11:28:26
63	App\\Models\\TaiKhoan	2	auth_token	1ac38c00f0f2b394ae03cf5cbcdb62cdf026fb3975d331d06cde48a2bb1ef688	["*"]	2026-11-25 12:01:54	\N	2026-11-25 10:29:19	2026-11-25 12:01:54
74	App\\Models\\TaiKhoan	2	auth_token	819b41415aec87f3cacdbe072d79ed7d5440d78e24ca7579014ba5f48f6dbf95	["*"]	2026-11-28 00:32:37	\N	2026-11-27 22:10:07	2026-11-28 00:32:37
78	App\\Models\\TaiKhoan	1	auth_token	7f6e4af508d2e6582012f48d6aaa01d5ff3e59a1d9097fd2242a20fbcbaadbb0	["*"]	2026-11-27 23:14:43	\N	2026-11-27 23:14:43	2026-11-27 23:14:43
71	App\\Models\\TaiKhoan	2	auth_token	097cc3f6f6d4d33b201d2e95a20946519ade2011b4c6fc4c015b7c285ef6d906	["*"]	2026-11-27 11:56:54	\N	2026-11-27 10:36:45	2026-11-27 11:56:54
62	App\\Models\\TaiKhoan	1	auth_token	4cd55c398418017212bb3117e643598fbce88e6af449bf7b9e700140c809f62a	["*"]	2026-11-25 12:07:54	\N	2026-11-25 09:52:53	2026-11-25 12:07:54
69	App\\Models\\TaiKhoan	1	auth_token	46e93c1f51e92f9cff4ec65cd9e86f5a309a6573269fe16a6635ed6a13b46722	["*"]	2026-11-25 12:08:04	\N	2026-11-25 11:59:54	2026-11-25 12:08:04
79	App\\Models\\TaiKhoan	1	auth_token	41f475bde79edd2d53c8932893f2a10dc4c998b609dfbbec8490ff893547d251	["*"]	2026-11-27 23:14:50	\N	2026-11-27 23:14:50	2026-11-27 23:14:50
76	App\\Models\\TaiKhoan	1	auth_token	0f9ded4ea1c65b0a9db28cb56786b66cb9e47a78d9c77ebd93347fd5de1a6b0c	["*"]	2026-11-28 00:31:42	\N	2026-11-27 22:31:08	2026-11-28 00:31:42
82	App\\Models\\TaiKhoan	1	auth_token	3a67293e29a3be294cba74bb6f6e1df701cba82ffbe9693e608b54c44de28ac1	["*"]	2026-11-28 11:11:23	\N	2026-11-28 10:31:12	2026-11-28 11:11:23
70	App\\Models\\TaiKhoan	1	auth_token	6aa8751f2a8410954c08743fc5c214b24fa3d6d59f0654572fa993b7364d2508	["*"]	2026-11-27 11:55:29	\N	2026-11-27 10:32:49	2026-11-27 11:55:29
75	App\\Models\\TaiKhoan	3	auth_token	4a66fd01ca244fd492060c4da2dc3ce5afa24d95640016aec1eea83cda418f5e	["*"]	2026-11-27 22:15:17	\N	2026-11-27 22:12:50	2026-11-27 22:15:17
80	App\\Models\\TaiKhoan	1	auth_token	08ae49e2b2ee2ddcdbd7c10e5d048de431f2ed2e5c49f5548def21831d99fdba	["*"]	2026-11-27 23:14:55	\N	2026-11-27 23:14:54	2026-11-27 23:14:55
81	App\\Models\\TaiKhoan	1	auth_token	b502cc8e4b679e77e75667a33b33e503d4ac23cc548c90db53bf510eb4f6781a	["*"]	2026-11-27 23:15:00	\N	2026-11-27 23:14:59	2026-11-27 23:15:00
73	App\\Models\\TaiKhoan	1	auth_token	7f47a38ea77c1749f062ed5e6c6d41beb5ea787ec1d1e8698881f1c8f14c814e	["*"]	2026-11-28 00:32:45	\N	2026-11-27 22:07:45	2026-11-28 00:32:45
77	App\\Models\\TaiKhoan	3	auth_token	f776e20ad26038b7e5695b5b2d2f3765c97fcdd7dd36dffab6993bca5708cf4e	["*"]	2026-11-28 00:32:11	\N	2026-11-27 22:56:44	2026-11-28 00:32:11
87	App\\Models\\TaiKhoan	2	auth_token	012f6716e61001ab6ea9076cc71fbf5e909aea2e9832a961a85b0cf6678fa7af	["*"]	2026-11-28 22:07:19	\N	2026-11-28 22:07:17	2026-11-28 22:07:19
83	App\\Models\\TaiKhoan	1	auth_token	40e3fc53ec00f5d5bb0bf4df86cfe0246be04f78b4e7da8507fd4a53286955b4	["*"]	2026-11-28 10:34:46	\N	2026-11-28 10:34:38	2026-11-28 10:34:46
86	App\\Models\\TaiKhoan	1	auth_token	daf14fe3d29f18f4db138af741125e89f2905132bb93a029930d87026ef6ef81	["*"]	2026-11-28 22:05:56	\N	2026-11-28 21:27:26	2026-11-28 22:05:56
84	App\\Models\\TaiKhoan	1	auth_token	9d7c0742b4aa2505f2906586859547301ead7209ee7cb533b0b1c35b80dd4b81	["*"]	2026-11-28 11:10:28	\N	2026-11-28 10:36:59	2026-11-28 11:10:28
85	App\\Models\\TaiKhoan	1	auth_token	612201666834fe357a9ff57f8bc84987e68389ba7c9321026368d0886613b56a	["*"]	2026-11-28 22:33:58	\N	2026-11-28 21:23:04	2026-11-28 22:33:58
88	App\\Models\\TaiKhoan	1	auth_token	8a5600863ab64f15cdc7d7963216a485c6889a7e42460492dde8ebb4fd8b4675	["*"]	2026-11-30 22:27:06	\N	2026-11-30 20:23:11	2026-11-30 22:27:06
94	App\\Models\\TaiKhoan	1	auth_token	bbe0191806390d026550a0da8454b073791f5740a1a1973748c2689ed55f11e9	["*"]	2026-12-02 11:36:06	\N	2026-12-02 11:19:58	2026-12-02 11:36:06
90	App\\Models\\TaiKhoan	3	auth_token	08837a64f7430ac8c89c3f9f7f93be20a3f67ba08ba215fd45374b088096a83d	["*"]	2026-12-02 12:00:54	\N	2026-12-02 09:57:59	2026-12-02 12:00:54
97	App\\Models\\TaiKhoan	1	auth_token	002c4ab82da7e9abc8e360bbd937ead4e0d38b7f149a981cca94e175d6e73d91	["*"]	2026-12-02 21:59:13	\N	2026-12-02 20:59:05	2026-12-02 21:59:13
98	App\\Models\\TaiKhoan	2	auth_token	840c5deedc31ce5eb457c2adce2223a47004e6196c6395c1cf02affbda7091b8	["*"]	2026-12-02 21:06:15	\N	2026-12-02 20:59:55	2026-12-02 21:06:15
95	App\\Models\\TaiKhoan	1	auth_token	010fd056d9eedecaa8b26e0f3328336c4923a5115fbe92a77c36c2183ec12d1d	["*"]	2026-12-02 11:37:55	\N	2026-12-02 11:34:54	2026-12-02 11:37:55
93	App\\Models\\TaiKhoan	1	auth_token	4cf403832bf5c96a3d3bd015cfa618e68941277d48226ea87851f8b6a73cd806	["*"]	2026-12-02 11:19:30	\N	2026-12-02 11:19:27	2026-12-02 11:19:30
96	App\\Models\\TaiKhoan	1	auth_token	d88bbcc385e34a8a141b9bef81df9331511ff6457a5fa78229d82766fc6b11ef	["*"]	2026-12-02 11:38:27	\N	2026-12-02 11:36:40	2026-12-02 11:38:27
91	App\\Models\\TaiKhoan	1	auth_token	dc58e003d71909b79be01754a3df9a160b5fd1a4af29e515963e6318815eefa9	["*"]	2026-12-02 12:08:38	\N	2026-12-02 09:58:27	2026-12-02 12:08:38
\.


--
-- Data for Name: phan_cong; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.phan_cong ("MaPhanCong", "NgayLamViec", "TrangThai", "MaTaiKhoan", "MaCa", created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: phieu_nhap; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.phieu_nhap ("MaPhieuNhap", "NgayLap", "TrangThai", "TongGiaTri", "MaTaiKhoan", "MaNhaCungCap", created_at, updated_at, "MaTaiKhoanDuyet", "NgayDuyet", "MaTaiKhoanNhan", "NgayNhan") FROM stdin;
PN12	2026-11-24 22:39:11	4	13720000.00	2	1	2026-11-24 22:39:11	2026-11-25 09:54:40	1	2026-11-25 09:54:21	1	2026-11-25 09:54:40
PN07	2026-11-23 22:14:37	3	1885000.00	1	1	2026-11-23 22:14:37	2026-11-23 22:15:08	\N	\N	\N	\N
PN11	2026-11-24 22:39:10	4	6000000.00	2	2	2026-11-24 22:39:10	2026-11-25 10:11:48	2	2026-11-24 22:40:11	1	2026-11-25 10:11:48
PN01	2026-11-04 12:05:11	4	4000000.00	1	2	2026-11-04 12:04:46	2026-11-04 12:05:11	\N	\N	\N	\N
PN02	2026-11-09 10:36:01	4	3000000.00	1	2	2026-11-09 10:35:02	2026-11-09 10:36:01	\N	\N	\N	\N
PN13	2026-11-27 11:54:53	4	1000000.00	1	3	2026-11-27 11:54:53	2026-11-27 11:56:27	1	2026-11-27 11:55:06	2	2026-11-27 11:56:27
PN17	2026-11-27 22:08:58	4	2000000.00	1	8	2026-11-27 22:08:58	2026-11-27 22:10:59	1	2026-11-27 22:09:50	2	2026-11-27 22:10:59
PN16	2026-11-27 22:08:54	4	2170000.00	1	7	2026-11-27 22:08:54	2026-11-27 22:13:53	2	2026-11-27 22:12:07	3	2026-11-27 22:13:53
PN15	2026-11-27 22:08:51	4	1000000.00	1	6	2026-11-27 22:08:51	2026-11-27 22:14:16	2	2026-11-27 22:12:19	3	2026-11-27 22:14:16
PN14	2026-11-27 22:08:47	4	9550000.00	1	3	2026-11-27 22:08:47	2026-11-27 22:15:06	2	2026-11-27 22:12:29	3	2026-11-27 22:15:06
PN18	2026-11-30 20:47:11	4	500000.00	1	3	2026-11-30 20:47:11	2026-11-30 20:47:49	1	2026-11-30 20:47:28	1	2026-11-30 20:47:49
PN19	2026-11-30 20:59:29	3	1000000.00	1	3	2026-11-30 20:59:29	2026-11-30 20:59:44	\N	\N	\N	\N
PN20	2026-11-30 20:59:53	4	1000000.00	1	3	2026-11-30 20:59:53	2026-11-30 21:00:43	1	2026-11-30 21:00:12	1	2026-11-30 21:00:43
PN21	2026-11-30 21:07:50	4	2000000.00	1	3	2026-11-30 21:07:50	2026-11-30 21:08:35	1	2026-11-30 21:08:02	1	2026-11-30 21:08:35
PN22	2026-11-30 21:18:15	4	1000000.00	1	3	2026-11-30 21:18:15	2026-11-30 21:36:37	1	2026-11-30 21:18:25	1	2026-11-30 21:36:37
PN23	2026-12-02 10:25:24	4	4446000.00	3	1	2026-12-02 10:25:24	2026-12-02 10:26:21	1	2026-12-02 10:25:53	3	2026-12-02 10:26:21
PN24	2026-12-02 10:37:27	4	500000.00	3	3	2026-12-02 10:37:27	2026-12-02 10:39:49	1	2026-12-02 10:39:40	1	2026-12-02 10:39:49
PN26	2026-12-02 11:35:18	4	24000.00	1	1	2026-12-02 11:35:18	2026-12-02 11:35:30	1	2026-12-02 11:35:25	1	2026-12-02 11:35:30
PN27	2026-12-02 11:35:45	4	45000.00	1	3	2026-12-02 11:35:45	2026-12-02 11:37:22	1	2026-12-02 11:35:46	1	2026-12-02 11:37:22
PN25	2026-12-02 11:25:37	4	490000.00	3	3	2026-12-02 11:25:37	2026-12-02 11:38:47	1	2026-12-02 11:26:14	1	2026-12-02 11:38:47
PN03	2026-11-14 20:46:00	4	4000000.00	1	1	2026-11-14 20:46:00	2026-11-14 20:46:29	\N	\N	\N	2026-11-14 20:46:29
PN04	2026-11-14 20:47:20	4	3920000.00	1	1	2026-11-14 20:47:20	2026-11-14 20:47:41	\N	\N	\N	2026-11-14 20:47:41
PN05	2026-11-15 11:02:23	4	3000000.00	1	2	2026-11-15 11:02:23	2026-11-15 11:03:14	\N	\N	\N	2026-11-15 11:03:14
PN06	2026-11-15 11:02:23	4	5130000.00	1	1	2026-11-15 11:02:23	2026-11-15 11:03:26	\N	\N	\N	2026-11-15 11:03:26
PN08	2026-11-23 22:21:47	4	1885000.00	1	1	2026-11-23 22:21:47	2026-11-23 22:22:26	\N	\N	\N	2026-11-23 22:22:26
PN09	2026-11-24 21:42:43	4	1475000.00	2	1	2026-11-24 21:42:43	2026-11-24 21:46:27	\N	\N	1	2026-11-24 21:46:27
PN10	2026-11-24 21:50:39	4	3920000.00	3	1	2026-11-24 21:50:39	2026-11-24 21:56:23	\N	\N	3	2026-11-24 21:56:23
\.


--
-- Data for Name: quyen; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.quyen ("MaQuyen", "TenQuyen", created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: role_has_permissions; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.role_has_permissions (permission_id, role_id) FROM stdin;
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.roles (id, name, guard_name, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: san_pham; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.san_pham ("MaSanPham", "TenSanPham", "DonGiaBan", "DonGiaNhap", "TonKhoToiThieu", "TonKhoToiDa", "CanhBaoHSD", "SoLuongHienTai", "TenThuongHieu", "MoTa", "TrangThai", "ThanhPhan", "LoaiSanPham", "MaNhaCungCap", created_at, updated_at, "HinhAnh", "MaDanhMuc", "TienToLo", "SoLoCuoi", "DangCungCap") FROM stdin;
24	Mì trứng sợi nhỏ cao cấp 500g	50000.00	22000.00	10	60	10	60	Meizan	Mì vắt khô chưa chiên, luộc chín để xào hoặc ăn nước.	t	Bột mì, trứng gà tươi, muối, nước.	Thực phẩm khô	7	2026-11-27 11:50:14	2026-11-27 22:13:53	san-pham/fw0xmVGJNaW0KXT0KlJGD3k2dL9u3oSGFXYafGDd.jpg	6	MTS	1	t
14	Bánh mì Sandwich Thịt nguội	20000.00	10000.00	10	100	10	100	Kinh Đô	Bánh mì lát mềm bảo quản mát, dùng ngay tiện lợi.	t	Bột mì, thịt nguội (giăm bông).	Thực phẩm nhanh	3	2026-11-27 10:53:08	2026-11-30 21:36:37	san-pham/nkuAgYwfCXORwdZrH5JhlfOvkOnfNDjWSKWFXwtS.jpg	4	BMS	2	t
20	Burger bò phô mai	35000.00	20000.00	10	100	10	200	Emborg	Bánh burger làm sẵn bảo quản mát, hâm lò vi sóng 45 giây.	t	Bánh mì tròn, thịt bò xay nướng, phô mai lát, sốt mayonnaise, tương cà.	Thực phẩm nhanh	3	2026-11-27 11:13:25	2026-11-30 22:03:11	san-pham/zkObDjy8UmqVDBUCAypVvILtYcAeicpSkLR475nc.webp	4	BBP	2	t
2	Mì tôm Hảo Hảo chua cay	4500.00	3000.00	50	200	10	1000	VinaAcecook	Mì ăn liền hương vị tôm chua cay đặc trưng	t	Vắt mì: Bột mì, dầu thực phẩm, tinh bột... Gói gia vị...	Thực phẩm khô	2	2026-11-04 12:01:48	2026-12-02 11:22:24	san-pham/U0W5ZJ3b7Rk3GTyE10dSFJiMQNr0cyF7upeosRp1.jpg	6	MTH	3	t
22	Gạo thơm ST25	50000.00	20000.00	10	50	10	50	Finest	Gạo hạt dài dẻo thơm, đóng túi hút chân không bảo quản lâu.	t	100% gạo thơm đặc sản ST25.	Thực phẩm khô	6	2026-11-27 11:45:45	2026-11-27 22:14:16	san-pham/ftOp6hHKa8C9bDrf4xVG2NtbDygPQ3RbFj8zBM4L.webp	6	GTS	1	t
26	Đậu xanh cà vỏ 500g	45000.00	20000.00	10	50	10	50	Việt San	Dùng nấu chè, đồ xôi hoặc làm nhân bánh.	t	100% hạt đậu xanh tách vỏ phơi khô.	Thực phẩm khô	8	2026-11-27 11:54:09	2026-11-27 22:10:59	san-pham/32W6wRRVEBFYshPLXEyZllcnjuGaIpuwVKDjgpZb.jpg	6	DXC	1	t
8	Nước khoáng thiên nhiên Lavie 500ml	6000.00	4000.00	30	600	10	596	Lavie	Nước khoáng đóng chai tinh khiết từ thiên nhiên	t	Nước khoáng thiên nhiên chứa hàm lượng nhẹ các khoáng chất	Đồ uống	1	2026-11-05 09:48:21	2026-12-02 11:35:30	san-pham/ZifHecciIpmnbmOz4CKacGeIFPBtbmzVT9P9z6ti.jpg	2	NKT	3	t
16	Gà viên chiên giòn	60000.00	30000.00	10	100	10	100	CP Foods	Gà viên chiên chín sẵn, hâm nóng ăn ngay tại chỗ.	t	Thịt gà, bột chiên giòn, bột bắp, tỏi, tiêu, gia vị.	Thực phẩm nhanh	3	2026-11-27 11:03:04	2026-11-27 22:15:06	san-pham/jrd7FdJCNNDgnxsUceIx2yBnVPJrJ1gWJJPbc2NJ.jpg	4	GVC	1	t
7	Bánh quy Cosy nhân kem bơ	22000.00	18000.00	10	250	10	247	Cosy	Bánh quy thơm bơ với lớp nhân kem ngọt ngào	t	Bột mì, đường, dầu thực phẩm, bơ, sữa bột	Đồ ăn vặt	1	2026-11-05 09:48:21	2026-12-02 10:30:18	san-pham/WBZfj8ZpZoxxQjCD7FLfDV9CwzIH6t0kwJMTpwKY.jpg	3	BQC	2	t
18	Cơm hộp Bento Gà Teriyaki	60000.00	30000.00	10	50	10	49	FamilyMart	Cơm hộp chế biến sẵn kiểu Nhật, quay lò vi sóng 2 phút.	t	Cơm trắng, thịt đùi gà, sốt Teriyaki (xì dầu, mật ong, gừng), rau củ.	Thực phẩm nhanh	3	2026-11-27 11:07:26	2026-12-02 11:37:22	san-pham/kRSddp1GNrfLhl9JmG9ES44IDa0tfvmYlbECGUHp.jpg	4	CHB	2	t
21	Bánh mì que pate	15000.00	5000.00	10	100	10	99	Circle K	Bánh mì que giòn nướng nóng, ăn nhanh gọn nhẹ.	t	Bột mì, pate gan heo, bơ, ớt chưng, gia vị.	Thực phẩm nhanh	3	2026-11-27 11:15:43	2026-12-02 11:37:22	san-pham/aUOeFctKzJJ3ywGHsJGq59mq1LPoKRRjmuld0ks2.webp	4	BMQ	2	t
6	Trà xanh không độ chai 455ml	10000.00	7500.00	20	400	10	400	Tan Hiep Phat	Trà xanh đóng chai thanh mát giải nhiệt	t	Nước tinh khiết, lá trà xanh, đường, hương hoa lài	Đồ uống	2	2026-11-05 09:48:21	2026-11-25 11:02:06	san-pham/OPfDMkOrIBHTFatyzuFJU13PZPVKzRpN93yAk0xK.webp	2	TXK	2	t
10	Xúc xích ăn liền Vissan	15000.00	12000.00	20	300	20	110	Vissan	Xúc xích tiệt trùng tiện lợi giàu dinh dưỡng	t	Thịt heo, mỡ heo, tinh bột, muối, đường, gia vị	Thực phẩm nhanh	2	2026-11-05 09:48:21	2026-11-14 09:01:18	san-pham/QUOUQtr2m7qVMtpBK7he37a5p3sjlYJc2qYXdq7G.webp	4	XXA	1	t
1	Nước ngọt Coca Cola 330ml	10000.00	8000.00	20	500	10	500	Coca Cola	Nước giải khát có gas vị nguyên bản	t	Nước bão hòa CO2, đường mía, màu thực phẩm	Đồ uống	1	2026-11-04 12:01:48	2026-11-24 21:56:23	san-pham/EJ2LOCZXlVKjQ8J52ul066A7f0CNHTzvAGCd1yMi.jpg	2	NNC	4	t
5	Sữa tươi tiệt trùng Vinamilk 1L	32000.00	27000.00	10	200	15	200	Vinamilk	Sữa tươi 100% nguyên chất bổ sung dưỡng chất	t	Sữa bò tươi (100%), vitamin D3,A	Sữa & Sản phẩm từ sữa	1	2026-11-05 09:48:21	2026-11-25 09:54:40	san-pham/GJSlmEBXC5dxsGMl1iOmvebBKOX6bzabfNCXSE97.webp	1	STT	3	t
9	Kẹo cao su Lotte Xylitol bạc hà	25000.00	20000.00	15	300	60	300	Lotte	Kẹo cao su không đường hương bạc hà thơm miệng	t	Chất gôm, chất tạo ngọt Xylitol, hương bạc hà tự nhiên	Đồ ăn vặt	1	2026-11-05 09:48:21	2026-11-25 09:54:40	san-pham/4t7jfQIkSZoFqtCqFtp7D5z4rRawNr4rzZGHmNON.webp	3	KCS	2	t
3	Bánh snack khoai tây Oishi	6000.00	5000.00	15	300	10	300	Oishi	Snack khoai tây giòn rụm thơm ngon	t	Khoai tây tươi, dầu ăn, bột gia vị	Đồ ăn vặt	1	2026-11-04 12:01:48	2026-11-25 10:53:50	san-pham/aS6u4RQWSmLQ5pVEJSvs6JOhPpoMHAZWnBlr3ypw.jpg	3	BSK	2	t
23	Miến dong Phia Đén (Gói 200g)	45000.00	17000.00	10	50	10	50	Bích Chi	Sợi miến dai ngon, dùng nấu canh hoặc xào.	t	100% tinh bột củ dong riềng nguyên chất.	Thực phẩm khô	7	2026-11-27 11:47:36	2026-11-27 22:13:53	san-pham/q1mi0R7GasZ8WmbhaR9O9Fr9D9AzA9LhXNiEDXbV.jpg	6	MDP	1	t
15	Bánh bao nhân Thịt Trứng Cút	25000.00	10000.00	5	50	3	49	LC FOODS	Bánh bao vỏ mềm hấp nóng ăn liền tại quầy.	t	Bột mì, thịt heo xay, trứng cút, nấm mèo, hành tím, gia vị.	Thực phẩm nhanh	3	2026-11-27 11:00:21	2026-12-02 11:38:47	san-pham/hN8wgU57nHASNKYQqNhtaoh8Rv3ibuzQz6JkEVkq.png	4	BBN	4	t
25	Nấm hương khô 100g	45000.00	20000.00	10	50	10	50	Việt San	Nấm khô giữ trọn hương thơm, cần ngâm nở trước khi nấu.	t	100% nấm hương tự nhiên sấy khô.	Thực phẩm khô	8	2026-11-27 11:51:55	2026-11-27 22:10:59	san-pham/zBkS6UQa9tK4sjhOa2VX21Kz1sTKzf8VUy9HIcW6.webp	6	NHK	1	t
19	Kimbap cuộn truyền thống	20000.00	7000.00	10	100	10	100	GS25	Cơm cuộn Hàn Quốc cắt khoanh sẵn, dùng ngay không cần chế biến.	t	Cơm dẻo, lá rong biển, xúc xích, trứng chiên, cà rốt, củ cải vàng.	Thực phẩm nhanh	3	2026-11-27 11:10:52	2026-11-27 22:15:06	san-pham/j8pHxoOaBGbISH7kK1VttP25ySOMOeQ8tjnMaSdd.jpg	4	KCT	1	t
11	Pin tiểu năng lượng cao Alkaline Maxell AA	18000.00	13000.00	10	150	10	142	Maxell	Vỉ 2 viên pin tiểu AA dùng cho các thiết bị điện tử	t	Kẽm, mangan dioxide, kiềm	Hàng gia dụng	5	2026-11-05 09:48:21	2026-12-03 10:21:30	san-pham/QONMzTmGdoLni8AkX0RrQlR0AxZz01Jj8sMxkx6I.jpg	5	PTN	2	t
13	Cơm nắm Onigiri Cá Hồi Mayo	20000.00	10000.00	15	100	10	100	Circle K	Cơm nắm tam giác kiểu Nhật nhân cá hồi sốt mayonnaise, ăn ngay hoặc hâm nóng 30 giây.	t	Gạo Nhật, cá hồi, sốt mayonnaise, rong biển, gia vị.	Thực phẩm nhanh	3	2026-11-27 10:48:38	2026-11-30 21:00:43	san-pham/PiFqgSZTBYwSwGoaznAccQOsL1WxqlNjLvpSyAcQ.png	4	CNO	2	t
17	Thanh cua Surimi ăn liền	15000.00	7000.00	10	50	10	50	Kani	Thanh cua làm chín sẵn, bóc vỏ ăn ngay, bảo quản mát.	t	Thịt cá xay (surimi), tinh bột, lòng trắng trứng, chiết xuất cua, gia vị.	Thực phẩm nhanh	3	2026-11-27 11:05:16	2026-11-27 22:15:06	san-pham/jY9qFmWLsIYB6wq6aJTQ6EMDyAanSjwprkq3HtsZ.jpg	4	TCS	1	t
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
qV6Wvr6rGQIeV3C0NkVSEUOQ6DiUV3WkP3S26YAj	\N	172.18.0.1	curl/8.21.0	eyJfdG9rZW4iOiJ4TDJqN1B2NzlnOG55SlN4eWFpUXppRmNjS3FiUlhzR3FYWUV6dVIwIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19	1795102194
\.


--
-- Data for Name: tai__khoan; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.tai__khoan ("MaTaiKhoan", "TenDangNhap", "MatKhau", "HoTen", "Email", "SoDienThoai", "TrangThai", "MaVaiTro", created_at, updated_at) FROM stdin;
1	admin	$2y$12$vyFnvqDGHfKDs.hYHWycUed9DxVbZ.kMDtw0DziHbKmu4IbWVJfGm	Chủ Doanh Nghiệp	admin@conveniencestore.com	090000001	t	1	2026-11-04 12:01:48	2026-11-15 16:08:56
4	nhanvien02	$2y$12$fTpdKbzZNw7O8k.DxyCY3uhuUqqe3SC0d3b5Pjm0jzvsuqbInUa6O	Nhân Viên 02	abc123@gmail.com	0987456321	t	3	2026-11-20 11:18:37	2026-11-20 11:18:37
5	Nhanvien03	$2y$12$fzqfrSwD5xycWCF2grB4dOOVK/tDahJ3JQC.qlmwgwgjZ8ZUxZwXS	Nhân viên 03	nhanvien03@gmail.com	0785412563	t	3	2026-11-20 11:48:16	2026-11-20 11:48:16
3	nhanvien01	$2y$12$ZXFiEmJVXhdM6oJzusmzuOmB46GKr8Kq7mHNNja3oAymMZv0y4bIq	Nhân Viên 01	nhanvien01@conveniencestore.com	0900000002	t	3	2026-11-04 12:01:48	2026-11-23 22:12:54
2	quanly	$2y$12$1etrIULCPm2N99zp8JVUFeB5CcuqKaPWOywUOtJSZ4D8HNh0pkqF6	Quản Lý Hệ Thống	quanly@conveniencestore.com	0900000001	t	2	2026-11-04 12:01:48	2026-11-24 20:52:18
\.


--
-- Data for Name: tai_khoan_vai_tro; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.tai_khoan_vai_tro (id, "MaTaiKhoan", "MaVaiTro", created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.users (id, name, email, email_verified_at, password, remember_token, created_at, updated_at) FROM stdin;
1	Test User	test@example.com	2026-11-04 05:01:49	$2y$12$KJkzjda/pvIR7nKIPSTG1uJnfM.jS8NXxw.Hz.ZheejTIhqEiJ/aG	Ybv4xL9Zyg	2026-11-04 05:01:49	2026-11-04 05:01:49
\.


--
-- Data for Name: vai_tro; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.vai_tro ("MaVaiTro", "TenVaiTro", created_at, updated_at) FROM stdin;
1	Chủ doanh nghiệp	2026-11-04 12:01:47	2026-11-04 12:01:47
2	Quản lý	2026-11-04 12:01:47	2026-11-04 12:01:47
3	Nhân viên	2026-11-04 12:01:47	2026-11-04 12:01:47
\.


--
-- Name: ca_lam_viec_MaCa_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."ca_lam_viec_MaCa_seq"', 3, true);


--
-- Name: cap_nhat_ton_kho_MaCapNhat_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."cap_nhat_ton_kho_MaCapNhat_seq"', 101, true);


--
-- Name: chi_tiet_hoa_don_MaChiTietHoaDon_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."chi_tiet_hoa_don_MaChiTietHoaDon_seq"', 39, true);


--
-- Name: chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."chi_tiet_phieu_nhap_MaChiTietPhieuNhap_seq"', 40, true);


--
-- Name: danh_muc_MaDanhMuc_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."danh_muc_MaDanhMuc_seq"', 7, true);


--
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- Name: hoa_don_MaHoaDon_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."hoa_don_MaHoaDon_seq"', 34, true);


--
-- Name: hoa_don_lo_MaHoaDonLo_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."hoa_don_lo_MaHoaDonLo_seq"', 33, true);


--
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- Name: khuyen_mai_MaKhuyenMai_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."khuyen_mai_MaKhuyenMai_seq"', 2, true);


--
-- Name: lich_dang_ky_MaDangKy_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."lich_dang_ky_MaDangKy_seq"', 42, true);


--
-- Name: lo_hang_MaLoHang_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."lo_hang_MaLoHang_seq"', 46, true);


--
-- Name: lo_hang_da_loai_MaLoai_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."lo_hang_da_loai_MaLoai_seq"', 5, true);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.migrations_id_seq', 38, true);


--
-- Name: nha_cung_cap_MaNhaCungCap_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."nha_cung_cap_MaNhaCungCap_seq"', 9, true);


--
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.permissions_id_seq', 1, false);


--
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 98, true);


--
-- Name: phan_cong_MaPhanCong_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."phan_cong_MaPhanCong_seq"', 1, false);


--
-- Name: quyen_MaQuyen_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."quyen_MaQuyen_seq"', 1, false);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.roles_id_seq', 1, false);


--
-- Name: san_pham_MaSanPham_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."san_pham_MaSanPham_seq"', 26, true);


--
-- Name: tai__khoan_MaTaiKhoan_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."tai__khoan_MaTaiKhoan_seq"', 5, true);


--
-- Name: tai_khoan_vai_tro_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.tai_khoan_vai_tro_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: vai_tro_MaVaiTro_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."vai_tro_MaVaiTro_seq"', 1, false);


--
-- Name: ca_lam_viec ca_lam_viec_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.ca_lam_viec
    ADD CONSTRAINT ca_lam_viec_pkey PRIMARY KEY ("MaCa");


--
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- Name: cap_nhat_ton_kho cap_nhat_ton_kho_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cap_nhat_ton_kho
    ADD CONSTRAINT cap_nhat_ton_kho_pkey PRIMARY KEY ("MaCapNhat");


--
-- Name: chi_tiet_hoa_don chi_tiet_hoa_don_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_hoa_don
    ADD CONSTRAINT chi_tiet_hoa_don_pkey PRIMARY KEY ("MaChiTietHoaDon");


--
-- Name: chi_tiet_phieu_nhap chi_tiet_phieu_nhap_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_phieu_nhap
    ADD CONSTRAINT chi_tiet_phieu_nhap_pkey PRIMARY KEY ("MaChiTietPhieuNhap");


--
-- Name: danh_muc danh_muc_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.danh_muc
    ADD CONSTRAINT danh_muc_pkey PRIMARY KEY ("MaDanhMuc");


--
-- Name: danh_muc danh_muc_tendanhmuc_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.danh_muc
    ADD CONSTRAINT danh_muc_tendanhmuc_unique UNIQUE ("TenDanhMuc");


--
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- Name: hoa_don_lo hoa_don_lo_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don_lo
    ADD CONSTRAINT hoa_don_lo_pkey PRIMARY KEY ("MaHoaDonLo");


--
-- Name: hoa_don hoa_don_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don
    ADD CONSTRAINT hoa_don_pkey PRIMARY KEY ("MaHoaDon");


--
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- Name: khuyen_mai khuyen_mai_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.khuyen_mai
    ADD CONSTRAINT khuyen_mai_pkey PRIMARY KEY ("MaKhuyenMai");


--
-- Name: lich_dang_ky lich_dang_ky_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lich_dang_ky
    ADD CONSTRAINT lich_dang_ky_pkey PRIMARY KEY ("MaDangKy");


--
-- Name: lich_dang_ky lich_dang_ky_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lich_dang_ky
    ADD CONSTRAINT lich_dang_ky_unique UNIQUE ("MaTaiKhoan", "NgayDangKy", "MaCa");


--
-- Name: lo_hang_da_loai lo_hang_da_loai_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang_da_loai
    ADD CONSTRAINT lo_hang_da_loai_pkey PRIMARY KEY ("MaLoai");


--
-- Name: lo_hang lo_hang_malo_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang
    ADD CONSTRAINT lo_hang_malo_unique UNIQUE ("MaLo");


--
-- Name: lo_hang lo_hang_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang
    ADD CONSTRAINT lo_hang_pkey PRIMARY KEY ("MaLoHang");


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: model_has_permissions model_has_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.model_has_permissions
    ADD CONSTRAINT model_has_permissions_pkey PRIMARY KEY (permission_id, model_id, model_type);


--
-- Name: model_has_roles model_has_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.model_has_roles
    ADD CONSTRAINT model_has_roles_pkey PRIMARY KEY (role_id, model_id, model_type);


--
-- Name: nha_cung_cap_danh_muc nha_cung_cap_danh_muc_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.nha_cung_cap_danh_muc
    ADD CONSTRAINT nha_cung_cap_danh_muc_pkey PRIMARY KEY ("MaNhaCungCap", "MaDanhMuc");


--
-- Name: nha_cung_cap nha_cung_cap_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.nha_cung_cap
    ADD CONSTRAINT nha_cung_cap_pkey PRIMARY KEY ("MaNhaCungCap");


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- Name: permissions permissions_name_guard_name_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_name_guard_name_unique UNIQUE (name, guard_name);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- Name: personal_access_tokens personal_access_tokens_token_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_unique UNIQUE (token);


--
-- Name: phan_cong phan_cong_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phan_cong
    ADD CONSTRAINT phan_cong_pkey PRIMARY KEY ("MaPhanCong");


--
-- Name: phieu_nhap phieu_nhap_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phieu_nhap
    ADD CONSTRAINT phieu_nhap_pkey PRIMARY KEY ("MaPhieuNhap");


--
-- Name: quyen quyen_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.quyen
    ADD CONSTRAINT quyen_pkey PRIMARY KEY ("MaQuyen");


--
-- Name: role_has_permissions role_has_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.role_has_permissions
    ADD CONSTRAINT role_has_permissions_pkey PRIMARY KEY (permission_id, role_id);


--
-- Name: roles roles_name_guard_name_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_guard_name_unique UNIQUE (name, guard_name);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: san_pham san_pham_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.san_pham
    ADD CONSTRAINT san_pham_pkey PRIMARY KEY ("MaSanPham");


--
-- Name: san_pham san_pham_tensanpham_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.san_pham
    ADD CONSTRAINT san_pham_tensanpham_unique UNIQUE ("TenSanPham");


--
-- Name: san_pham san_pham_tientolo_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.san_pham
    ADD CONSTRAINT san_pham_tientolo_unique UNIQUE ("TienToLo");


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: tai__khoan tai__khoan_email_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai__khoan
    ADD CONSTRAINT tai__khoan_email_unique UNIQUE ("Email");


--
-- Name: tai__khoan tai__khoan_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai__khoan
    ADD CONSTRAINT tai__khoan_pkey PRIMARY KEY ("MaTaiKhoan");


--
-- Name: tai__khoan tai__khoan_tendangnhap_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai__khoan
    ADD CONSTRAINT tai__khoan_tendangnhap_unique UNIQUE ("TenDangNhap");


--
-- Name: tai_khoan_vai_tro tai_khoan_vai_tro_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai_khoan_vai_tro
    ADD CONSTRAINT tai_khoan_vai_tro_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: vai_tro vai_tro_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.vai_tro
    ADD CONSTRAINT vai_tro_pkey PRIMARY KEY ("MaVaiTro");


--
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- Name: failed_jobs_connection_queue_failed_at_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX failed_jobs_connection_queue_failed_at_index ON public.failed_jobs USING btree (connection, queue, failed_at);


--
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- Name: lich_dang_ky_ngay_ca_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX lich_dang_ky_ngay_ca_index ON public.lich_dang_ky USING btree ("NgayDangKy", "MaCa");


--
-- Name: lo_hang_da_loai_malohang_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX lo_hang_da_loai_malohang_index ON public.lo_hang_da_loai USING btree ("MaLoHang");


--
-- Name: lo_hang_da_loai_masanpham_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX lo_hang_da_loai_masanpham_index ON public.lo_hang_da_loai USING btree ("MaSanPham");


--
-- Name: lo_hang_machitietphieunhap_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX lo_hang_machitietphieunhap_index ON public.lo_hang USING btree ("MaChiTietPhieuNhap");


--
-- Name: lo_hang_maphieunhap_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX lo_hang_maphieunhap_index ON public.lo_hang USING btree ("MaPhieuNhap");


--
-- Name: lo_hang_masanpham_hansudung_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX lo_hang_masanpham_hansudung_index ON public.lo_hang USING btree ("MaSanPham", "HanSuDung");


--
-- Name: model_has_permissions_model_id_model_type_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX model_has_permissions_model_id_model_type_index ON public.model_has_permissions USING btree (model_id, model_type);


--
-- Name: model_has_roles_model_id_model_type_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX model_has_roles_model_id_model_type_index ON public.model_has_roles USING btree (model_id, model_type);


--
-- Name: personal_access_tokens_expires_at_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX personal_access_tokens_expires_at_index ON public.personal_access_tokens USING btree (expires_at);


--
-- Name: personal_access_tokens_tokenable_type_tokenable_id_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX personal_access_tokens_tokenable_type_tokenable_id_index ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- Name: cap_nhat_ton_kho cap_nhat_ton_kho_masanpham_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cap_nhat_ton_kho
    ADD CONSTRAINT cap_nhat_ton_kho_masanpham_foreign FOREIGN KEY ("MaSanPham") REFERENCES public.san_pham("MaSanPham") ON DELETE CASCADE;


--
-- Name: cap_nhat_ton_kho cap_nhat_ton_kho_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.cap_nhat_ton_kho
    ADD CONSTRAINT cap_nhat_ton_kho_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE CASCADE;


--
-- Name: chi_tiet_hoa_don chi_tiet_hoa_don_mahoadon_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_hoa_don
    ADD CONSTRAINT chi_tiet_hoa_don_mahoadon_foreign FOREIGN KEY ("MaHoaDon") REFERENCES public.hoa_don("MaHoaDon") ON DELETE CASCADE;


--
-- Name: chi_tiet_hoa_don chi_tiet_hoa_don_masanpham_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_hoa_don
    ADD CONSTRAINT chi_tiet_hoa_don_masanpham_foreign FOREIGN KEY ("MaSanPham") REFERENCES public.san_pham("MaSanPham") ON DELETE CASCADE;


--
-- Name: chi_tiet_phieu_nhap chi_tiet_phieu_nhap_maphieunhap_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_phieu_nhap
    ADD CONSTRAINT chi_tiet_phieu_nhap_maphieunhap_foreign FOREIGN KEY ("MaPhieuNhap") REFERENCES public.phieu_nhap("MaPhieuNhap") ON DELETE CASCADE;


--
-- Name: chi_tiet_phieu_nhap chi_tiet_phieu_nhap_masanpham_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.chi_tiet_phieu_nhap
    ADD CONSTRAINT chi_tiet_phieu_nhap_masanpham_foreign FOREIGN KEY ("MaSanPham") REFERENCES public.san_pham("MaSanPham") ON DELETE CASCADE;


--
-- Name: hoa_don_lo hoa_don_lo_machitiethoadon_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don_lo
    ADD CONSTRAINT hoa_don_lo_machitiethoadon_foreign FOREIGN KEY ("MaChiTietHoaDon") REFERENCES public.chi_tiet_hoa_don("MaChiTietHoaDon") ON DELETE CASCADE;


--
-- Name: hoa_don_lo hoa_don_lo_malohang_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don_lo
    ADD CONSTRAINT hoa_don_lo_malohang_foreign FOREIGN KEY ("MaLoHang") REFERENCES public.lo_hang("MaLoHang") ON DELETE CASCADE;


--
-- Name: hoa_don hoa_don_makhuyenmai_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don
    ADD CONSTRAINT hoa_don_makhuyenmai_foreign FOREIGN KEY ("MaKhuyenMai") REFERENCES public.khuyen_mai("MaKhuyenMai") ON DELETE SET NULL;


--
-- Name: hoa_don hoa_don_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.hoa_don
    ADD CONSTRAINT hoa_don_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE CASCADE;


--
-- Name: lich_dang_ky lich_dang_ky_maca_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lich_dang_ky
    ADD CONSTRAINT lich_dang_ky_maca_foreign FOREIGN KEY ("MaCa") REFERENCES public.ca_lam_viec("MaCa") ON DELETE CASCADE;


--
-- Name: lich_dang_ky lich_dang_ky_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lich_dang_ky
    ADD CONSTRAINT lich_dang_ky_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE CASCADE;


--
-- Name: lo_hang_da_loai lo_hang_da_loai_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang_da_loai
    ADD CONSTRAINT lo_hang_da_loai_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE SET NULL;


--
-- Name: lo_hang lo_hang_masanpham_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.lo_hang
    ADD CONSTRAINT lo_hang_masanpham_foreign FOREIGN KEY ("MaSanPham") REFERENCES public.san_pham("MaSanPham") ON DELETE CASCADE;


--
-- Name: model_has_permissions model_has_permissions_permission_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.model_has_permissions
    ADD CONSTRAINT model_has_permissions_permission_id_foreign FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- Name: model_has_roles model_has_roles_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.model_has_roles
    ADD CONSTRAINT model_has_roles_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: nha_cung_cap_danh_muc nha_cung_cap_danh_muc_madanhmuc_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.nha_cung_cap_danh_muc
    ADD CONSTRAINT nha_cung_cap_danh_muc_madanhmuc_foreign FOREIGN KEY ("MaDanhMuc") REFERENCES public.danh_muc("MaDanhMuc") ON DELETE CASCADE;


--
-- Name: nha_cung_cap_danh_muc nha_cung_cap_danh_muc_manhacungcap_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.nha_cung_cap_danh_muc
    ADD CONSTRAINT nha_cung_cap_danh_muc_manhacungcap_foreign FOREIGN KEY ("MaNhaCungCap") REFERENCES public.nha_cung_cap("MaNhaCungCap") ON DELETE CASCADE;


--
-- Name: phan_cong phan_cong_maca_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phan_cong
    ADD CONSTRAINT phan_cong_maca_foreign FOREIGN KEY ("MaCa") REFERENCES public.ca_lam_viec("MaCa") ON DELETE CASCADE;


--
-- Name: phan_cong phan_cong_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phan_cong
    ADD CONSTRAINT phan_cong_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE CASCADE;


--
-- Name: phieu_nhap phieu_nhap_manhacungcap_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phieu_nhap
    ADD CONSTRAINT phieu_nhap_manhacungcap_foreign FOREIGN KEY ("MaNhaCungCap") REFERENCES public.nha_cung_cap("MaNhaCungCap") ON DELETE CASCADE;


--
-- Name: phieu_nhap phieu_nhap_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phieu_nhap
    ADD CONSTRAINT phieu_nhap_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE CASCADE;


--
-- Name: phieu_nhap phieu_nhap_mataikhoanduyet_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phieu_nhap
    ADD CONSTRAINT phieu_nhap_mataikhoanduyet_foreign FOREIGN KEY ("MaTaiKhoanDuyet") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE SET NULL;


--
-- Name: phieu_nhap phieu_nhap_mataikhoannhan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.phieu_nhap
    ADD CONSTRAINT phieu_nhap_mataikhoannhan_foreign FOREIGN KEY ("MaTaiKhoanNhan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE SET NULL;


--
-- Name: role_has_permissions role_has_permissions_permission_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.role_has_permissions
    ADD CONSTRAINT role_has_permissions_permission_id_foreign FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- Name: role_has_permissions role_has_permissions_role_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.role_has_permissions
    ADD CONSTRAINT role_has_permissions_role_id_foreign FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- Name: san_pham san_pham_madanhmuc_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.san_pham
    ADD CONSTRAINT san_pham_madanhmuc_foreign FOREIGN KEY ("MaDanhMuc") REFERENCES public.danh_muc("MaDanhMuc") ON DELETE RESTRICT;


--
-- Name: san_pham san_pham_manhacungcap_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.san_pham
    ADD CONSTRAINT san_pham_manhacungcap_foreign FOREIGN KEY ("MaNhaCungCap") REFERENCES public.nha_cung_cap("MaNhaCungCap") ON DELETE CASCADE;


--
-- Name: tai_khoan_vai_tro tai_khoan_vai_tro_mataikhoan_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai_khoan_vai_tro
    ADD CONSTRAINT tai_khoan_vai_tro_mataikhoan_foreign FOREIGN KEY ("MaTaiKhoan") REFERENCES public.tai__khoan("MaTaiKhoan") ON DELETE CASCADE;


--
-- Name: tai_khoan_vai_tro tai_khoan_vai_tro_mavaitro_foreign; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.tai_khoan_vai_tro
    ADD CONSTRAINT tai_khoan_vai_tro_mavaitro_foreign FOREIGN KEY ("MaVaiTro") REFERENCES public.vai_tro("MaVaiTro") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict Z0y3KbwS1zFwj96ApPcW8WhMltl0jFvx84ax7K3bLXTJwfdzbUgjI8FdDwKKWlz

