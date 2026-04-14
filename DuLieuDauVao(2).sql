    -- ============================================================
--   DỮ LIỆU MẪU — QUẢN LÝ KHÁCH SẠN
--   Chạy sau khi đã tạo xong tất cả các bảng
--   Thứ tự: đúng theo phụ thuộc FOREIGN KEY
-- ============================================================

USE QLKhachSan;

-- ============================================================
-- 1. LOAIPHONG (5 dòng)
-- ============================================================
INSERT INTO LOAIPHONG (TenLoai, SucChua, TienNghi, GiaCoBan) VALUES
('Phong Don',   1, 'Giuong don, TV, dieu hoa, WC rieng',                    500000),
('Phong Doi',   2, 'Giuong doi, TV, dieu hoa, WC rieng, ban cong',          800000),
('Phong Twin',  2, '2 giuong don, TV, dieu hoa, WC rieng, ban cong',        850000),
('Phong Suite', 4, 'Phong ngu rieng, phong khach, bep nho, ban cong rong', 2000000),
('Phong VIP',   4, 'Suite cao cap, jacuzzi, view bien, butler rieng',       3500000);


-- ============================================================
-- 2. NHANVIEN (8 dòng)
-- ============================================================
INSERT INTO NHANVIEN (HoTen, BoPhan, ChucVu, SoDienThoai, VaiTro) VALUES
('Nguyen Van An',    'Le Tan',    'Truong ca le tan',  '0901111001', 'LeTan'),
('Tran Thi Bich',    'Le Tan',    'Nhan vien le tan',  '0901111002', 'LeTan'),
('Le Van Cuong',     'Quan Ly',   'Giam doc khach san','0901111003', 'QuanLy'),
('Pham Thi Dung',    'Ke Toan',   'Ke toan truong',    '0901111004', 'KeToan'),
('Hoang Van Em',     'Ke Toan',   'Nhan vien ke toan', '0901111005', 'KeToan'),
('Nguyen Thi Phuong','Buong Phong','Truong buong phong','0901111006', 'BuongPhong'),
('Tran Van Giau',    'Buong Phong','Nhan vien don phong','0901111007','BuongPhong'),
('Vo Van Hung',      'Bao Ve',    'Truong bao ve',     '0901111008', 'BaoVe');


-- ============================================================
-- 3. CALAMVIEC (4 dòng)
-- ============================================================
INSERT INTO CALAMVIEC (PhanLoai, GioBatDau, GioKetThuc, HeSoLuong) VALUES
('CaSang',  '06:00:00', '14:00:00', 1.0),
('CaChieu', '14:00:00', '22:00:00', 1.0),
('CaToi',   '22:00:00', '06:00:00', 1.3),
('CaDem',   '00:00:00', '08:00:00', 1.5);


-- ============================================================
-- 4. KHACHHANG (15 dòng)
-- ============================================================
INSERT INTO KHACHHANG (HoTen, SoGiayTo, LoaiGiayTo, QuocTich, SoDienThoai, NgaySinh, PhanLoai) VALUES
('Nguyen Minh Tuan',   '001085012345', 'CCCD',     'Viet Nam',  '0912001001', '1985-03-15', 'VIP'),
('Tran Thi Lan',       '001092023456', 'CCCD',     'Viet Nam',  '0912001002', '1992-07-22', 'Thuong'),
('Le Quoc Bao',        '001078034567', 'CCCD',     'Viet Nam',  '0912001003', '1978-11-08', 'DoanhNghiep'),
('Pham Ngoc Huong',    '001090045678', 'CCCD',     'Viet Nam',  '0912001004', '1990-05-30', 'Thuong'),
('Hoang Duc Manh',     '001088056789', 'CCCD',     'Viet Nam',  '0912001005', '1988-01-17', 'VIP'),
('Vo Thi Thu',         '001995067890', 'CCCD',     'Viet Nam',  '0912001006', '1995-09-04', 'Thuong'),
('Dang Van Long',      '001982078901', 'CCCD',     'Viet Nam',  '0912001007', '1982-12-25', 'DoanhNghiep'),
('Bui Thi Mai',        '001993089012', 'CCCD',     'Viet Nam',  '0912001008', '1993-06-14', 'Thuong'),
('Do Thanh Nam',       'P10234567',    'HoChieu',  'Viet Nam',  '0912001009', '1980-04-02', 'Thuong'),
('Ly Van Phu',         'P20345678',    'HoChieu',  'Trung Quoc','0912001010', '1975-08-19', 'Thuong'),
('Michael Johnson',    'US98765432',   'HoChieu',  'My',        '0912001011', '1983-02-28', 'VIP'),
('Yuki Tanaka',        'JP12345678',   'HoChieu',  'Nhat Ban',  '0912001012', '1991-10-11', 'Thuong'),
('Nguyen Thi Quynh',   '001087012999', 'CCCD',     'Viet Nam',  '0912001013', '1987-03-21', 'Thuong'),
('Tran Van Son',       '001079023888', 'CCCD',     'Viet Nam',  '0912001014', '1979-07-16', 'DoanhNghiep'),
('Pham Bich Ngoc',     '001996034777', 'CCCD',     'Viet Nam',  '0912001015', '1996-12-05', 'Thuong');


