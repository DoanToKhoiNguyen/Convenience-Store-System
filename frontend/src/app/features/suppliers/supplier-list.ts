import { Component, computed, inject, signal } from '@angular/core';
import { FormBuilder, FormsModule, ReactiveFormsModule, Validators } from '@angular/forms';
import { HttpErrorResponse } from '@angular/common/http';
import { RouterLink } from '@angular/router';
import { TableModule } from 'primeng/table';
import { TooltipModule } from 'primeng/tooltip';
import { ButtonModule } from 'primeng/button';
import { CheckboxModule } from 'primeng/checkbox';
import { DialogModule } from 'primeng/dialog';
import { InputTextModule } from 'primeng/inputtext';
import { SelectModule } from 'primeng/select';
import { TagModule } from 'primeng/tag';
import { ConfirmService } from '../../core/ui/confirm.service';
import { plainEnter } from '../../core/ui/enter';
import { Category } from '../categories/category.model';
import { CategoryService } from '../categories/category.service';
import { SupplierItem, SupplierProduct } from './supplier.model';
import { SupplierService } from './supplier.service';

const normalize = (s: string) =>
  s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').toLowerCase();

@Component({
  selector: 'app-supplier-list',
  imports: [
    ReactiveFormsModule,
    FormsModule,
    RouterLink,
    TableModule,
    ButtonModule,
    CheckboxModule,
    DialogModule,
    InputTextModule,
    SelectModule,
    TagModule,
    TooltipModule,
  ],
  template: `
    <div class="mb-4 flex flex-wrap items-start justify-between gap-3">
      <div class="flex items-start gap-3">
        <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-2xl bg-gradient-to-br from-amber-500 to-orange-600 text-white shadow-lg shadow-amber-500/20">
          <i class="pi pi-building text-lg"></i>
        </div>
        <div>
          <h1 class="text-2xl font-semibold tracking-tight text-slate-800">Nhà cung cấp</h1>
          <p class="text-sm text-slate-500">{{ filtered().length }} / {{ suppliers().length }} nhà cung cấp</p>
        </div>
      </div>

      <div class="flex flex-wrap items-center gap-2">
        <div class="w-full sm:w-80">
          <input
            pInputText
            type="text"
            placeholder="Tìm theo tên, địa chỉ, số điện thoại, danh mục..."
            class="w-full"
            [value]="keyword()"
            (input)="keyword.set($any($event.target).value)"
          />
        </div>
        <button
          type="button"
          class="inline-flex shrink-0 items-center gap-2 rounded-xl bg-gradient-to-br from-indigo-500 to-violet-600 px-4 py-2.5 text-sm font-semibold text-white shadow-lg shadow-indigo-500/25 transition hover:from-indigo-600 hover:to-violet-700 hover:shadow-indigo-500/35 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-indigo-400 focus-visible:ring-offset-2 active:scale-[0.98]"
          (click)="openCreate()"
        >
          <i class="pi pi-plus text-xs"></i>
          Thêm nhà cung cấp
        </button>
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
        Lọc
      </span>
      <div class="w-full sm:w-64">
        <p-select
          [options]="categoryOptions()"
          optionLabel="label"
          optionValue="value"
          [ngModel]="categoryFilter()"
          (ngModelChange)="onCategoryFilter($event)"
          placeholder="Tất cả danh mục"
          styleClass="w-full"
        />
      </div>
      <div class="w-full sm:w-56">
        <p-select
          [options]="statusOptions"
          optionLabel="label"
          optionValue="value"
          [ngModel]="statusFilter()"
          (ngModelChange)="statusFilter.set($event)"
          placeholder="Trạng thái"
          styleClass="w-full"
        />
      </div>
    </div>

    <div class="overflow-hidden rounded-2xl border border-slate-200/70 bg-white shadow-sm">
      <div class="flex flex-wrap items-center justify-between gap-2 border-b border-slate-100 px-4 py-3.5">
        <div class="flex items-center gap-2 text-sm font-semibold text-slate-700">
          <i class="pi pi-list text-indigo-500"></i>
          Danh sách nhà cung cấp
          <span class="rounded-full bg-slate-100 px-2.5 py-0.5 text-xs font-semibold text-slate-600">{{ filtered().length }}</span>
        </div>
        @if (hasFilter()) {
          <button
            type="button"
            class="inline-flex items-center gap-1.5 rounded-lg px-2 py-1 text-xs font-semibold text-slate-500 transition hover:bg-slate-100 hover:text-slate-700"
            (click)="clearFilters()"
          >
            <i class="pi pi-times text-[10px]"></i>
            Bỏ bộ lọc
          </button>
        }
      </div>

      <p-table
        [value]="filtered()"
        [loading]="loading()"
        [paginator]="true"
        [rows]="10"
        dataKey="MaNhaCungCap"
        [tableStyle]="{ 'min-width': '64rem' }"
      >
        <ng-template #header>
          <tr class="bg-slate-50/80">
            <th class="min-w-[15rem] px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Tên nhà cung cấp</th>
            <th class="min-w-[13rem] px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Danh mục cung cấp</th>
            <th class="min-w-[16rem] px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Địa chỉ</th>
            <th class="min-w-[10rem] px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Số điện thoại</th>
            <th class="min-w-[9rem] px-4 py-3 text-[11px] font-semibold uppercase tracking-wider text-slate-500">Trạng thái</th>
            <th class="w-28 px-4 py-3 text-right! text-[11px] font-semibold uppercase tracking-wider text-slate-500">Thao tác</th>
          </tr>
        </ng-template>

        <ng-template #body let-s>
          <tr class="transition-colors hover:bg-indigo-100/60!">
            <td class="whitespace-normal! px-4 py-3">
              <div class="flex items-start gap-2.5">
                <div class="mt-0.5 flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-indigo-50 text-indigo-600">
                  <i class="pi pi-building text-xs"></i>
                </div>
                <span class="font-medium text-slate-800">{{ s.TenNhaCungCap }}</span>
              </div>
            </td>
            <td class="whitespace-normal! px-4 py-3">
              <div class="flex flex-wrap gap-1">
                @for (c of s.danh_muc ?? []; track c.MaDanhMuc) {
                  <span class="rounded-full bg-indigo-50 px-2.5 py-0.5 text-xs font-medium text-indigo-700">
                    {{ c.TenDanhMuc }}
                  </span>
                } @empty {
                  <span class="text-xs text-slate-400">—</span>
                }
              </div>
            </td>
            <td class="whitespace-normal! px-4 py-3">
              <div class="flex items-start gap-1.5 text-slate-600">
                <i class="pi pi-map-marker mt-0.5 shrink-0 text-[11px] text-slate-400"></i>
                <span>{{ s.DiaChi }}</span>
              </div>
            </td>
            <td class="whitespace-nowrap px-4 py-3">
              <div class="flex items-center gap-1.5 tabular-nums text-slate-600">
                <i class="pi pi-phone shrink-0 text-[11px] text-slate-400"></i>
                <span>{{ s.SoDienThoai }}</span>
              </div>
            </td>
            <td class="whitespace-nowrap px-4 py-3">
              <p-tag
                [value]="isHidden(s) ? 'Ngừng hợp tác' : 'Đang hợp tác'"
                [severity]="isHidden(s) ? 'secondary' : 'success'"
              />
            </td>
            <td class="px-4 py-3 text-right">
              <div class="flex justify-end gap-1">
                <p-button
                  icon="pi pi-box"
                  size="small"
                  [text]="true"
                  [rounded]="true"
                  ariaLabel="Sản phẩm đã cung cấp"
                  pTooltip="Sản phẩm đã cung cấp"
                  tooltipPosition="top"
                  (onClick)="openProducts(s)"
                />
                <p-button
                  icon="pi pi-pencil"
                  size="small"
                  [text]="true"
                  [rounded]="true"
                  ariaLabel="Sửa nhà cung cấp"
                  pTooltip="Sửa"
                  tooltipPosition="top"
                  (onClick)="openEdit(s)"
                />
                @if (isHidden(s)) {
                  <p-button
                    icon="pi pi-replay"
                    size="small"
                    severity="success"
                    [text]="true"
                    [rounded]="true"
                    [disabled]="busy()"
                    ariaLabel="Hợp tác lại"
                    pTooltip="Hợp tác lại"
                    tooltipPosition="top"
                    (onClick)="restore(s)"
                  />
                } @else {
                  <p-button
                    icon="pi pi-trash"
                    size="small"
                    severity="danger"
                    [text]="true"
                    [rounded]="true"
                    [disabled]="busy()"
                    ariaLabel="Xóa nhà cung cấp"
                    pTooltip="Xóa"
                    tooltipPosition="top"
                    (onClick)="remove(s)"
                  />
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
                    {{ suppliers().length > 0 ? 'Không có nhà cung cấp phù hợp bộ lọc.' : 'Chưa có nhà cung cấp nào.' }}
                  </span>
                </div>
              }
            </td>
          </tr>
        </ng-template>
      </p-table>
    </div>

    <p-dialog
      [header]="editing() ? 'Sửa nhà cung cấp' : 'Thêm nhà cung cấp'"
      [modal]="true"
      [visible]="dialogOpen()"
      (visibleChange)="dialogOpen.set($event)"
      (keydown.enter)="onEnter($event)"
      [style]="{ width: '34rem', maxWidth: '94vw' }"
    >
      <form [formGroup]="form" class="space-y-4">
        @if (formError()) {
          <div class="flex items-start gap-2 rounded-xl border border-red-200 bg-red-50 px-3 py-2 text-sm text-red-700">
            <i class="pi pi-exclamation-circle mt-0.5 text-red-500"></i>
            <span>{{ formError() }}</span>
          </div>
        }

        <!-- Thông tin nhà cung cấp -->
        <div class="space-y-3 rounded-2xl border border-slate-200/70 bg-slate-50/60 p-4">
          <div class="flex items-center gap-2 text-sm font-semibold text-slate-700">
            <i class="pi pi-building text-indigo-500"></i>
            Thông tin nhà cung cấp
          </div>

          <div>
            <label class="mb-1.5 block text-sm font-medium text-slate-700">
              Tên nhà cung cấp <span class="text-red-500">*</span>
            </label>
            <input
              pInputText
              formControlName="TenNhaCungCap"
              class="w-full"
              placeholder="Ví dụ: Công ty TNHH Thực phẩm ABC"
            />
          </div>

          <div>
            <label class="mb-1.5 block text-sm font-medium text-slate-700">
              Địa chỉ <span class="text-red-500">*</span>
            </label>
            <input
              pInputText
              formControlName="DiaChi"
              class="w-full"
              placeholder="Số nhà, đường, phường/xã, quận/huyện"
            />
          </div>

          <div>
            <label class="mb-1.5 block text-sm font-medium text-slate-700">
              Số điện thoại <span class="text-red-500">*</span>
            </label>
            <div class="relative">
              <i class="pi pi-phone pointer-events-none absolute left-3 top-1/2 -translate-y-1/2 text-sm text-slate-400"></i>
              <input
                pInputText
                formControlName="SoDienThoai"
                class="w-full pl-9!"
                placeholder="Ví dụ: 0901 234 567"
              />
            </div>
            @if (form.controls.SoDienThoai.touched && form.controls.SoDienThoai.hasError('pattern')) {
              <small class="mt-1 flex items-center gap-1.5 text-red-600">
                <i class="pi pi-exclamation-circle text-xs"></i>
                Số điện thoại không hợp lệ.
              </small>
            }
          </div>
        </div>

        <!-- Danh mục cung cấp -->
        <div class="space-y-3 rounded-2xl border border-slate-200/70 bg-slate-50/60 p-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <div class="flex items-center gap-2 text-sm font-semibold text-slate-700">
              <i class="pi pi-tags text-indigo-500"></i>
              Danh mục cung cấp <span class="text-red-500">*</span>
            </div>
            <span
              class="rounded-full px-2.5 py-0.5 text-xs font-semibold transition"
              [class]="picked().length > 0
                ? 'bg-indigo-100 text-indigo-700'
                : 'bg-slate-200 text-slate-600'"
            >
              {{ picked().length }} đã chọn
            </span>
          </div>

          @if (categories().length === 0) {
            <div class="flex items-start gap-2 rounded-xl border border-amber-200 bg-amber-50 px-3 py-2 text-xs text-amber-800">
              <i class="pi pi-exclamation-triangle mt-0.5 text-[11px] text-amber-500"></i>
              <span>
                Chưa có danh mục nào. Hãy tạo danh mục ở trang
                <a routerLink="/admin/categories" class="font-medium underline">Danh mục</a> trước.
              </span>
            </div>
          } @else {
            <div class="flex flex-wrap gap-2">
              @for (c of categories(); track c.MaDanhMuc) {
                <button
                  type="button"
                  role="checkbox"
                  [attr.aria-checked]="isPicked(c.MaDanhMuc)"
                  class="inline-flex items-center gap-1.5 rounded-xl border px-3 py-1.5 text-sm font-semibold transition"
                  [class]="isPicked(c.MaDanhMuc)
                    ? 'border-indigo-500 bg-indigo-50 text-indigo-700 shadow-sm shadow-indigo-500/10'
                    : 'border-slate-200 bg-white text-slate-600 hover:border-indigo-300 hover:bg-indigo-50/40'"
                  (click)="togglePick(c.MaDanhMuc)"
                >
                  <i [class]="isPicked(c.MaDanhMuc) ? 'pi pi-check-circle' : 'pi pi-circle'"></i>
                  {{ c.TenDanhMuc }}
                </button>
              }
            </div>
            @if (picked().length === 0) {
              <small class="flex items-center gap-1.5 text-red-600">
                <i class="pi pi-exclamation-circle text-xs"></i>
                Chọn ít nhất một danh mục.
              </small>
            }
          }
        </div>
      </form>

      <ng-template #footer>
        <p-button label="Hủy" [text]="true" [disabled]="busy()" (onClick)="dialogOpen.set(false)" />
        <p-button
          label="Lưu"
          icon="pi pi-check"
          [loading]="busy()"
          [disabled]="form.invalid || picked().length === 0 || busy()"
          (onClick)="save()"
        />
      </ng-template>
    </p-dialog>

    <!-- Sản phẩm đã cung cấp -->
    <p-dialog
      header="Sản phẩm đã cung cấp"
      [modal]="true"
      [visible]="productOpen()"
      (visibleChange)="productOpen.set($event)"
      [style]="{ width: '58rem', maxWidth: '94vw' }"
    >
      @if (productOf(); as s) {
        <div class="mb-4 flex flex-wrap items-center justify-between gap-3">
          <div class="flex items-center gap-2.5">
            <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-indigo-50 text-indigo-600">
              <i class="pi pi-building text-sm"></i>
            </div>
            <div>
              <div class="font-semibold text-slate-800">{{ s.TenNhaCungCap }}</div>
              <div class="text-xs text-slate-500">{{ productFiltered().length }} sản phẩm</div>
            </div>
          </div>
          <div class="flex flex-wrap gap-2 text-xs">
            <span class="rounded-full bg-indigo-50 px-2.5 py-1 font-medium text-indigo-700">
              Đang cung cấp: {{ productDangCungCap() }}
            </span>
            <span class="rounded-full bg-amber-50 px-2.5 py-1 font-medium text-amber-700">
              Ngừng cung cấp: {{ productNgungCungCap() }}
            </span>
            <span class="rounded-full bg-slate-100 px-2.5 py-1 font-medium text-slate-600">
              Chỉ có trong lịch sử nhập: {{ productChiLichSu() }}
            </span>
          </div>
        </div>

        <div class="flex flex-wrap items-center justify-between gap-2">
          <div class="w-full sm:w-80">
            <input
              pInputText
              type="text"
              placeholder="Tìm sản phẩm..."
              class="w-full"
              [value]="productKeyword()"
              (input)="productKeyword.set($any($event.target).value)"
            />
          </div>

          @if (selectedProductIds().length > 0) {
            <div class="flex flex-wrap items-center gap-2">
              <span class="text-xs font-semibold text-slate-600">
                Đã chọn {{ selectedProductIds().length }}
              </span>
              <p-button
                label="Ngừng hợp tác"
                icon="pi pi-ban"
                size="small"
                severity="danger"
                [outlined]="true"
                [loading]="productBusy()"
                [disabled]="!hasSelectedActive() || productBusy()"
                (onClick)="ngungHopTacChon()"
              />
              <p-button
                label="Hợp tác lại"
                icon="pi pi-replay"
                size="small"
                severity="success"
                [outlined]="true"
                [loading]="productBusy()"
                [disabled]="!hasSelectedStopped() || productBusy()"
                (onClick)="hopTacLaiChon()"
              />
              <p-button
                label="Bỏ chọn"
                size="small"
                [text]="true"
                [disabled]="productBusy()"
                (onClick)="clearProductSelection()"
              />
            </div>
          }
        </div>

        @if (productError()) {
          <div class="mt-3 flex items-start gap-2 rounded-xl border border-red-200 bg-red-50 px-3 py-2 text-sm text-red-700">
            <i class="pi pi-exclamation-circle mt-0.5"></i>
            <span>{{ productError() }}</span>
          </div>
        }

        <div class="mt-3 overflow-x-auto rounded-xl border border-slate-200/70">
          <table class="w-full min-w-[36rem] text-sm">
            <thead class="bg-slate-50/80 text-[11px] uppercase tracking-wider text-slate-500">
              <tr>
                <th class="w-10 px-3 py-2.5 text-left font-semibold">
                  <p-checkbox
                    [binary]="true"
                    [ngModel]="allProductsSelected()"
                    [indeterminate]="someProductsSelected() && !allProductsSelected()"
                    [disabled]="selectableProducts().length === 0 || productBusy()"
                    [ngModelOptions]="{ standalone: true }"
                    (ngModelChange)="toggleSelectAll($event)"
                    ariaLabel="Chọn tất cả sản phẩm"
                  />
                </th>
                <th class="px-4 py-2.5 text-left font-semibold">Sản phẩm</th>
                <th class="px-4 py-2.5 text-left font-semibold">Quan hệ</th>
                <th class="px-4 py-2.5 text-right font-semibold">Tổng đã nhập</th>
                <th class="px-4 py-2.5 text-right font-semibold">Số phiếu</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100">
              @if (productLoading()) {
                <tr>
                  <td colspan="5" class="px-4 py-10">
                    <div class="flex flex-col items-center gap-2 text-slate-400">
                      <i class="pi pi-spin pi-spinner text-2xl text-indigo-500"></i>
                      <span class="text-sm">Đang tải...</span>
                    </div>
                  </td>
                </tr>
              } @else {
                @for (p of productFiltered(); track p.MaSanPham) {
                  <tr class="transition-colors hover:bg-indigo-50/40">
                    <td class="px-3 py-2.5">
                      @if (p.thuoc_ncc) {
                        <p-checkbox
                          [binary]="true"
                          [ngModel]="isProductSelected(p.MaSanPham)"
                          [ngModelOptions]="{ standalone: true }"
                          [disabled]="productBusy()"
                          (ngModelChange)="toggleProductSelected(p.MaSanPham, $event)"
                          [ariaLabel]="'Chọn ' + p.TenSanPham"
                        />
                      }
                    </td>
                    <td class="px-4 py-2.5">
                      <div class="flex items-center gap-2.5">
                        @if (p.hinh_anh_url) {
                          <img
                            [src]="p.hinh_anh_url"
                            [alt]="p.TenSanPham"
                            class="h-9 w-9 shrink-0 rounded-lg object-cover ring-1 ring-slate-200"
                          />
                        } @else {
                          <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-slate-100 text-slate-400">
                            <i class="pi pi-image text-xs"></i>
                          </div>
                        }
                        <div>
                          <div class="font-medium text-slate-800">{{ p.TenSanPham }}</div>
                          @if (!p.dang_ban) {
                            <div class="mt-0.5 text-xs text-amber-600">Ngừng bán</div>
                          }
                        </div>
                      </div>
                    </td>
                    <td class="px-4 py-2.5">
                      <p-tag [value]="relationLabel(p)" [severity]="relationSeverity(p)" />
                    </td>
                    <td class="px-4 py-2.5 text-right tabular-nums text-slate-700">{{ p.tong_so_luong }}</td>
                    <td class="px-4 py-2.5 text-right tabular-nums text-slate-700">{{ p.so_phieu }}</td>
                  </tr>
                } @empty {
                  <tr>
                    <td colspan="5" class="px-4 py-10">
                      <div class="flex flex-col items-center gap-2 text-slate-400">
                        <div class="flex h-12 w-12 items-center justify-center rounded-full bg-slate-100">
                          <i class="pi pi-inbox text-xl"></i>
                        </div>
                        <span class="text-sm text-slate-500">
                          {{ products().length > 0
                            ? 'Không có sản phẩm phù hợp từ khóa.'
                            : 'Nhà cung cấp này chưa cung cấp sản phẩm nào.' }}
                        </span>
                      </div>
                    </td>
                  </tr>
                }
              }
            </tbody>
          </table>
        </div>

        <p class="mt-2 text-xs text-slate-400">
          "Chỉ trong lịch sử" là sản phẩm từng nhập từ nhà cung cấp này nhưng hiện không còn trực thuộc.
          Số liệu nhập chỉ tính phiếu đã duyệt hoặc đã nhận hàng.
        </p>
      }

      <ng-template #footer>
        <p-button label="Đóng" [text]="true" (onClick)="productOpen.set(false)" />
      </ng-template>
    </p-dialog>
  `,
})
export class SupplierList {
  private service = inject(SupplierService);
  private categoryService = inject(CategoryService);
  private confirmDialog = inject(ConfirmService);
  private fb = inject(FormBuilder);

