DROP DATABASE IF EXISTS QLKhachSan;
CREATE DATABASE QLKhachSan;
USE QLKhachSan;
CREATE table LOAIPHONG(
	MaLoaiPhong int AUTO_INCREMENT primary key,
    TenLoai varchar(50) not null,
    SucChua int not null,
    TienNghi  text,
    GiaCoBan decimal(10, 2) not null check(GiaCoBan > 0)
    
);
create table NHANVIEN(
	MaNhanVien int AUTO_INCREMENT primary key,
    HoTen varchar(50) not null,
    BoPhan varchar(50) not null,
    ChucVu varchar(50),
    SoDienThoai varchar(15) ,
    VaiTro enum('LeTan','QuanLy','KeToan','BuongPhong','BaoVe') not null
    );
create table CALAMVIEC(
	MaCa int auto_increment primary key,
    PhanLoai enum('CaSang','CaChieu','CaToi','CaDem'),
    GioBatDau Time not null,
    GioKetThuc time not null,
    HeSoLuong double default 1.0
    );
create table PHANCONG(
	MaPhanCong int auto_increment primary key,
    MaNhanVien int not null,
    MaCa int not null,
    NgayLamViec Date not null,
    TrangThai enum('DaCheckIn', 'Vang', 'Tre', 'HoanThanh') default 'DaCheckIn',
    foreign key (MaNhanVien) references NHANVIEN(MaNhanVien),
    foreign key(MaCa) references CALAMVIEC(MaCa)
    );
create table KHACHHANG(
	MaKhachHang int AUTO_INCREMENT primary key,
    HoTen varchar(50) not null,
    SoGiayTo varchar(20) unique,
    LoaiGiayTo enum('CCCD','HoChieu','TheDinhCu') default 'CCCD',
    QuocTich varchar(20) default 'Viet Nam',
    SoDienThoai varchar(20),
    NgaySinh date,
    PhanLoai enum('Thuong', 'VIP', 'DoanhNghiep') default 'Thuong'
    );
create table DICHVU(
	MaDichVu int AUTO_INCREMENT primary key,
    TenDichVu varchar(50) not null,
    DanhMuc varchar(50),
    DonGia decimal(10,2) not null check(DonGia > 0),
    DonViTinh varchar(20)
    );
create table PHONG(
	MaPhong int AUTO_INCREMENT primary key,
    MaLoaiPhong int not null,
    SoPhong varchar(20) unique,
    Tang int not null check(Tang >= 1),
    TrangThai enum('Trong','DangO','DangDon','BaoTri') DEFAULT 'Trong',
    MoTa text,
    foreign key (MaLoaiPhong) references LOAIPHONG(MaLoaiPhong)
);
create table DATPHONG(
	MaDatPhong int AUTO_INCREMENT primary key,
    MaKhachHang int not null,
    MaPhong int not null,
    MaNhanVien int not null,
    NgayDat date not null,
	NgayNhanPhong datetime not null,
    NgayTraPhong datetime not null,
    TrangThai enum('DaDat','DangO','DaTra','DaHuy') default 'DaDat',
    KenhDat enum('TrucTiep','TrucTuyen','DienThoai','DaiLy'),
    TienCoc decimal(10,2) default 0,
    foreign key (MaKhachHang) references KHACHHANG(MaKhachHang),
    foreign key(MaPhong) references PHONG(MaPhong),
    foreign key (MaNhanVien) references NHANVIEN(MaNhanVien),
    constraint CheckNgayThue CHECK (NgayTraPhong >= NgayNhanPhong)
    );
create table SUDUNGDV(
	MaSuDung int AUTO_INCREMENT primary key,
    MaDatPhong int not null,
    MaDichVu int not null,
    SoLuong int not null,
    ThoiGian DATETIME DEFAULT CURRENT_TIMESTAMP,
    ThanhTien decimal(10,2),
    foreign key(MaDatPhong) references DATPHONG(MaDatPhong),
    foreign key(MaDichVu) references DICHVU(MaDichVu)
    );
create table HOADON(
	MaHoaDon int AUTO_INCREMENT primary key,
    MaDatPhong int not null,
    MaNhanVien int not null,
    TienPhong decimal(10,2) not null,
	TienDichVu decimal(10,2) not null,
	GiamGia DECIMAL(10,2) DEFAULT 0,
    ThueVAT decimal(5,2) default 0,
    TongTien decimal(10,2) as ((TienPhong+TienDichVu-GiamGia) * (1+ ThueVAT/100)) stored,
    TrangThai enum('ChuaThanhToan','DaThanhToan','HoanTra'),
    NgayLap DATETIME DEFAULT CURRENT_TIMESTAMP,
    foreign key(MaDatPhong) references DATPHONG(MaDatPhong),
    foreign key(MaNhanVien) references NHANVIEN(MaNhanVien)
    );
create table XEKHACH(
	MaXe int AUTO_INCREMENT primary key,
    MaKhachHang int not null,
    BienSo varchar(20) not null,
    LoaiXe varchar(20),
    NgayGui datetime,
    NgayLay datetime,
    foreign key (MaKhachHang) references KHACHHANG(MaKhachHang)
    );
    create table THEPHONG(
    MaThe int AUTO_INCREMENT primary key,
    SoThe varchar(20) not null,
    MaDatPhong int not null,
    NgayHetHan datetime,
    TrangThai enum ('HoatDong','HetHan','MatThe','DaThu') DEFAULT 'HoatDong',
    foreign key(MaDatPhong) references DATPHONG(MaDatPhong)
    );
    create table DANHGIA(
    MaDanhGia int AUTO_INCREMENT primary key,
    MaDatPhong int not null,
    MaKhachHang int not null,
    DiemDanhGia int NOT NULL CHECK (DiemDanhGia BETWEEN 1 AND 5),
    NoiDung text,
    NgayDanhGia DATETIME DEFAULT CURRENT_TIMESTAMP,
    foreign key(MaDatPhong) references DATPHONG(MaDatPhong),
    foreign key(MaKhachHang) references KHACHHANG(MaKhachHang)
    );