-- ============================================================
-- 5. DICHVU (8 dòng)
-- ============================================================
INSERT INTO DICHVU (TenDichVu, DanhMuc, DonGia, DonViTinh) VALUES
('An sang buffet',    'Nha hang',  150000, 'Nguoi/lan'),
('Giat ui',           'Phong',      50000, 'Kg'),
('Spa & massage',     'Giai tri',  500000, 'Lan/60 phut'),
('Don phong them',    'Phong',     100000, 'Lan'),
('Minibar',           'Phong',     200000, 'Lan'),
('Dua don san bay',   'Van chuyen',300000, 'Luot'),
('Thue xe tu lai',    'Van chuyen',800000, 'Ngay'),
('Ho boi & gym',      'Giai tri',  100000, 'Nguoi/ngay');


-- ============================================================
-- 6. PHONG (20 dòng)
-- ============================================================
INSERT INTO PHONG (MaLoaiPhong, SoPhong, Tang, TrangThai, MoTa) VALUES
-- Tang 1: Phong Don
(1, '101', 1, 'Trong',   'Phong don, huong san vuon'),
(1, '102', 1, 'Trong',   'Phong don, huong san vuon'),
(1, '103', 1, 'BaoTri',  'Dang sua chua dieu hoa'),
(1, '104', 1, 'Trong',   'Phong don, gan thang may'),
-- Tang 2: Phong Doi
(2, '201', 2, 'DangO',   'Phong doi, ban cong nho'),
(2, '202', 2, 'Trong',   'Phong doi, ban cong nho'),
(2, '203', 2, 'DangO',   'Phong doi, view duong'),
(2, '204', 2, 'Trong',   'Phong doi, view duong'),
-- Tang 3: Phong Twin
(3, '301', 3, 'DangO',   'Phong twin, view bien'),
(3, '302', 3, 'Trong',   'Phong twin, view bien'),
(3, '303', 3, 'DangO',   'Phong twin, noi that moi'),
(3, '304', 3, 'Trong',   'Phong twin, noi that moi'),
-- Tang 4: Suite
(4, '401', 4, 'DangO',   'Suite rong, phong khach rieng'),
(4, '402', 4, 'Trong',   'Suite rong, phong khach rieng'),
(4, '403', 4, 'DangO',   'Suite cao cap, view bien'),
(4, '404', 4, 'Trong',   'Suite cao cap, view bien'),
-- Tang 5: VIP
(5, '501', 5, 'DangO',   'VIP, jacuzzi, butler rieng'),
(5, '502', 5, 'Trong',   'VIP, jacuzzi, butler rieng'),
(5, '503', 5, 'Trong',   'VIP, san thuong rieng'),
(5, '504', 5, 'DangDon', 'VIP, san thuong rieng, vua tra phong');


-- ============================================================
-- 7. PHANCONG (10 dòng)
-- ============================================================
INSERT INTO PHANCONG (MaNhanVien, MaCa, NgayLamViec, TrangThai) VALUES
(1, 1, '2026-04-05', 'HoanThanh'),
(2, 2, '2026-04-05', 'HoanThanh'),
(1, 2, '2026-04-06', 'DaCheckIn'),
(2, 1, '2026-04-06', 'DaCheckIn'),
(7, 1, '2026-04-06', 'DaCheckIn'),
(6, 2, '2026-04-06', 'DaCheckIn'),
(8, 3, '2026-04-06', 'DaCheckIn'),
(3, 1, '2026-04-07', 'DaCheckIn'),
(4, 1, '2026-04-07', 'DaCheckIn'),
(5, 2, '2026-04-07', 'DaCheckIn');