  readonly suppliers = signal<SupplierItem[]>([]);
  readonly categories = signal<Category[]>([]);
  readonly keyword = signal('');
  readonly categoryFilter = signal<number | null>(null);
  readonly statusFilter = signal<'all' | 'active' | 'hidden'>('all');
  readonly statusOptions: { label: string; value: 'all' | 'active' | 'hidden' }[] = [
    { label: 'Tất cả trạng thái', value: 'all' },
    { label: 'Đang hợp tác', value: 'active' },
    { label: 'Ngừng hợp tác', value: 'hidden' },
  ];
  readonly loading = signal(true);
  readonly busy = signal(false);
  readonly error = signal<string | null>(null);
  readonly success = signal<string | null>(null);

  readonly dialogOpen = signal(false);
  readonly editing = signal<SupplierItem | null>(null);
  readonly formError = signal<string | null>(null);
  readonly picked = signal<number[]>([]);

  // Dialog "Sản phẩm đã cung cấp" (chỉ đọc + bật/tắt hợp tác từng sản phẩm)
  readonly productOpen = signal(false);
  readonly productOf = signal<SupplierItem | null>(null);
  readonly products = signal<SupplierProduct[]>([]);
  readonly productLoading = signal(false);
  readonly productBusy = signal(false);
  readonly productError = signal<string | null>(null);
  readonly productKeyword = signal('');
  readonly selectedProductIds = signal<number[]>([]);

