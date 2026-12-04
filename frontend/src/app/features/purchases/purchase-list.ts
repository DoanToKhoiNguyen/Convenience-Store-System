import { Component, computed, inject, signal } from '@angular/core';
import { DatePipe, DecimalPipe } from '@angular/common';
import { HttpErrorResponse } from '@angular/common/http';
import { Observable } from 'rxjs';
import { TableLazyLoadEvent, TableModule } from 'primeng/table';
import { TagModule } from 'primeng/tag';
import { ButtonModule } from 'primeng/button';
import { DialogModule } from 'primeng/dialog';
import { ConfirmDialogModule } from 'primeng/confirmdialog';
import { InputTextModule } from 'primeng/inputtext';
import { ConfirmationService } from 'primeng/api';
import { PurchaseCounts, PurchaseDetail, PurchaseOrder } from './purchase.model';
import { PurchaseService } from './purchase.service';
import { SupplierService } from '../suppliers/supplier.service';
import { SupplierItem } from '../suppliers/supplier.model';
import { AuthService } from '../../core/auth/auth.service';
import { ROLE } from '../../core/auth/roles';
import { plainEnter } from '../../core/ui/enter';
import { addDays, formatDate } from '../shifts/week.util';

type Severity = 'warn' | 'info' | 'danger' | 'success';

const STATUS: Record<number, { label: string; severity: Severity }> = {
  1: { label: 'Chờ duyệt', severity: 'warn' },
  2: { label: 'Đã duyệt', severity: 'info' },
  3: { label: 'Đã hủy', severity: 'danger' },
  4: { label: 'Đã nhận hàng', severity: 'success' },
};