-- ============================================================
-- 8. DATPHONG (25 dòng)
--    1-15 : DaTra  (da ket thuc — co HoaDon, DanhGia)
--   16-20 : DangO  (dang luu tru  — co HoaDon chua thanh toan)
--   21-23 : DaDat  (dat truoc tuong lai)
--   24-25 : DaHuy
-- ============================================================
INSERT INTO DATPHONG (MaKhachHang, MaPhong, MaNhanVien, NgayDat, NgayNhanPhong, NgayTraPhong, TrangThai, KenhDat, TienCoc) VALUES
-- === DaTra ===
( 1,  1, 1, '2025-10-01', '2025-10-02 14:00:00', '2025-10-05 12:00:00', 'DaTra', 'TrucTiep',  500000),
( 2,  2, 2, '2025-10-05', '2025-10-06 14:00:00', '2025-10-08 12:00:00', 'DaTra', 'TrucTuyen', 400000),
( 3,  5, 1, '2025-10-10', '2025-10-11 14:00:00', '2025-10-14 12:00:00', 'DaTra', 'DienThoai', 800000),
( 4,  9, 2, '2025-10-15', '2025-10-16 14:00:00', '2025-10-18 12:00:00', 'DaTra', 'TrucTuyen', 500000),
( 5, 13, 1, '2025-10-20', '2025-10-21 14:00:00', '2025-10-25 12:00:00', 'DaTra', 'TrucTiep', 2000000),
( 6,  4, 2, '2025-11-01', '2025-11-02 14:00:00', '2025-11-04 12:00:00', 'DaTra', 'TrucTuyen', 300000),
( 7,  6, 1, '2025-11-05', '2025-11-06 14:00:00', '2025-11-09 12:00:00', 'DaTra', 'DaiLy',    800000),
( 8, 10, 2, '2025-11-10', '2025-11-11 14:00:00', '2025-11-13 12:00:00', 'DaTra', 'TrucTuyen', 500000),
( 9, 11, 1, '2025-11-15', '2025-11-16 14:00:00', '2025-11-18 12:00:00', 'DaTra', 'TrucTiep',  500000),
(10, 15, 2, '2025-11-20', '2025-11-21 14:00:00', '2025-11-24 12:00:00', 'DaTra', 'TrucTuyen',1500000),
(11, 17, 1, '2025-12-01', '2025-12-02 14:00:00', '2025-12-07 12:00:00', 'DaTra', 'TrucTiep', 3500000),
(12,  8, 2, '2025-12-10', '2025-12-11 14:00:00', '2025-12-13 12:00:00', 'DaTra', 'TrucTuyen', 400000),
(13, 12, 1, '2025-12-15', '2025-12-16 14:00:00', '2025-12-18 12:00:00', 'DaTra', 'DienThoai', 500000),
(14, 16, 2, '2025-12-20', '2025-12-21 14:00:00', '2025-12-26 12:00:00', 'DaTra', 'DaiLy',    2000000),
(15, 18, 1, '2026-01-05', '2026-01-06 14:00:00', '2026-01-10 12:00:00', 'DaTra', 'TrucTuyen',2000000),
-- === DangO ===
( 1,  5, 1, '2026-04-01', '2026-04-03 14:00:00', '2026-04-08 12:00:00', 'DangO', 'TrucTiep',  800000),
( 3,  7, 2, '2026-04-02', '2026-04-04 14:00:00', '2026-04-07 12:00:00', 'DangO', 'TrucTuyen', 800000),
( 5, 13, 1, '2026-03-30', '2026-04-02 14:00:00', '2026-04-09 12:00:00', 'DangO', 'TrucTiep', 2000000),
(11, 17, 1, '2026-03-28', '2026-04-01 14:00:00', '2026-04-10 12:00:00', 'DangO', 'DaiLy',    3500000),
( 7, 15, 2, '2026-04-03', '2026-04-05 14:00:00', '2026-04-08 12:00:00', 'DangO', 'TrucTuyen',1500000),
-- === DaDat (tuong lai) ===
( 2,  2, 2, '2026-04-06', '2026-04-15 14:00:00', '2026-04-18 12:00:00', 'DaDat', 'TrucTuyen', 400000),
( 4, 14, 1, '2026-04-06', '2026-04-20 14:00:00', '2026-04-25 12:00:00', 'DaDat', 'TrucTiep', 2000000),
(12,  6, 2, '2026-04-05', '2026-04-12 14:00:00', '2026-04-14 12:00:00', 'DaDat', 'TrucTuyen', 400000),
-- === DaHuy ===
( 6,  4, 2, '2026-03-01', '2026-03-10 14:00:00', '2026-03-13 12:00:00', 'DaHuy', 'TrucTuyen',     0),
( 9, 12, 1, '2026-03-15', '2026-03-20 14:00:00', '2026-03-22 12:00:00', 'DaHuy', 'DienThoai',     0);