  readonly productFiltered = computed(() => {
    const k = normalize(this.productKeyword().trim());
    return k ? this.products().filter((p) => normalize(p.TenSanPham).includes(k)) : this.products();
  });
  readonly productDangCungCap = computed(
    () => this.products().filter((p) => p.thuoc_ncc && p.dang_cung_cap).length,
  );
  readonly productNgungCungCap = computed(
    () => this.products().filter((p) => p.thuoc_ncc && !p.dang_cung_cap).length,
  );
  readonly productChiLichSu = computed(
    () => this.products().filter((p) => !p.thuoc_ncc && p.so_phieu > 0).length,
  );

  readonly selectableProducts = computed(() => this.productFiltered().filter((p) => p.thuoc_ncc));
  readonly allProductsSelected = computed(() => {
    const list = this.selectableProducts();
    return list.length > 0 && list.every((p) => this.selectedProductIds().includes(p.MaSanPham));
  });
  readonly someProductsSelected = computed(() =>
    this.selectableProducts().some((p) => this.selectedProductIds().includes(p.MaSanPham)),
  );
  readonly selectedProductList = computed(() => {
    const ids = new Set(this.selectedProductIds());
    return this.products().filter((p) => ids.has(p.MaSanPham) && p.thuoc_ncc);
  });
  readonly hasSelectedActive = computed(() => this.selectedProductList().some((p) => p.dang_cung_cap));
  readonly hasSelectedStopped = computed(() => this.selectedProductList().some((p) => !p.dang_cung_cap));