@Component({
  selector: 'app-purchase-list',
  imports: [TableModule, TagModule, ButtonModule, DialogModule, ConfirmDialogModule, InputTextModule, DatePipe, DecimalPipe],
  providers: [ConfirmationService],
  template: `
    <div class="mb-4 flex flex-wrap items-start justify-between gap-3">
      <div class="flex items-start gap-3">
        <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-gradient-to-br from-amber-500 to-orange-600 text-white shadow-lg shadow-amber-500/20">
          <i class="pi pi-truck text-lg"></i>
        </div>
        <div>
          <h1 class="text-2xl font-semibold tracking-tight text-slate-800">Phiếu nhập</h1>
          <p class="text-sm text-slate-500">{{ total() }} phiếu</p>
        </div>
      </div>
      <div class="flex flex-wrap items-center gap-2">
        <p-button
          label="Tải lại"
          icon="pi pi-refresh"
          [outlined]="true"
          [loading]="loading()"
          (onClick)="load()"
        />
      </div>
    </div>

    @if (success()) {
      <div class="mb-4 flex items-start gap-3 rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800">
        <i class="pi pi-check-circle mt-0.5"></i>
        <span>{{ success() }}</span>
      </div>
    }
    @if (error()) {
      <div class="mb-4 flex items-start gap-3 rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700">
        <i class="pi pi-exclamation-circle mt-0.5"></i>
        <span>{{ error() }}</span>
      </div>
    }

    <div class="mb-4 flex flex-wrap items-center gap-2">
      <span class="mr-0.5 flex items-center gap-1.5 text-xs font-semibold uppercase tracking-wider text-slate-400">
        <i class="pi pi-filter text-[11px]"></i>
        Lọc theo trạng thái
      </span>
      @for (t of tags(); track t.label) {
        <button
          type="button"
          class="inline-flex items-center gap-1.5 rounded-full border px-3 py-1.5 text-sm font-semibold transition"
          [class]="statusFilter() === t.value
            ? 'border-indigo-500 bg-indigo-50 text-indigo-700 shadow-sm shadow-indigo-500/10'
            : 'border-slate-200 bg-white text-slate-600 hover:border-indigo-300 hover:bg-indigo-50/40'"
          (click)="chonTag(t.value)"
        >
          <i [class]="t.icon" class="text-[11px]"></i>
          {{ t.label }}
          <span
            class="rounded-full px-1.5 py-0.5 text-[11px] font-semibold leading-none"
            [class]="statusFilter() === t.value ? 'bg-indigo-100 text-indigo-700' : 'bg-slate-100 text-slate-500'"
          >
            {{ t.count }}
          </span>
        </button>
      }
    </div>

    <!-- Bộ lọc tìm kiếm -->
    <div class="mb-4 rounded-2xl border border-slate-200/70 bg-white p-3 shadow-sm">
      <div class="flex flex-wrap items-center gap-2">
        <div class="relative min-w-0 flex-1 sm:max-w-sm">
          <i class="pi pi-search pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-xs text-slate-400"></i>
          <input
            pInputText
            type="text"
            placeholder="Tìm mã phiếu hoặc tên sản phẩm..."
            class="w-full pl-8!"
            [value]="tuKhoa()"
            (input)="setTuKhoa($any($event.target).value)"
            (keydown.enter)="timNgay()"
          />
        </div>

        <select
          class="w-full rounded-lg border border-slate-300 bg-white px-3 py-2 text-sm text-slate-700 outline-none transition-colors focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100 sm:w-52"
          [value]="maNhaCungCap() ?? ''"
          (change)="setNhaCungCap($any($event.target).value)"
        >
          <option value="">Tất cả nhà cung cấp</option>
          @for (s of suppliers(); track s.MaNhaCungCap) {
            <option [value]="s.MaNhaCungCap">{{ s.TenNhaCungCap }}</option>
          }
        </select>

        <div class="flex flex-wrap items-center gap-1.5 sm:ml-auto">
          <button
            type="button"
            class="rounded-full border px-3 py-1.5 text-xs font-semibold transition"
            [class]="laHomNay()
              ? 'border-indigo-500 bg-indigo-50 text-indigo-700'
              : 'border-slate-200 bg-white text-slate-600 hover:border-indigo-300 hover:text-indigo-700'"
            (click)="chonNhanh('hom-nay')"
          >
            Hôm nay
          </button>
          <button
            type="button"
            class="rounded-full border px-3 py-1.5 text-xs font-semibold transition"
            [class]="laTuanNay()
              ? 'border-indigo-500 bg-indigo-50 text-indigo-700'
              : 'border-slate-200 bg-white text-slate-600 hover:border-indigo-300 hover:text-indigo-700'"
            (click)="chonNhanh('tuan-nay')"
          >
            Tuần này
          </button>
          <button
            type="button"
            class="rounded-full border px-3 py-1.5 text-xs font-semibold transition"
            [class]="laThangNay()
              ? 'border-indigo-500 bg-indigo-50 text-indigo-700'
              : 'border-slate-200 bg-white text-slate-600 hover:border-indigo-300 hover:text-indigo-700'"
            (click)="chonNhanh('thang-nay')"
          >
            Tháng này
          </button>
          @if (coLoc()) {
            <button
              type="button"
              class="inline-flex items-center gap-1 rounded-full px-3 py-1.5 text-xs font-semibold text-slate-500 transition hover:bg-slate-100 hover:text-slate-700"
              (click)="xoaLoc()"
            >
              <i class="pi pi-times text-[10px]"></i>
              Xóa lọc
            </button>
          }
        </div>
      </div>
      @if (laHomNay() || laTuanNay() || laThangNay()) {
        <div class="mt-2 flex items-center gap-1.5 text-xs text-slate-500">
          <i class="pi pi-calendar text-[10px] text-slate-400"></i>
          Đang lọc ngày lập: {{ tuNgay() | date: 'dd/MM/yyyy' }} – {{ denNgay() | date: 'dd/MM/yyyy' }}
        </div>
      }
    </div>

    <div class="overflow-hidden rounded-2xl border border-slate-200/70 bg-white shadow-sm">
      <div class="flex flex-wrap items-center justify-between gap-2 border-b border-slate-100 px-4 py-3.5">
        <div class="flex items-center gap-2 text-sm font-semibold text-slate-700">
          <i class="pi pi-list text-indigo-500"></i>
          Danh sách phiếu nhập
          <span class="rounded-full bg-slate-100 px-2.5 py-0.5 text-xs font-semibold text-slate-600">{{ total() }}</span>
        </div>
      </div>

      <p-table
        [value]="orders()"
        [lazy]="true"
        [paginator]="true"
        [rows]="10"
        [totalRecords]="total()"
        [first]="first()"
        [loading]="loading()"
        (onLazyLoad)="onLazyLoad($event)"
        dataKey="MaPhieuNhap"
        [expandedRowKeys]="moRong()"
        [tableStyle]="{ 'min-width': '56rem' }"
      >
        <ng-template #header>
          <tr class="bg-slate-50/80">
            <th class="px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Mã phiếu</th>
            <th class="px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Ngày lập</th>
            <th class="px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Sản phẩm</th>
            <th class="px-4 py-3 text-right! text-[11px] font-semibold uppercase tracking-wider text-slate-500">Tổng giá trị</th>
            <th class="px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Trạng thái</th>
            <th class="px-4 py-3 text-center! text-[11px] font-semibold uppercase tracking-wider text-slate-500">Thao tác</th>
          </tr>
        </ng-template>

        <ng-template #body let-o>
          <tr class="transition-colors hover:bg-indigo-100/60!">
            <td class="px-4 py-3">
              <span class="inline-flex items-center rounded-md bg-indigo-50 px-2 py-0.5 font-mono text-xs font-medium text-indigo-700">
                {{ o.MaPhieuNhap }}
              </span>
            </td>
            <td class="px-4 py-3 text-slate-600">
              <span class="inline-flex items-center gap-1.5">
                <i class="pi pi-calendar text-[11px] text-slate-400"></i>
                {{ o.NgayLap | date: 'dd/MM/yyyy HH:mm' }}
              </span>
            </td>
            <td class="px-4 py-3">
              @if (dongDau(o); as d) {
                <div class="flex items-center gap-2.5">
                  <div class="h-9 w-9 shrink-0 overflow-hidden rounded-lg bg-slate-100 ring-1 ring-slate-200/70">
                    @if (anh(d); as url) {
                      <img [src]="url" alt="" class="h-full w-full object-cover" />
                    } @else {
                      <div class="flex h-full w-full items-center justify-center text-slate-400">
                        <i class="pi pi-image text-xs"></i>
                      </div>
                    }
                  </div>
                  <div class="min-w-0">
                    <div class="max-w-[16rem] truncate font-medium text-slate-800">{{ d.TenSanPham }}</div>
                    <div class="mt-0.5 flex flex-wrap items-center gap-1.5 text-xs text-slate-500">
                      <span>SL {{ tongSoLuong(o) }}</span>
                      @if (soMatHangKhac(o) > 0) {
                        <span class="text-slate-300">·</span>
                        <button
                          type="button"
                          class="-ml-0.5 inline-flex items-center gap-1 rounded-md px-1.5 py-0.5 font-medium text-indigo-700 transition-colors hover:bg-indigo-50"
                          [attr.aria-expanded]="!!moRong()[o.MaPhieuNhap]"
                          [attr.aria-label]="moRong()[o.MaPhieuNhap] ? 'Thu gọn danh sách sản phẩm' : 'Xem thêm ' + soMatHangKhac(o) + ' mặt hàng khác'"
                          (click)="toggleChiTiet(o)"
                        >
                          <i class="pi pi-chevron-right text-[9px] transition-transform" [class.rotate-90]="moRong()[o.MaPhieuNhap]"></i>
                          {{ moRong()[o.MaPhieuNhap] ? 'Thu gọn' : soMatHangKhac(o) + ' mặt hàng khác' }}
                        </button>
                      }
                    </div>
                  </div>
                </div>
              } @else {
                <span class="text-slate-400">—</span>
              }
            </td>
            <td class="px-4 py-3 text-right! font-medium tabular-nums text-slate-800">{{ o.TongGiaTri | number: '1.0-0' }} ₫</td>
            <td class="px-4 py-3"><p-tag [value]="status(o).label" [severity]="status(o).severity" /></td>
            <td class="px-4 py-3 text-center">
              <div class="flex items-center justify-center gap-1">
                @if (!canApprove() && o.TrangThai === 2) {
                  <p-button label="Nhận hàng" size="small" [disabled]="busy()" (onClick)="openReceive(o)" />
                } @else {
                  <p-button label="Xem" size="small" [text]="true" (onClick)="openView(o)" />
                }
              </div>
            </td>
          </tr>
        </ng-template>

        <ng-template #expandedrow let-o>
          <tr>
            <td [attr.colspan]="6" class="bg-slate-50/80 px-4 py-4 sm:px-6">
              <div class="mb-3 flex flex-wrap items-center gap-2 text-sm font-medium text-slate-700">
                <i class="pi pi-box text-xs text-slate-400"></i>
                Chi tiết {{ soMatHang(o) }} mặt hàng
                <span class="rounded-full bg-white px-2 py-0.5 text-xs font-semibold text-slate-500 ring-1 ring-slate-200">
                  {{ tongSoLuong(o) }} sản phẩm
                </span>
                <button
                  type="button"
                  class="ml-auto inline-flex items-center gap-1 rounded-md px-1.5 py-0.5 text-xs font-semibold text-slate-500 transition-colors hover:bg-white hover:text-indigo-700"
                  (click)="toggleChiTiet(o)"
                >
                  <i class="pi pi-chevron-up text-[9px]"></i>
                  Thu gọn
                </button>
              </div>

              <div class="grid gap-2 sm:grid-cols-2">
                @for (d of o.chi_tiet_phieu_nhap ?? []; track d.MaChiTietPhieuNhap) {
                  <div class="flex items-center gap-3 rounded-xl border border-slate-200/70 bg-white px-3 py-2.5 shadow-sm shadow-slate-200/40">
                    <div class="h-10 w-10 shrink-0 overflow-hidden rounded-lg bg-slate-100 ring-1 ring-slate-200/70">
                      @if (anh(d); as url) {
                        <img [src]="url" alt="" class="h-full w-full object-cover" />
                      } @else {
                        <div class="flex h-full w-full items-center justify-center text-slate-400">
                          <i class="pi pi-image text-xs"></i>
                        </div>
                      }
                    </div>
                    <div class="min-w-0 flex-1">
                      <div class="truncate text-sm font-medium text-slate-800">{{ d.TenSanPham }}</div>
                      <div class="mt-1 flex flex-wrap items-center gap-1.5 text-xs text-slate-500">
                        <span class="inline-flex items-center rounded-md bg-indigo-50 px-1.5 py-0.5 font-semibold text-indigo-700">SL {{ d.SoLuong }}</span>
                        @if (giamSoVoiDat(d)) {
                          <span class="text-[11px] text-slate-400">(đặt {{ d.SoLuongDat }})</span>
                        }
                        <span class="text-slate-300">·</span>
                        <span>{{ d.DonGia | number: '1.0-0' }} ₫/sp</span>
                      </div>
                    </div>
                    <div class="shrink-0 text-right text-sm font-semibold tabular-nums text-slate-800">
                      {{ d.TongGia | number: '1.0-0' }} ₫
                    </div>
                  </div>
                }
              </div>
            </td>
          </tr>
        </ng-template>

        <ng-template #emptymessage>
          <tr>
            <td colspan="6" class="px-4 py-12">
              @if (loading()) {
                <div class="flex flex-col items-center gap-2 text-slate-400">
                  <i class="pi pi-spin pi-spinner text-2xl text-indigo-500"></i>
                  <span class="text-sm">Đang tải...</span>
                </div>
              } @else {
                <div class="flex flex-col items-center gap-2 text-slate-400">
                  <div class="flex h-12 w-12 items-center justify-center rounded-full bg-slate-100">
                    <i class="pi pi-inbox text-xl"></i>
                  </div>
                  <span class="text-sm text-slate-500">
                    {{ coLoc() ? 'Không có phiếu khớp bộ lọc.' : statusFilter() !== null ? 'Không có phiếu ở trạng thái này.' : 'Chưa có phiếu nhập nào.' }}
                  </span>
                </div>
              }
            </td>
          </tr>
        </ng-template>
      </p-table>
    </div>

    <p-dialog
      [header]="dialogTitle()"
      [modal]="true"
      [visible]="!!selected()"
      (visibleChange)="!$event && selected.set(null)"
      (keydown.enter)="onEnter($event)"
      [style]="{ width: mode() === 'receive' ? '48rem' : '42rem', maxWidth: '94vw' }"
    >
      @if (selected(); as o) {
        <div class="mb-3 rounded-xl border border-slate-200/70 bg-slate-50/60 p-3">
          <div class="mb-2.5 flex flex-wrap items-center gap-1.5 border-b border-slate-200/70 pb-2.5 text-sm text-slate-600">
            <i class="pi pi-building text-xs text-slate-400"></i>
            Nhà cung cấp: <b class="text-slate-800">{{ o.nha_cung_cap?.TenNhaCungCap ?? '—' }}</b>
          </div>
          <div class="grid gap-x-4 gap-y-2.5 text-sm sm:grid-cols-2">
            @for (t of thongTin(); track t.label) {
              <div class="flex items-start gap-2">
                <i [class]="t.icon" class="mt-0.5 text-[11px] text-slate-400"></i>
                <div class="min-w-0">
                  <div class="text-[10px] font-semibold uppercase tracking-wider text-slate-400">{{ t.label }}</div>
                  <div class="truncate text-slate-700">{{ t.value }}</div>
                </div>
              </div>
            }
          </div>
        </div>

        @if (mode() === 'receive') {
          <div class="mb-3 flex items-start gap-2 rounded-xl border border-amber-200 bg-amber-50 px-3 py-2 text-xs text-amber-800">
            <i class="pi pi-calendar-plus mt-0.5 text-[11px]"></i>
            <span>Nhập hạn sử dụng in trên bao bì cho từng dòng (để trống nếu hàng không có hạn). Hạn sử dụng phải còn nhiều hơn số ngày cảnh báo của sản phẩm — mỗi dòng tạo một lô riêng. Nếu nhà cung cấp giao thiếu, giảm <b>Số lượng nhận</b> (chỉ giảm, không tăng so với số đặt).</span>
          </div>
        }

        <div class="overflow-hidden rounded-xl border border-slate-200/70">
          <table class="w-full text-sm">
            <thead class="bg-slate-50/80">
              <tr class="border-b border-slate-100 text-[11px] uppercase tracking-wider text-slate-500">
                @if (mode() === 'view') {
                  <th class="px-4 py-2 text-left font-semibold">Lô</th>
                }
                <th class="px-4 py-2 text-left font-semibold">Sản phẩm</th>
                <th class="px-4 py-2 text-right font-semibold">{{ mode() === 'receive' ? 'SL nhận' : 'SL' }}</th>
                <th class="px-4 py-2 text-right font-semibold">Đơn giá</th>
                <th class="px-4 py-2 text-right font-semibold">Thành tiền</th>
                @if (mode() === 'receive') {
                  <th class="px-4 py-2 text-left font-semibold">Hạn sử dụng</th>
                }
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100">
              @for (d of o.chi_tiet_phieu_nhap ?? []; track d.MaChiTietPhieuNhap) {
                <tr class="transition-colors hover:bg-indigo-50/40">
                  @if (mode() === 'view') {
                    <td class="px-4 py-2 text-slate-600">{{ d.lo_hang ? d.lo_hang.MaLo : '—' }}</td>
                  }
                  <td class="px-4 py-2">
                    <div class="flex items-center gap-2">
                      <div class="h-8 w-8 shrink-0 overflow-hidden rounded-md bg-slate-100 ring-1 ring-slate-200/70">
                        @if (anh(d); as url) {
                          <img [src]="url" alt="" class="h-full w-full object-cover" />
                        } @else {
                          <div class="flex h-full w-full items-center justify-center text-slate-400">
                            <i class="pi pi-image text-[10px]"></i>
                          </div>
                        }
                      </div>
                      <span class="text-slate-700">{{ d.TenSanPham }}</span>
                    </div>
                  </td>
                  <td class="px-4 py-2 text-right tabular-nums text-slate-700">
                    @if (mode() === 'receive') {
                      <input
                        type="number"
                        min="1"
                        step="1"
                        [max]="d.SoLuong"
                        [value]="rawNhan(d)"
                        (input)="setSoLuongNhan(d, $any($event.target).value)"
                        (blur)="chuanHoaSoLuong(d)"
                        [class]="
                          'w-20 rounded-lg border px-2 py-1 text-right text-sm outline-none transition-colors focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100' +
                          (soNhanHopLe(d) ? ' border-slate-300' : ' border-red-400 ring-2 ring-red-100')
                        "
                      />
                      @if (daGiam(d)) {
                        <div class="mt-1 text-[11px] text-amber-600">Đặt {{ d.SoLuong }}</div>
                      }
                    } @else {
                      {{ d.SoLuong }}
                      @if (giamSoVoiDat(d)) {
                        <div class="text-[11px] font-normal text-slate-400">đặt {{ d.SoLuongDat }}</div>
                      }
                    }
                  </td>
                  <td class="px-4 py-2 text-right tabular-nums text-slate-700">{{ d.DonGia | number: '1.0-0' }}</td>
                  <td class="px-4 py-2 text-right tabular-nums text-slate-800">{{ thanhTien(d) | number: '1.0-0' }}</td>

                  @if (mode() === 'receive') {
                    <td class="px-4 py-2 align-top">
                      <input
                        type="date"
                        [class]="
                          'rounded-lg border px-2 py-1 text-sm outline-none transition-colors focus:border-indigo-400 focus:ring-2 focus:ring-indigo-100' +
                          (loiHan(d) ? ' border-red-400 ring-2 ring-red-100' : ' border-slate-300')
                        "
                        [min]="minHan(d)"
                        [value]="dates()[d.MaChiTietPhieuNhap] ?? ''"
                        (input)="setDate(d.MaChiTietPhieuNhap, $any($event.target).value)"
                      />
                      @if (nguongHSD(d) > 0) {
                        <p class="mt-1 text-[11px]" [class]="loiHan(d) ? 'font-medium text-red-600' : 'text-slate-400'">
                          @if (loiHan(d); as loi) {
                            {{ loi }}
                          } @else {
                            Nhận được lô còn nhiều hơn {{ nguongHSD(d) }} ngày (từ {{ minHan(d) | date: 'dd/MM/yyyy' }})
                          }
                        </p>
                      }
                    </td>
                  }
                </tr>
              }
            </tbody>
          </table>
        </div>

        <div class="mt-3 flex items-center justify-end gap-2 text-sm">
          <span class="text-slate-500">Tổng:</span>
          <span class="text-base font-semibold tabular-nums text-indigo-700">{{ tongHienThi(o) | number: '1.0-0' }} ₫</span>
        </div>
      }

      <ng-template #footer>
        @if (selected(); as o) {
          @if (mode() === 'view' && canApprove()) {
            @if (o.TrangThai === 1 || o.TrangThai === 2) {
              <p-button
                label="Hủy phiếu"
                icon="pi pi-times"
                severity="danger"
                [text]="true"
                [disabled]="busy()"
                (onClick)="cancel(o)"
              />
            }
            @if (o.TrangThai === 1) {
              <p-button
                label="Duyệt phiếu"
                icon="pi pi-check"
                severity="success"
                [loading]="busy()"
                [disabled]="busy()"
                (onClick)="approve(o)"
              />
            }
            @if (o.TrangThai === 2) {
              <p-button
                label="Nhận hàng"
                icon="pi pi-truck"
                [disabled]="busy()"
                (onClick)="openReceive(o)"
              />
            }
          }
        }

        <p-button label="Đóng" [text]="true" (onClick)="selected.set(null)" />

        @if (mode() === 'receive') {
          <p-button
            label="Xác nhận nhận hàng"
            icon="pi pi-check"
            [disabled]="!canConfirm() || busy()"
            [loading]="busy()"
            (onClick)="confirmReceive()"
          />
        }
      </ng-template>
    </p-dialog>

    <p-confirmdialog />
  `,
})
export class PurchaseList {
  private service = inject(PurchaseService);
  private supplierService = inject(SupplierService);