-- ============================================================
-- 9. SUDUNGDV (30 dòng — chỉ cho DATPHONG đã/đang ở: 1-20)
-- ============================================================
INSERT INTO SUDUNGDV (MaDatPhong, MaDichVu, SoLuong, ThoiGian, ThanhTien) VALUES
-- DatPhong 1 (3 dem phong don)
(1, 1, 2, '2025-10-03 08:00:00',  300000),
(1, 4, 1, '2025-10-04 09:00:00',  100000),
-- DatPhong 2 (2 dem phong doi)
(2, 1, 2, '2025-10-07 08:00:00',  300000),
(2, 2, 3, '2025-10-07 10:00:00',  150000),
-- DatPhong 3 (3 dem phong doi)
(3, 1, 4, '2025-10-12 08:00:00',  600000),
(3, 6, 2, '2025-10-11 06:00:00',  600000),
(3, 5, 1, '2025-10-13 21:00:00',  200000),
-- DatPhong 4 (2 dem phong twin)
(4, 1, 4, '2025-10-17 08:00:00',  600000),
(4, 8, 2, '2025-10-16 15:00:00',  200000),
-- DatPhong 5 (4 dem suite)
(5, 1, 4, '2025-10-22 08:00:00',  600000),
(5, 3, 2, '2025-10-23 15:00:00', 1000000),
(5, 7, 2, '2025-10-21 09:00:00', 1600000),
-- DatPhong 6 (2 dem phong don)
(6, 4, 1, '2025-11-03 09:30:00',  100000),
-- DatPhong 7 (3 dem phong doi)
(7, 1, 6, '2025-11-07 08:00:00',  900000),
(7, 3, 1, '2025-11-08 15:00:00',  500000),
-- DatPhong 8 (2 dem phong twin)
(8, 2, 2, '2025-11-12 10:00:00',  100000),
(8, 4, 1, '2025-11-12 09:00:00',  100000),
-- DatPhong 9 (2 dem phong twin)
(9, 1, 2, '2025-11-17 08:00:00',  300000),
-- DatPhong 10 (3 dem suite)
(10, 3, 2, '2025-11-22 14:00:00',1000000),
(10, 7, 1, '2025-11-21 09:00:00', 800000),
-- DatPhong 11 (5 dem VIP)
(11, 3, 3, '2025-12-04 15:00:00',1500000),
(11, 7, 3, '2025-12-02 09:00:00',2400000),
(11, 1, 5, '2025-12-05 08:00:00', 750000),
-- DatPhong 12 (2 dem phong doi)
(12, 1, 4, '2025-12-12 08:00:00', 600000),
-- DatPhong 16 (DangO - phong doi)
(16, 1, 2, '2026-04-05 08:00:00', 300000),
(16, 5, 1, '2026-04-04 21:00:00', 200000),
-- DatPhong 17 (DangO - phong doi)
(17, 4, 1, '2026-04-05 09:00:00', 100000),
-- DatPhong 18 (DangO - suite)
(18, 3, 2, '2026-04-04 15:00:00',1000000),
(18, 7, 2, '2026-04-02 09:00:00',1600000),
-- DatPhong 19 (DangO - VIP)
(19, 3, 4, '2026-04-03 15:00:00',2000000);