  // Số NCC theo từng danh mục (chỉ đếm NCC đang có trong danh sách)
  readonly catCounts = computed(() => {
    const counts: Record<number, number> = {};
    for (const s of this.suppliers()) {
      for (const c of s.danh_muc ?? []) {
        counts[c.MaDanhMuc] = (counts[c.MaDanhMuc] ?? 0) + 1;
      }
    }
    return counts;
  });

  // Chip lọc: chỉ hiện danh mục đang có ít nhất một nhà cung cấp
  readonly catChips = computed(() =>
    this.categories()
      .map((c) => ({
        MaDanhMuc: c.MaDanhMuc,
        TenDanhMuc: c.TenDanhMuc,
        count: this.catCounts()[c.MaDanhMuc] ?? 0,
      }))
      .filter((c) => c.count > 0),
  );

  readonly categoryOptions = computed<{ label: string; value: number | null }[]>(() => [
    { label: 'Tất cả danh mục', value: null },
    ...this.catChips().map((c) => ({ label: `${c.TenDanhMuc} (${c.count})`, value: c.MaDanhMuc })),
  ]);

  readonly hasFilter = computed(
    () => this.keyword().trim() !== '' || this.categoryFilter() !== null || this.statusFilter() !== 'all',
  );

  readonly filtered = computed(() => {
    const k = normalize(this.keyword().trim());
    const cat = this.categoryFilter();
    const status = this.statusFilter();

    return this.suppliers().filter((s) => {
      if (status === 'active' && this.isHidden(s)) return false;
      if (status === 'hidden' && !this.isHidden(s)) return false;
      if (cat !== null && !(s.danh_muc ?? []).some((c) => c.MaDanhMuc === cat)) return false;
      if (!k) return true;
      return normalize(
        `${s.TenNhaCungCap} ${s.DiaChi} ${s.SoDienThoai} ${(s.danh_muc ?? []).map((c) => c.TenDanhMuc).join(' ')}`,
      ).includes(k);
    });
  });