  private auth = inject(AuthService);
  private confirm = inject(ConfirmationService);
  // Chỉ chủ và quản lý được duyệt, hủy. Nhân viên chỉ xem và nhận hàng.
  readonly canApprove = computed(() => this.auth.hasAnyRole([ROLE.OWNER, ROLE.MANAGER]));

  readonly orders = signal<PurchaseOrder[]>([]);
  readonly total = signal(0);
  readonly loading = signal(false);
  readonly busy = signal(false);
  readonly error = signal<string | null>(null);
  readonly success = signal<string | null>(null);

  readonly counts = signal<PurchaseCounts>({ tong: 0, cho_duyet: 0, cho_nhan: 0, da_huy: 0, da_nhan: 0 });
  readonly statusFilter = signal<number | null>(null);
  readonly first = signal(0);

  // Bộ lọc tìm kiếm
  readonly suppliers = signal<SupplierItem[]>([]);
  readonly tuKhoa = signal('');
  readonly maNhaCungCap = signal<number | null>(null);
  readonly tuNgay = signal<string | null>(null);
  readonly denNgay = signal<string | null>(null);
  private debounceTimer?: ReturnType<typeof setTimeout>;

  readonly coLoc = computed(
    () =>
      !!this.tuKhoa().trim() ||
      this.maNhaCungCap() !== null ||
      this.tuNgay() !== null ||
      this.denNgay() !== null,
  );