-- ============================================================
-- 10. HOADON (20 dòng — cho DATPHONG 1-15 + 16-20)
--     Luu y: TongTien la cot GENERATED, KHONG can insert
-- ============================================================
INSERT INTO HOADON (MaDatPhong, MaNhanVien, TienPhong, TienDichVu, GiamGia, ThueVAT, TrangThai, NgayLap) VALUES
-- DaTra: tinh tien phong = so_dem * gia_loai_phong
( 1, 4, 1500000,  400000,       0, 8,  'DaThanhToan', '2025-10-05 11:00:00'), -- 3 dem * 500k
( 2, 5, 1600000,  450000,       0, 8,  'DaThanhToan', '2025-10-08 10:30:00'), -- 2 dem * 800k
( 3, 4, 2400000, 1400000,       0, 8,  'DaThanhToan', '2025-10-14 11:00:00'), -- 3 dem * 800k
( 4, 5, 1700000,  800000,       0, 8,  'DaThanhToan', '2025-10-18 10:30:00'), -- 2 dem * 850k
( 5, 4, 8000000, 3200000,  500000, 8,  'DaThanhToan', '2025-10-25 11:00:00'), -- 4 dem * 2000k
( 6, 5, 1000000,  100000,       0, 8,  'DaThanhToan', '2025-11-04 10:30:00'), -- 2 dem * 500k
( 7, 4, 2400000, 1400000,       0, 8,  'DaThanhToan', '2025-11-09 11:00:00'), -- 3 dem * 800k
( 8, 5, 1700000,  200000,       0, 8,  'DaThanhToan', '2025-11-13 10:30:00'), -- 2 dem * 850k
( 9, 4, 1700000,  300000,       0, 8,  'DaThanhToan', '2025-11-18 11:00:00'), -- 2 dem * 850k
(10, 5, 6000000, 1800000, 1000000, 8,  'DaThanhToan', '2025-11-24 10:30:00'), -- 3 dem * 2000k
(11, 4,17500000, 4650000, 2000000, 8,  'DaThanhToan', '2025-12-07 11:00:00'), -- 5 dem * 3500k
(12, 5, 1600000,  600000,       0, 8,  'DaThanhToan', '2025-12-13 10:30:00'), -- 2 dem * 800k
(13, 4, 1700000,       0,       0, 8,  'DaThanhToan', '2025-12-18 11:00:00'), -- 2 dem * 850k
(14, 5,10000000,       0, 1000000, 8,  'DaThanhToan', '2025-12-26 10:30:00'), -- 5 dem * 2000k
(15, 4, 8000000,       0,       0, 8,  'DaThanhToan', '2026-01-10 11:00:00'), -- 4 dem * 2000k
-- DangO: chua thanh toan
(16, 5, 4000000,  500000,       0, 8,  'ChuaThanhToan','2026-04-06 08:00:00'), -- 5 dem * 800k
(17, 4, 2400000,  100000,       0, 8,  'ChuaThanhToan','2026-04-06 08:00:00'), -- 3 dem * 800k
(18, 5,14000000, 2600000, 1000000, 8,  'ChuaThanhToan','2026-04-06 08:00:00'), -- 7 dem * 2000k
(19, 4,31500000, 2000000, 2000000, 8,  'ChuaThanhToan','2026-04-06 08:00:00'), -- 9 dem * 3500k
(20, 5, 4500000,       0,       0, 8,  'ChuaThanhToan','2026-04-06 08:00:00'); -- 3 dem * 1500k


-- ============================================================
-- 11. XEKHACH (8 dòng)
-- ============================================================
INSERT INTO XEKHACH (MaKhachHang, BienSo, LoaiXe, NgayGui, NgayLay) VALUES
( 1, '51A-12345', 'Sedan',  '2025-10-02 13:30:00', '2025-10-05 12:30:00'),
( 3, '43B-67890', 'SUV',    '2025-10-11 13:30:00', '2025-10-14 12:30:00'),
( 5, '92C-11111', 'SUV',    '2025-10-21 13:30:00', '2025-10-25 12:30:00'),
( 7, '30D-22222', 'Sedan',  '2025-11-06 13:30:00', '2025-11-09 12:30:00'),
(11, '51E-33333', 'Sedan',  '2025-12-02 13:30:00', '2025-12-07 12:30:00'),
( 1, '51A-12345', 'Sedan',  '2026-04-03 13:30:00', NULL),
( 5, '92C-11111', 'SUV',    '2026-04-02 13:30:00', NULL),
( 3, '43B-67890', 'SUV',    '2026-04-04 13:30:00', NULL);