  readonly form = this.fb.nonNullable.group({
    TenNhaCungCap: ['', [Validators.required, Validators.maxLength(255)]],
    DiaChi: ['', [Validators.required, Validators.maxLength(255)]],
    SoDienThoai: ['', [Validators.required, Validators.pattern(/^[0-9+\s().-]{8,20}$/)]],
  });

  constructor() {
    this.load();
    this.categoryService.list().subscribe({
      next: (c) => this.categories.set(c ?? []),
      error: () => this.error.set('Không tải được danh sách danh mục.'),
    });
  }

  load() {
    this.loading.set(true);
    this.service.list().subscribe({
      next: (data) => {
        this.suppliers.set(data);
        this.loading.set(false);
      },
      error: (e: HttpErrorResponse) => {
        this.loading.set(false);
        this.error.set(e.error?.message ?? 'Không tải được danh sách nhà cung cấp.');
      },
    });
  }

  isHidden(s: SupplierItem) {
    return Number(s.TrangThai ?? 1) === 0;
  }

  onCategoryFilter(id: number | null) {
    this.categoryFilter.set(id ?? null);
  }

  clearFilters() {
    this.keyword.set('');
    this.categoryFilter.set(null);
    this.statusFilter.set('all');
  }

  isPicked(id: number) {
    return this.picked().includes(id);
  }