  readonly laHomNay = computed(() => {
    const r = this.homNay();
    return this.tuNgay() === r.tu && this.denNgay() === r.den;
  });

  readonly laTuanNay = computed(() => {
    const r = this.khoangTuanNay();
    return this.tuNgay() === r.tu && this.denNgay() === r.den;
  });

  readonly laThangNay = computed(() => {
    const r = this.khoangThangNay();
    return this.tuNgay() === r.tu && this.denNgay() === r.den;
  });

  readonly selected = signal<PurchaseOrder | null>(null);
  readonly mode = signal<'view' | 'receive'>('view');
  readonly dates = signal<Record<number, string>>({});
  // Số lượng thực nhận theo từng dòng (raw string để người dùng đang gõ dở không bị nhảy số)
  readonly soLuongNhan = signal<Record<number, string>>({});
  readonly today = formatDate(new Date());

  // Dòng nào đang mở phần chi tiết sản phẩm (chỉ dành cho phiếu có từ 2 mặt hàng)
  readonly moRong = signal<Record<string, boolean>>({});

  private page = 1;
  private lanYeuCau = 0;

  constructor() {
    this.supplierService.list().subscribe({
      next: (list) => this.suppliers.set(list),
      error: () => this.suppliers.set([]),
    });
  }

  readonly dialogTitle = computed(() => {
    const id = this.selected()?.MaPhieuNhap;
    return this.mode() === 'receive' ? `Nhận hàng - phiếu ${id}` : `Chi tiết phiếu ${id}`;
  });

