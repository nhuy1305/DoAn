-- T?o CSDL
CREATE DATABASE HoaTuoiShop;
GO

USE HoaTuoiShop;
GO

-- B?ng s?n ph?m
CREATE TABLE SanPham (
    MaSP INT IDENTITY(1,1) PRIMARY KEY,
    TenSP NVARCHAR(100) NOT NULL,
    Gia DECIMAL(18,2) NOT NULL,
    MoTa NVARCHAR(500),
    HinhAnh NVARCHAR(200),
    LoaiSP NVARCHAR(50)
);

-- B?ng ng??i dùng
CREATE TABLE NguoiDung (
    MaND INT IDENTITY(1,1) PRIMARY KEY,
    TenDangNhap NVARCHAR(50) UNIQUE NOT NULL,
    MatKhau NVARCHAR(100) NOT NULL,
    VaiTro NVARCHAR(20) CHECK (VaiTro IN ('Admin','User')) NOT NULL
);

-- B?ng ??n hàng
CREATE TABLE DonHang (
    MaDH INT IDENTITY(1,1) PRIMARY KEY,
    MaND INT NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    TrangThai NVARCHAR(50) DEFAULT N'Ch? x? lý',
    FOREIGN KEY (MaND) REFERENCES NguoiDung(MaND)
);

-- B?ng chi ti?t ??n hàng
CREATE TABLE ChiTietDonHang (
    MaDH INT NOT NULL,
    MaSP INT NOT NULL,
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18,2) NOT NULL,
    PRIMARY KEY (MaDH, MaSP),
    FOREIGN KEY (MaDH) REFERENCES DonHang(MaDH),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);

CREATE TABLE SanPham (
    MaSP INT PRIMARY KEY IDENTITY,          
    TenSP NVARCHAR(200),                     
    GiaGoc DECIMAL(18,2),                    
    GiaKhuyenMai DECIMAL(18,2),              
    HinhAnh NVARCHAR(500),                  
    LoaiHoa NVARCHAR(100),                  
    MoTa NVARCHAR(MAX)                       
);

CREATE TABLE GioHang (
    MaGH INT PRIMARY KEY IDENTITY,           
    MaSP INT,                                
    SoLuong INT,                            
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);