  togglePick(id: number) {
    this.picked.update((p) => (p.includes(id) ? p.filter((x) => x !== id) : [...p, id]));
  }

  openCreate() {
    this.editing.set(null);
    this.formError.set(null);
    this.picked.set([]);
    this.form.reset({ TenNhaCungCap: '', DiaChi: '', SoDienThoai: '' });
    this.dialogOpen.set(true);
  }

  openEdit(s: SupplierItem) {
    this.editing.set(s);
    this.formError.set(null);
    this.picked.set((s.danh_muc ?? []).map((c) => Number(c.MaDanhMuc)));
    this.form.reset({
      TenNhaCungCap: s.TenNhaCungCap,
      DiaChi: s.DiaChi,
      SoDienThoai: s.SoDienThoai,
    });
    this.dialogOpen.set(true);
  }

  openProducts(s: SupplierItem) {
    this.productOf.set(s);
    this.productOpen.set(true);
    this.productKeyword.set('');
    this.productError.set(null);
    this.selectedProductIds.set([]);
    this.products.set([]);
    this.loadProducts();
  }

  private loadProducts() {
    const s = this.productOf();
    if (!s) return;

    this.productLoading.set(true);
    this.service.products(s.MaNhaCungCap).subscribe({
      next: (data) => {
        this.products.set(data);
        this.productLoading.set(false);
      },
      error: (e: HttpErrorResponse) => {
        this.productLoading.set(false);
        this.productError.set(e.error?.message ?? 'Không tải được sản phẩm của nhà cung cấp.');
      },
    });
  }