  // Thông tin đầu phiếu: ngày lập, ngày nhận, người lập / duyệt / nhận
  readonly thongTin = computed(() => {
    const o = this.selected();
    if (!o) return [];
    return [
      { icon: 'pi pi-calendar', label: 'Ngày lập', value: this.dinhDangNgay(o.NgayLap) },
      { icon: 'pi pi-calendar-check', label: 'Ngày nhận', value: this.dinhDangNgay(o.NgayNhan) },
      { icon: 'pi pi-user', label: 'Người lập phiếu', value: o.taikhoan?.HoTen ?? '—' },
      { icon: 'pi pi-verified', label: 'Người duyệt phiếu', value: o.nguoi_duyet?.HoTen ?? '—' },
      { icon: 'pi pi-inbox', label: 'Người nhận hàng', value: o.nguoi_nhan?.HoTen ?? '—' },
    ];
  });

  // Cột "Sản phẩm" của danh sách: mặt hàng đầu tiên kèm ảnh và tổng số lượng
  dongDau(o: PurchaseOrder): PurchaseDetail | null {
    return o.chi_tiet_phieu_nhap?.[0] ?? null;
  }

  anh(d: PurchaseDetail | null): string | null {
    return d?.san_pham?.hinh_anh_url ?? null;
  }