-- ============================================================
-- 12. THEPHONG (15 dòng)
--     Dua theo schema: FK la MaKhachHang + MaPhong
-- ============================================================
INSERT INTO THEPHONG (MaDatPhong, SoThe, NgayHetHan, TrangThai) VALUES
 
-- Thẻ đã thu (khách đã trả phòng — DaTra)
( 1, 'A1B2', '2025-10-05 12:00:00', 'DaThu'),
( 2, 'C3D4', '2025-10-08 12:00:00', 'DaThu'),
( 3, 'E5F6', '2025-10-14 12:00:00', 'DaThu'),
( 4, 'G7H8', '2025-10-18 12:00:00', 'DaThu'),
( 5, 'I9J0', '2025-10-25 12:00:00', 'DaThu'),
-- Phòng Suite DP5: 4 người → 4 thẻ (minh họa 1 đặt phòng nhiều thẻ)
( 5, 'I9J1', '2025-10-25 12:00:00', 'DaThu'),
( 5, 'I9J2', '2025-10-25 12:00:00', 'DaThu'),
( 5, 'I9J3', '2025-10-25 12:00:00', 'DaThu'),
( 6, 'K1L2', '2025-11-04 12:00:00', 'DaThu'),
( 7, 'M3N4', '2025-11-09 12:00:00', 'DaThu'),
( 8, 'O5P6', '2025-11-13 12:00:00', 'MatThe'), -- khách báo mất thẻ
( 9, 'Q7R8', '2025-11-18 12:00:00', 'DaThu'),
(10, 'S9T0', '2025-11-24 12:00:00', 'DaThu'),
(11, 'U1V2', '2025-12-07 12:00:00', 'DaThu'),
(12, 'W3X4', '2025-12-13 12:00:00', 'DaThu'),
 
-- Thẻ đang hoạt động (khách đang ở — DangO)
(16, 'AA10', '2026-04-08 12:00:00', 'HoatDong'),
(17, 'BB20', '2026-04-07 12:00:00', 'HoatDong'),
(18, 'CC30', '2026-04-09 12:00:00', 'HoatDong'),
-- Phòng Suite DP18: 4 người → 2 thẻ mẫu
(18, 'CC31', '2026-04-09 12:00:00', 'HoatDong'),
(19, 'DD40', '2026-04-10 12:00:00', 'HoatDong'),
(20, 'EE50', '2026-04-08 12:00:00', 'HoatDong');
-- ============================================================
-- 13. DANHGIA (15 dòng — chi cho DATPHONG DaTra: 1-15)
-- ============================================================
INSERT INTO DANHGIA (MaDatPhong, MaKhachHang, DiemDanhGia, NoiDung, NgayDanhGia) VALUES
( 1,  1, 5, 'Phong sach se, nhan vien than thien, se quay lai!',          '2025-10-06 10:00:00'),
( 2,  2, 4, 'Phong dep, view tot nhung gia hoi cao.',                      '2025-10-09 09:00:00'),
( 3,  3, 5, 'Dich vu tuyet voi, ho tro check-in rat nhanh.',               '2025-10-15 11:00:00'),
( 4,  4, 3, 'Phong binh thuong, wifi chap cham, dieu hoa co van de.',      '2025-10-19 10:00:00'),
( 5,  5, 5, 'Suite tuyet dep, butler phuc vu chu dao, xung dang 5 sao!',   '2025-10-26 08:00:00'),
( 6,  6, 4, 'Phong gon gang, sach se. Bo an sang them gia hop ly.',        '2025-11-05 10:00:00'),
( 7,  7, 5, 'Vi tri dep, gia tot, se gioi thieu cho ban be.',               '2025-11-10 09:00:00'),
( 8,  8, 4, 'Nhan vien vui ve nhiet tinh, phong thoai mai.',               '2025-11-14 11:00:00'),
( 9,  9, 3, 'Tam duoc, nhung tieng on tu ngoai kha lon.',                  '2025-11-19 10:00:00'),
(10, 10, 5, 'Suite sang trong, view bien dep, spa cuc ky thu gian.',       '2025-11-25 09:00:00'),
(11, 11, 5, 'Phong VIP dang dong tien, butler phuc vu 24/7 rat chuyen nghiep.', '2025-12-08 10:00:00'),
(12, 12, 4, 'Phong sach, vi tri trung tam, de di lai.',                    '2025-12-14 09:00:00'),
(13, 13, 4, 'Kha tot, bo an sang phong phu nhieu lua chon.',               '2025-12-19 11:00:00'),
(14, 14, 5, 'Dich vu hang dau, gia tri xung dang, se dat phong lai.',      '2025-12-27 10:00:00'),
(15, 15, 4, 'Ho boi dep, nhan vien niet tinh, phong rong rai.',            '2026-01-11 09:00:00');