  relationLabel(p: SupplierProduct): string {
    if (!p.thuoc_ncc) return 'Chỉ trong lịch sử';
    return p.dang_cung_cap ? 'Đang cung cấp' : 'Ngừng cung cấp';
  }

  relationSeverity(p: SupplierProduct): 'success' | 'warn' | 'secondary' {
    if (!p.thuoc_ncc) return 'secondary';
    return p.dang_cung_cap ? 'success' : 'warn';
  }

  isProductSelected(id: number) {
    return this.selectedProductIds().includes(id);
  }

  toggleProductSelected(id: number, checked: boolean) {
    this.selectedProductIds.update((s) =>
      checked ? (s.includes(id) ? s : [...s, id]) : s.filter((x) => x !== id),
    );
  }

  toggleSelectAll(checked: boolean) {
    const ids = this.selectableProducts().map((p) => p.MaSanPham);
    if (!checked) {
      this.selectedProductIds.update((s) => s.filter((id) => !ids.includes(id)));
      return;
    }
    this.selectedProductIds.update((s) => [...new Set([...s, ...ids])]);
  }

  clearProductSelection() {
    this.selectedProductIds.set([]);
  }

  async ngungHopTacChon() {
    const ids = this.selectedProductList()
      .filter((p) => p.dang_cung_cap)
      .map((p) => p.MaSanPham);
    if (ids.length === 0) return;

    const ok = await this.confirmDialog.ask({
      title: 'Ngừng hợp tác sản phẩm',
      message:
        `${ids.length} sản phẩm sẽ không thể nhập hàng nữa. ` +
        'Sản phẩm vẫn được bán bình thường cho đến khi hợp tác lại.',
      confirmLabel: 'Ngừng hợp tác',
      tone: 'danger',
    });
    if (!ok) return;

    this.updateCooperation(ids, false);
  }