  tongSoLuong(o: PurchaseOrder): number {
    return (o.chi_tiet_phieu_nhap ?? []).reduce((s, d) => s + Number(d.SoLuong), 0);
  }

  soMatHang(o: PurchaseOrder): number {
    return o.chi_tiet_phieu_nhap?.length ?? 0;
  }

  soMatHangKhac(o: PurchaseOrder): number {
    return Math.max(this.soMatHang(o) - 1, 0);
  }

  toggleChiTiet(o: PurchaseOrder) {
    const key = o.MaPhieuNhap;
    this.moRong.update((e) => {
      const next = { ...e };
      if (next[key]) delete next[key];
      else next[key] = true;
      return next;
    });
  }

  private dinhDangNgay(v?: string | null): string {
    if (!v) return '—';
    const d = new Date(String(v).replace(' ', 'T'));
    if (Number.isNaN(d.getTime())) return v;
    const p = (n: number) => String(n).padStart(2, '0');
    return `${p(d.getDate())}/${p(d.getMonth() + 1)}/${d.getFullYear()} ${p(d.getHours())}:${p(d.getMinutes())}`;
  }

  // Tag trạng thái: chỉ hiện trạng thái có phiếu (hoặc đang được chọn)
  readonly tags = computed(() => {
    const c = this.counts();
    const all: { value: number | null; label: string; count: number; icon: string }[] = [
      { value: null, label: 'Tất cả', count: c.tong, icon: 'pi pi-list' },
      { value: 1, label: 'Chờ duyệt', count: c.cho_duyet, icon: 'pi pi-clock' },
      { value: 2, label: 'Chờ nhận hàng', count: c.cho_nhan, icon: 'pi pi-inbox' },
      { value: 4, label: 'Đã nhận hàng', count: c.da_nhan, icon: 'pi pi-check-circle' },
      { value: 3, label: 'Đã hủy', count: c.da_huy, icon: 'pi pi-times-circle' },
    ];

    return all.filter((t) => t.value === null || t.count > 0 || this.statusFilter() === t.value);
  });

  readonly canConfirm = computed(() => {
    const lines = this.selected()?.chi_tiet_phieu_nhap ?? [];
    return lines.length > 0 && lines.every((l) => !this.loiHan(l) && this.soNhanHopLe(l));
  });