-- ============Bo sung=======

INSERT INTO LOAIPHONG (TenLoai, SucChua, GiaCoBan) VALUES
('Phong Don', 1, 500000),
('Phong Doi', 2, 800000);

INSERT INTO NHANVIEN (HoTen, BoPhan, VaiTro) VALUES
('Nguyen Van An', 'Le Tan', 'LeTan');

INSERT INTO KHACHHANG (HoTen, SoGiayTo) VALUES
('Tran Thi Lan',   '099092023456'),
('Le Quoc Bao',    '099078034567'),
('Pham Ngoc Huong','099090045678');

INSERT INTO PHONG (MaLoaiPhong, SoPhong, Tang) VALUES
(1, '101', 1),
(2, '201', 2),
(1, '102', 1);

INSERT INTO DATPHONG (MaKhachHang, MaPhong, MaNhanVien, NgayDat, NgayNhanPhong, NgayTraPhong, TrangThai, KenhDat) VALUES
(1, 1, 1, '2025-10-01', '2025-10-02 14:00:00', '2025-10-05 12:00:00', 'DaTra',  'TrucTiep'),
(2, 2, 1, '2025-11-01', '2025-11-02 14:00:00', '2025-11-05 12:00:00', 'DaHuy',  'TrucTuyen'),
(3, 3, 1, '2025-12-01', '2025-12-02 14:00:00', '2025-12-05 12:00:00', 'DaTra',  'DienThoai');

INSERT INTO THEPHONG (MaDatPhong, SoThe, NgayHetHan, TrangThai) VALUES
(1, 'A1B2', '2025-10-05 12:00:00', 'HoatDong'),
(2, 'C3D4', '2025-11-05 12:00:00', 'HoatDong'),
(3, 'E5F6', '2025-12-05 12:00:00', 'HoatDong');
-- ============================================================
-- KIEM TRA KET QUA
-- ============================================================
SELECT 'LOAIPHONG'   AS BangDuLieu, COUNT(*) AS SoDong FROM LOAIPHONG   UNION ALL
SELECT 'NHANVIEN',    COUNT(*) FROM NHANVIEN    UNION ALL
SELECT 'CALAMVIEC',   COUNT(*) FROM CALAMVIEC   UNION ALL
SELECT 'PHANCONG',    COUNT(*) FROM PHANCONG    UNION ALL
SELECT 'KHACHHANG',   COUNT(*) FROM KHACHHANG   UNION ALL
SELECT 'DICHVU',      COUNT(*) FROM DICHVU      UNION ALL
SELECT 'PHONG',       COUNT(*) FROM PHONG       UNION ALL
SELECT 'DATPHONG',    COUNT(*) FROM DATPHONG    UNION ALL
SELECT 'SUDUNGDV',    COUNT(*) FROM SUDUNGDV    UNION ALL
SELECT 'HOADON',      COUNT(*) FROM HOADON      UNION ALL
SELECT 'XEKHACH',     COUNT(*) FROM XEKHACH     UNION ALL
SELECT 'THEPHONG',    COUNT(*) FROM THEPHONG    UNION ALL
SELECT 'DANHGIA',     COUNT(*) FROM DANHGIA;
