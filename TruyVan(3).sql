USE QLKhachSan;

select * from NHANVIEN order by HoTen ASC;
select * from CALAMVIEC;
select * from PHANCONG;
select * from KHACHHANG order by HoTen ASC;
select * from DICHVU;
select * from PHONG;
select * from DATPHONG;
select * from SUDUNGDV;
select * from HOADON;
select * from XEKHACH;
select * from THEPHONG;
select * from DANHGIA;
-- Cac cau lenh truy van don gian

-- 1.them 1 khach hang
insert into KHACHHANG (HoTen, SoGiayTo, LoaiGiayTo, QuocTich, SoDienThoai, NgaySinh, PhanLoai) VALUES
('Nguyen Van A',   '004085012345', 'CCCD',     'Viet Nam',  '0932001001', '1982-03-15', 'VIP');

-- 2. Dem tong so nhan vien
select count(*) as TongSoNhanVien
from NHANVIEN;

-- 3. xem cac phong dang co nguoi o
select * 
from PHONG
where TrangThai = 'DangO'; 

-- 4. xem cac loai dich vu lien quan den "giai tri"
select * 
from DICHVU
where DanhMuc = 'giai tri';

-- 5. liet ke cac hoa don da thanh toan
select *
from HOADON
where TrangThai = 'DaThanhToan';

-- 6. Liet ke cac danh gia tich cuc(>=4)
select *
from DANHGIA 
where DiemDanhGia >=4;

-- 7.Loc nhung khach hang VIP
select HoTen, SoDienThoai, QuocTich
from KHACHHANG 
where PhanLoai = 'VIP';

-- ============CAC TRUY VAN TRUNG BINH===========

-- 8. Danh sach cac khach hang dang o va so phong cua ho
select KHACHHANG.HoTen, Phong.SoPhong, NgayNhanPhong, DATPHONG.TrangThai
from DATPHONG
join KHACHHANG on DATPHONG.MaKhachHang = KHACHHANG.MaKhachHang
join PHONG on DATPHONG.MaPhong = PHONG.MaPhong
where DATPHONG.TrangThai = 'DangO';

-- 9. Tinh tong so tien ma moi khach hang da su dung
select MaDatPhong,sum(ThanhTien) as TongTienDichVu
from SUDUNGDV
group by MaDatPhong;

-- 10. tim nhan vien theo ma hoac ho ten nhan vien
select *
from NHANVIEN
where MaNhanVien = '6' or HoTen like '%Phuong%';

-- 11. Tim cac phong chua tung duoc ai dat
select PHONG.SoPhong, PHONG.TrangThai
from PHONG
left join DATPHONG  on PHONG.MaPhong = DATPHONG.MaPhong
where DATPHONG.MaDatPhong is null;

-- 12. Tim loai phong co doanh thu cao nhat
select loaiphong.TenLoai, sum(HOADON.TongTien) as DoanhThu
from HOADON
join DATPHONG on HOADON.MaDatPhong = DATPHONG.MaDatPhong
join PHONG on DATPHONG.MaPhong = PHONG.MaPhong
join LOAIPHONG on PHONG.MaLoaiPhong = LOAIPHONG.MaLoaiPhong
group by LOAIPHONG.MaLoaiPhong
order by DoanhThu desc
limit 1;

-- =======TRUY VAN PHUC TAP=====
-- 13. Tim nhung the phong chua duoc thu hoi
select THEPHONG.MaThe,THEPHONG.SoThe, KHACHHANG.HoTen, PHONG.SoPhong, DATPHONG.NgayTraPhong,
DATPHONG.TrangThai as TrangThaiPhong,  THEPHONG.TrangThai as TrangThaiThePhong
from THEPHONG
	join DATPHONG on THEPHONG.MaDatPhong = DATPHONG.MaDatPhong
    join KHACHHANG on DATPHONG.MaKhachHang = KHACHHANG.MaKhachHang
    join PHONG on DATPHONG.MaPhong = PHONG.MaPhong
where THEPHONG.TrangThai = 'HoatDong'
and DATPHONG.TrangThai in ('DaTra','DaHuy');
-- 14. Phan tich muc do hai long theo loai phong
select LOAIPHONG.TenLoai, count(DANHGIA.MaDanhGia) as TongSoDanhGia,
	avg(DANHGIA.DiemDanhGia) as DiemDanhGiaTB,
    MIN(DANHGIA.DiemDanhGia) as DiemThapNhat
from LOAIPHONG
join PHONG on LOAIPHONG.MaLoaiPhong = PHONG.MaLoaiPhong
join DATPHONG on PHONG.MaPhong = DATPHONG.MaPhong
join DANHGIA  on DATPHONG.MaDatPhong = DANHGIA.MaDatPhong
group by LOAIPHONG.TenLoai
having DiemDanhGiaTB < 4.0 -- Chỉ hiện những loại phòng có điểm dưới xuất sắc
order by DiemDanhGiaTB ASC;

-- 15. Xem cac phuong tien qua han con trong bai xe
select XEKHACH.BienSo, XEKHACH.LoaiXe, KHACHHANG.HoTen as HoTenChuXe, 
	DATPHONG.NgayTraPhong, XEKHACH.NgayGui,
    TIMESTAMPDIFF(HOUR, DATPHONG.NgayTraPhong, NOW()) AS SoGioQuaHan
from XEKHACH
join KHACHHANG on XEKHACH.MaKhachHang = KHACHHANG.MaKhachHang
join DATPHONG on KHACHHANG.MaKhachHang = DATPHONG.MaKhachHang
where XEKHACH.NgayLay is null
	and DATPHONG.NgayTraPhong<now()
    and DATPHONG.TrangThai = 'DaTra';
    
-- =======CAC CAU LENH BO SUNG========
-- 1 update the phong da het han
update THEPHONG
set TrangThai = 'HetHan'
where NgayHetHan<now() and TrangThai = 'HoatDong';

-- 2.update khach hang->khach vip neu da luu tru >=3 lan
update KHACHHANG
set PhanLoai ='Vip' 
where MaKhachHang in (
	select MaKhachHang from (
		select MaKhachHang 
        from DATPHONG
        where TrangThai = 'DaTra'
        group by MaKhachHang
        having count(*) >=3
	) as ds
)
and PhanLoai !='VIP';
-- 3.cap nhat ngay lay xe cua khach
update XEKHACH
set NgayLay = now()
where MaKhachHang = 1 and NgayLay is null 
	and BienSo = '51A-12345';

-- 4. xoa 1 dat phong cu the
SET @ma = 2;  -- xoa phong co ma la 2
 
DELETE FROM DANHGIA  WHERE MaDatPhong = @ma;
DELETE FROM THEPHONG WHERE MaDatPhong = @ma;
DELETE FROM SUDUNGDV WHERE MaDatPhong = @ma;
DELETE FROM HOADON   WHERE MaDatPhong = @ma;
DELETE FROM DATPHONG WHERE MaDatPhong = @ma;

-- 5. xoa cac don dat phong nhung khong nhan phong trong 24h sau gio nhan phong
delete from DATPHONG 	
where TrangThai = 'DaDat'
	and NgayNhanPhong <= date_sub(now(),interval 1 day);