  status(o: PurchaseOrder) {
    return STATUS[o.TrangThai] ?? { label: 'Không rõ', severity: 'info' as Severity };
  }

  chonTag(value: number | null) {
    if (this.statusFilter() === value) return;
    this.statusFilter.set(value);
    this.veTrangDau();
  }

  setTuKhoa(v: string) {
    this.tuKhoa.set(v);
    this.choGoTim();
  }

  timNgay() {
    clearTimeout(this.debounceTimer);
    this.veTrangDau();
  }

  setNhaCungCap(v: string) {
    this.maNhaCungCap.set(v ? Number(v) : null);
    this.veTrangDau();
  }

  chonNhanh(k: 'hom-nay' | 'tuan-nay' | 'thang-nay') {
    const r = k === 'hom-nay' ? this.homNay() : k === 'tuan-nay' ? this.khoangTuanNay() : this.khoangThangNay();
    this.tuNgay.set(r.tu);
    this.denNgay.set(r.den);
    clearTimeout(this.debounceTimer);
    this.veTrangDau();
  }

  xoaLoc() {
    this.tuKhoa.set('');
    this.maNhaCungCap.set(null);
    this.tuNgay.set(null);
    this.denNgay.set(null);
    clearTimeout(this.debounceTimer);
    this.veTrangDau();
  }

  private choGoTim() {
    clearTimeout(this.debounceTimer);
    this.debounceTimer = setTimeout(() => this.veTrangDau(), 200);
  }

  private veTrangDau() {
    this.first.set(0);
    this.page = 1;
    this.load();
  }

  private ymd(d: Date): string {
    const p = (n: number) => String(n).padStart(2, '0');
    return `${d.getFullYear()}-${p(d.getMonth() + 1)}-${p(d.getDate())}`;
  }

  private homNay(): { tu: string; den: string } {
    const t = this.ymd(new Date());
    return { tu: t, den: t };
  }

  private khoangTuanNay(): { tu: string; den: string } {
    const now = new Date();
    const lechThuHai = (now.getDay() + 6) % 7;
    const tu = new Date(now.getFullYear(), now.getMonth(), now.getDate() - lechThuHai);
    const den = new Date(tu.getFullYear(), tu.getMonth(), tu.getDate() + 6);
    return { tu: this.ymd(tu), den: this.ymd(den) };
  }

  private khoangThangNay(): { tu: string; den: string } {
    const n = new Date();
    return {
      tu: this.ymd(new Date(n.getFullYear(), n.getMonth(), 1)),
      den: this.ymd(new Date(n.getFullYear(), n.getMonth() + 1, 0)),
    };
  }

  onLazyLoad(e: TableLazyLoadEvent) {
    this.first.set(e.first ?? 0);
    this.page = Math.floor((e.first ?? 0) / (e.rows ?? 10)) + 1;
    this.load();
  }

  load() {
    const lanGui = ++this.lanYeuCau;
    this.loading.set(true);
    this.service
      .list(this.page, {
        trangThai: this.statusFilter(),
        tuNgay: this.tuNgay(),
        denNgay: this.denNgay(),
        maNhaCungCap: this.maNhaCungCap(),
        tim: this.tuKhoa().trim() || null,
      })
      .subscribe({
      next: (p) => {
        // Bỏ qua phản hồi cũ khi đã có yêu cầu mới hơn (gõ nhanh, đổi bộ lọc liên tiếp)
        if (lanGui !== this.lanYeuCau) return;
        this.orders.set(p.data ?? []);
        this.total.set(p.total ?? 0);
        if (p.counts) this.counts.set(p.counts);
        this.loading.set(false);
      },
      error: (e) => {
        if (lanGui !== this.lanYeuCau) return;
        this.loading.set(false);
        this.fail(e, 'Không tải được danh sách phiếu nhập.');
      },
    });
  }

  openView(o: PurchaseOrder) {
    this.mode.set('view');
    this.selected.set(o);
  }

  openReceive(o: PurchaseOrder) {
    this.dates.set({});
    const soLuong: Record<number, string> = {};
    for (const l of o.chi_tiet_phieu_nhap ?? []) {
      soLuong[l.MaChiTietPhieuNhap] = String(l.SoLuong);
    }
    this.soLuongNhan.set(soLuong);
    this.mode.set('receive');
    this.selected.set(o);
  }

  setDate(id: number, value: string) {
    this.dates.update((d) => ({ ...d, [id]: value }));
  }

  rawNhan(d: PurchaseDetail): string {
    return this.soLuongNhan()[d.MaChiTietPhieuNhap] ?? String(d.SoLuong);
  }

  nhanCua(d: PurchaseDetail): number {
    const n = Math.trunc(Number(this.rawNhan(d)));
    return Number.isFinite(n) ? n : 0;
  }

  setSoLuongNhan(d: PurchaseDetail, value: string) {
    this.soLuongNhan.update((m) => ({ ...m, [d.MaChiTietPhieuNhap]: value }));
  }

