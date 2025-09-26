CREATE DATABASE QuanLySinhVien;
GO

USE qlsv;
GO

CREATE TABLE Lop(
    MaLop VARCHAR(10) PRIMARY KEY,
    TenLop NVARCHAR(50)
);

CREATE TABLE SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(50),
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    MaLop VARCHAR(10),
    FOREIGN KEY (MaLop) REFERENCES Lop(MaLop)
);

CREATE TABLE MonHoc (
    MaMH VARCHAR(10) PRIMARY KEY,
    TenMH NVARCHAR(50)
);

CREATE TABLE Diem (
    MaSV VARCHAR(10),
    MaMH VARCHAR(10),
    DiemThi FLOAT,
    PRIMARY KEY (MaSV, MaMH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH)
);
INSERT INTO Lop VALUES ('L01', N'Lớp 1');

INSERT INTO SinhVien VALUES ('SV01', N'Nguyễn Văn A', '2002-01-01', N'Nam', 'L01');

INSERT INTO MonHoc VALUES ('MH01', N'Toán'), ('MH02', N'Văn');

INSERT INTO Diem VALUES 
('SV01', 'MH01', 8.5),
('SV01', 'MH02', 7.0);

SELECT * FROM SinhVien;
SELECT * FROM Diem;

SELECT * FROM SinhVien;
SELECT * FROM MonHoc;


INSERT INTO SinhVien VALUES ('SV02', N'Lê Thị B', '2003-05-10', N'Nữ', 'L01');
INSERT INTO Diem VALUES ('SV02', 'MH01', 9.0);

UPDATE Diem SET DiemThi = 9.5 WHERE MaSV = 'SV01' AND MaMH = 'MH01';

DELETE FROM Diem WHERE MaSV = 'SV02';
DELETE FROM SinhVien WHERE MaSV = 'SV02';
SELECT DISTINCT GioiTinh FROM SinhVien;

SELECT * FROM SinhVien WHERE GioiTinh = N'Nam';
SELECT * FROM SinhVien WHERE YEAR(NgaySinh) > 2002;

SELECT * FROM SinhVien WHERE GioiTinh = N'Nam' AND MaLop = 'L01';
SELECT * FROM SinhVien WHERE GioiTinh = N'Nữ' OR MaLop = 'L01';