  hopTacLaiChon() {
    const ids = this.selectedProductList()
      .filter((p) => !p.dang_cung_cap)
      .map((p) => p.MaSanPham);
    if (ids.length === 0) return;

    this.updateCooperation(ids, true);
  }

  private updateCooperation(ids: number[], dangCungCap: boolean) {
    const s = this.productOf();
    if (!s) return;

    this.productBusy.set(true);
    this.productError.set(null);
    this.service.setProductCooperation(s.MaNhaCungCap, ids, dangCungCap).subscribe({
      next: (res) => {
        this.productBusy.set(false);
        this.selectedProductIds.set([]);
        this.notify(res.message);
        this.loadProducts();
      },
      error: (e: HttpErrorResponse) => {
        this.productBusy.set(false);
        this.productError.set(this.errorText(e));
      },
    });
  }

  onEnter(e: Event) {
    if (!plainEnter(e) || this.form.invalid || this.picked().length === 0 || this.busy()) return;
    e.preventDefault();
    this.save();
  }

  save() {
    if (this.form.invalid || this.picked().length === 0) return;

    const v = this.form.getRawValue();
    const body = {
      TenNhaCungCap: v.TenNhaCungCap.trim(),
      DiaChi: v.DiaChi.trim(),
      SoDienThoai: v.SoDienThoai.trim(),
      DanhMuc: this.picked(),
    };

    const current = this.editing();
    const request = current
      ? this.service.update(current.MaNhaCungCap, body)
      : this.service.create(body);

    this.busy.set(true);
    this.formError.set(null);
    request.subscribe({
      next: () => {
        this.busy.set(false);
        this.dialogOpen.set(false);
        this.notify(current ? 'Đã cập nhật nhà cung cấp.' : 'Đã thêm nhà cung cấp.');
        this.load();
      },
      error: (e: HttpErrorResponse) => {
        this.busy.set(false);
        this.formError.set(this.errorText(e));
      },
    });
  }

  async remove(s: SupplierItem) {
    const ok = await this.confirmDialog.ask({
      title: 'Xóa nhà cung cấp',
      message:
        `Bạn có chắc muốn xóa "${s.TenNhaCungCap}"?\n` +
        'Nếu đã có sản phẩm hoặc phiếu nhập, hệ thống chỉ chuyển sang "Ngừng hợp tác".',
      confirmLabel: 'Xóa nhà cung cấp',
      tone: 'danger',
    });
    if (!ok) return;

    this.busy.set(true);
    this.service.remove(s.MaNhaCungCap).subscribe({
      next: (res) => {
        this.busy.set(false);
        this.notify(res.message);
        this.load();
      },
      error: (e: HttpErrorResponse) => {
        this.busy.set(false);
        this.error.set(this.errorText(e));
      },
    });
  }

  restore(s: SupplierItem) {
    this.busy.set(true);
    this.service.restore(s.MaNhaCungCap).subscribe({
      next: (res) => {
        this.busy.set(false);
        this.notify(res.message);
        this.load();
      },
      error: (e: HttpErrorResponse) => {
        this.busy.set(false);
        this.error.set(this.errorText(e));
      },
    });
  }

  private notify(message: string) {
    this.success.set(message);
    this.error.set(null);
    setTimeout(() => this.success.set(null), 4000);
  }

  private errorText(e: HttpErrorResponse): string {
    const errs = e.error?.errors as Record<string, string[]> | undefined;
    if (errs) return Object.values(errs).flat().join(' ');
    return e.error?.message ?? 'Có lỗi xảy ra, vui lòng thử lại.';
  }
}