  // Rời ô nhập: kẹp về khoảng 1..số đặt
  chuanHoaSoLuong(d: PurchaseDetail) {
    const soDat = Number(d.SoLuong);
    const raw = this.rawNhan(d).trim();
    const n = raw === '' ? NaN : Math.trunc(Number(raw));
    const chuan = Number.isFinite(n) ? Math.min(Math.max(n, 1), soDat) : soDat;
    this.soLuongNhan.update((m) => ({ ...m, [d.MaChiTietPhieuNhap]: String(chuan) }));
  }

  soNhanHopLe(d: PurchaseDetail): boolean {
    const n = Number(this.rawNhan(d));
    return Number.isInteger(n) && n >= 1 && n <= Number(d.SoLuong);
  }

  daGiam(d: PurchaseDetail): boolean {
    return this.nhanCua(d) < Number(d.SoLuong);
  }

  // Phiếu đã nhận: số lượng đã bị giảm so với số đặt
  giamSoVoiDat(d: PurchaseDetail): boolean {
    return d.SoLuongDat != null && Number(d.SoLuongDat) > Number(d.SoLuong);
  }

  thanhTien(d: PurchaseDetail): number {
    return this.mode() === 'receive'
      ? this.nhanCua(d) * Number(d.DonGia)
      : Number(d.TongGia);
  }

  tongHienThi(o: PurchaseOrder): number {
    if (this.mode() !== 'receive') return Number(o.TongGiaTri);
    return (o.chi_tiet_phieu_nhap ?? []).reduce((s, d) => s + this.nhanCua(d) * Number(d.DonGia), 0);
  }

  // Số ngày cảnh báo hạn dùng của sản phẩm trên dòng nhận hàng
  nguongHSD(d: PurchaseDetail): number {
    const n = Number(d.san_pham?.CanhBaoHSD ?? 0);
    return n > 0 ? n : 0;
  }

  // HSD sớm nhất được nhận: phải còn NHIỀU HƠN số ngày cảnh báo
  minHan(d: PurchaseDetail): string {
    const n = this.nguongHSD(d);
    return n > 0 ? addDays(this.today, n + 1) : this.today;
  }

  loiHan(d: PurchaseDetail): string | null {
    const v = this.dates()[d.MaChiTietPhieuNhap];
    const n = this.nguongHSD(d);
    if (!v || n <= 0) return null;

    const [y, m, day] = v.split('-').map(Number);
    const now = new Date();
    const homNay = Date.UTC(now.getFullYear(), now.getMonth(), now.getDate());
    const conLai = Math.round((Date.UTC(y, m - 1, day) - homNay) / 86400000);

    return conLai > n ? null : `Chỉ còn ${conLai} ngày, phải nhiều hơn ${n} ngày cảnh báo.`;
  }

  approve(o: PurchaseOrder) {
    this.confirm.confirm({
      header: 'Duyệt phiếu nhập',
      message: `Duyệt phiếu nhập ${o.MaPhieuNhap}?`,
      icon: 'pi pi-check-circle',
      acceptLabel: 'Duyệt',
      rejectLabel: 'Hủy',
      accept: () =>
        this.run(this.service.approve(o.MaPhieuNhap), 'Đã duyệt phiếu nhập.', () =>
          this.selected.set(null),
        ),
    });
  }

  cancel(o: PurchaseOrder) {
    this.confirm.confirm({
      header: 'Hủy phiếu nhập',
      message: `Hủy phiếu nhập ${o.MaPhieuNhap}?`,
      icon: 'pi pi-exclamation-triangle',
      acceptLabel: 'Hủy phiếu',
      rejectLabel: 'Không',
      accept: () =>
        this.run(this.service.cancel(o.MaPhieuNhap), 'Đã hủy phiếu nhập.', () =>
          this.selected.set(null),
        ),
    });
  }

  onEnter(e: Event) {
    if (!plainEnter(e) || this.mode() !== 'receive' || !this.canConfirm() || this.busy()) return;
    e.preventDefault();
    this.confirmReceive();
  }

  confirmReceive() {
    const o = this.selected();
    if (!o) return;
    const items = (o.chi_tiet_phieu_nhap ?? []).map((l) => ({
      MaChiTietPhieuNhap: l.MaChiTietPhieuNhap,
      SoLuongNhan: this.nhanCua(l),
      HanSuDung: this.dates()[l.MaChiTietPhieuNhap] || null,
    }));
    this.run(this.service.receive(o.MaPhieuNhap, items), 'Đã nhận hàng và cộng tồn kho.', () =>
      this.selected.set(null),
    );
  }

  private run(request: Observable<unknown>, okMessage: string, after?: () => void) {
    this.busy.set(true);
    this.error.set(null);
    this.success.set(null);
    request.subscribe({
      next: () => {
        this.busy.set(false);
        this.success.set(okMessage);
        after?.();
        this.load();
      },
      error: (e) => {
        this.busy.set(false);
        this.fail(e, 'Thao tác thất bại.');
        // Phiếu có thể vừa bị người khác đổi trạng thái — tải lại để thấy trạng thái thật
        this.load();
      },
    });
  }

  private fail(e: HttpErrorResponse, fallback: string) {
    this.error.set(e.error?.message ?? fallback);
  }
}