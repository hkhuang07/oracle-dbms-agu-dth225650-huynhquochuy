-- 1. Tạo user MSSV_QLKho (Đăng nhập bằng quyền SYS hoặc SYSTEM)
CREATE USER DTH225647_QLKho IDENTIFIED BY DTH225647_QLKho 
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;

GRANT CREATE SESSION, CREATE TABLE, CREATE ROLE, CREATE PROCEDURE, CREATE VIEW TO DTH225647_QLKho;

-- ==========================================================
-- 2. Đăng nhập bằng user DTH225647_QLKho để làm các câu sau
-- ==========================================================
-- 2a. Tạo cấu trúc bảng và ràng buộc
CREATE TABLE KhachHang (
    MaKH NVARCHAR2(10) PRIMARY KEY,	
    TenKH NVARCHAR2(40),
    DiaChiKH NVARCHAR2(30),
    DonViKH NVARCHAR2(30)
);

CREATE TABLE Kho (
    MaKho NVARCHAR2(5) PRIMARY KEY,
    TenKho NVARCHAR2(40),
    DiaChiKho NVARCHAR2(40),
    CONSTRAINT CHK_MaKho CHECK (REGEXP_LIKE(MaKho, '^KH\d{3}$'))
);

CREATE TABLE HoaDon (
    SoHD NVARCHAR2(5) PRIMARY KEY,
    NgayHD DATE,
    LoaiHD NVARCHAR2(10),
    MaKH NVARCHAR2(10),
    MaKho NVARCHAR2(5),
    TriGia FLOAT,
    Thue FLOAT,
    TriGiaTang FLOAT,
    DienGiaiHD NVARCHAR2(50),
    CONSTRAINT CHK_SoHD CHECK (REGEXP_LIKE(SoHD, '^\d{3}$')),
    CONSTRAINT CHK_TriGia CHECK (TriGia > 0),
    CONSTRAINT FK_HD_KH FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    CONSTRAINT FK_HD_Kho FOREIGN KEY (MaKho) REFERENCES Kho(MaKho)
);

-- 2b. Chèn dữ liệu mẫu
ALTER SESSION SET NLS_DATE_FORMAT = 'DD/MM/YYYY';

--Bang KhachHang
insert into KhachHang values ('CTA00001','Nguyen Dong De','Thot Not - Can Tho','');
insert into KhachHang values ('CTA00002','Tran Thi Dieu','TP. Can Tho','');
insert into KhachHang values ('CTA00003','Huynh Anh Dung','Thanh Tri - Soc Trang','');
insert into KhachHang values ('CTA00004','Mac Hong Diem','Cau Ngang - Tra Vinh','');
insert into KhachHang values ('CTA00005','Nguyen Thanh','Binh Minh - Vinh Long','');

insert into KhachHang values ('CTB00006','La Hong Ngan','Chau Phu - An Giang','');
insert into KhachHang values ('CTB00007','Huynh Van Dam','Tan Chau - An Giang','');
insert into KhachHang values ('CTB00008','Tran Van Doan','Tam Binh - Vinh Long','');
insert into KhachHang values ('CTB00009','Bui Truc Linh','Thoai Son - An Giang','');
insert into KhachHang values ('CTB00010','Pham Tan Loi','Mo Cay - Ben Tre','');

--Bang Kho
insert into Kho values ('KH001','Kho hang 01','So 04 - Hung Vuong - An Giang');
insert into Kho values ('KH002','Kho hang 02','So 25 - Nguyen Van Cu - An Giang');
insert into Kho values ('KH003','Kho hang 03','So 120 - Tran Hung Dao - An Giang');
insert into Kho values ('KH004','Kho hang 04','So 45 - Ly Thai To - An Giang');
insert into Kho values ('KH005','Kho hang 05','So 85 - Dinh Tien Hoang - An Giang');
insert into Kho values ('KH006','Kho hang 06','So 95 - Bui Thi Xuan - An Giang');

--Bang HoaDon
insert into HoaDon values ('001',to_date('01/03/2013','dd/mm/yyyy'),'Nhap','CTA00001','KH004',20000,0.05,0,'');
insert into HoaDon values ('002',to_date('01/02/2013','dd/mm/yyyy'),'Xuat','CTA00002','KH001',30000,0.05,0,'');
insert into HoaDon values ('003',to_date('01/04/2013','dd/mm/yyyy'),'Nhap','CTA00003','KH002',15000,0.05,0,'');
insert into HoaDon values ('004',to_date('20/01/2013','dd/mm/yyyy'),'Nhap','CTA00004','KH005',16000,0.1,0,'');
insert into HoaDon values ('005',to_date('13/03/2013','dd/mm/yyyy'),'Xuat','CTB00006','KH002',34000,0.1,0,'');

insert into HoaDon values ('006',to_date('24/01/2013','dd/mm/yyyy'),'Xuat','CTB00007','KH001',32000,0.05,0,'');
insert into HoaDon values ('007',to_date('04/03/2013','dd/mm/yyyy'),'Nhap','CTB00008','KH002',24000,0.1,0,'');
insert into HoaDon values ('008',to_date('04/4/2013','dd/mm/yyyy'),'Xuat','CTB00009','KH003',35000,0.1,0,'');
insert into HoaDon values ('009',to_date('15/03/2013','dd/mm/yyyy'),'Nhap','CTA00001','KH004',39000,0.1,0,'');
insert into HoaDon values ('010',to_date('26/03/2013','dd/mm/yyyy'),'Nhap','CTA00002','KH001',37000,0.05,0,'');

insert into HoaDon values ('011',to_date('11/03/2013','dd/mm/yyyy'),'Xuat','CTA00003','KH002',23000,0.05,0,'');
insert into HoaDon values ('012',to_date('4/01/2013','dd/mm/yyyy'),'Xuat','CTB00006','KH003',36000,0.1,0,'');
insert into HoaDon values ('013',to_date('30/01/2013','dd/mm/yyyy'),'Nhap','CTB00007','KH002',78000,0.1,0,'');
insert into HoaDon values ('014',to_date('16/03/2013','dd/mm/yyyy'),'Nhap','CTB00008','KH001',25000,0.1,0,'');
insert into HoaDon values ('015',to_date('15/03/2013','dd/mm/yyyy'),'Xuat','CTB00006','KH005',56000,0.05,0,'');
COMMIT;

-- 3a. Tạo các loại người dùng (User)
CREATE USER DTH225650BanGD IDENTIFIED BY UserBanGD;
CREATE USER DTH225650KhachHang IDENTIFIED BY UserKhachHang;
CREATE USER DTH225650KeToan IDENTIFIED BY UserKeToan;
CREATE USER DTH225650QuanTri IDENTIFIED BY UserQuanTri;

GRANT CREATE SESSION TO DTH225650BanGD, DTH225650KhachHang, DTH225650KeToan, DTH225650QuanTri;

-- Phân quyền cụ thể
GRANT SELECT ON KhachHang TO DTH225650KhachHang;
GRANT SELECT, INSERT, UPDATE ON KhachHang TO DTH225650KeToan;
GRANT SELECT, INSERT, UPDATE ON Kho TO DTH225650KeToan;
GRANT SELECT, INSERT, UPDATE ON HoaDon TO DTH225650KeToan;

-- 3b. Tạo Role r_All
CREATE ROLE r_All;
GRANT SELECT, UPDATE, INSERT, DELETE ON KhachHang TO r_All;
GRANT SELECT, UPDATE, INSERT, DELETE ON Kho TO r_All;
GRANT SELECT, UPDATE, INSERT, DELETE ON HoaDon TO r_All;

GRANT r_All TO DTH225650BanGD, DTH225650QuanTri;

-- Kiểm tra quyền Select từ Ban Giám Đốc
-- SELECT * FROM DTH225647_QLKho.HoaDon;

-- 3c. Đăng nhập UserKeToan để cập nhật
-- UPDATE DTH225647_QLKho.HoaDon SET TriGiaTang = TriGia * 0.1 WHERE MaKH LIKE 'CTA%';
-- COMMIT;

-- 4. Procedure in chi tiết hóa đơn của một kho
GRANT CREATE PROCEDURE TO DTH225647_QLKho;

CREATE OR REPLACE PROCEDURE SP_InChiTietKho(p_MaKho NVARCHAR2) IS
    CURSOR c_hd IS 
        SELECT k.MaKho, k.TenKho, kh.TenKH, h.TriGia
        FROM Kho k
        JOIN HoaDon h ON k.MaKho = h.MaKho
        JOIN KhachHang kh ON h.MaKH = kh.MaKH
        WHERE k.MaKho = p_MaKho;
BEGIN
    FOR rec IN c_hd LOOP
        DBMS_OUTPUT.PUT_LINE('Ma Kho: ' || rec.MaKho || ' - Ten Kho: ' || rec.TenKho || 
                             ' - Khach: ' || rec.TenKH || ' - Tri gia: ' || rec.TriGia);
    END LOOP;
END;
/

CREATE OR REPLACE PROCEDURE Product_PrintDetails(p_MaKho NVARCHAR2)
IS
BEGIN
    -- Sử dụng Cursor FOR LOOP với câu lệnh SELECT trực tiếp
    FOR variable IN (
        SELECT k.MaKho, k.TenKho, kh.TenKH, h.TriGia
        FROM Kho k, HoaDon h, KhachHang kh
        WHERE h.MaKho = k.MaKho 
          AND h.MaKH = kh.MaKH 
          AND k.MaKho = p_MaKho
    ) -- Cần đóng ngoặc tròn cho câu SELECT tại đây
    LOOP
        DBMS_OUTPUT.PUT_LINE('Ma Kho: ' || variable.MaKho || 
                             ' - Ten Kho: ' || variable.TenKho || 
                             ' - Khach: ' || variable.TenKH || 
                             ' - Tri gia: ' || variable.TriGia);
    END LOOP;
END;
/
-- Gọi procedure để kiểm tra
SET SERVEROUTPUT ON;
EXECUTE Product_PrintDetails('0003');



CREATE OR REPLACE FUNCTION FN_Product_PrintDetails(p_MaKho NVARCHAR2) 
RETURN NUMBER 
IS
    v_Count NUMBER := 0;
BEGIN
    -- Sử dụng Cursor FOR LOOP với câu lệnh SELECT trực tiếp theo format yêu cầu
    FOR variable IN (
        SELECT k.MaKho, k.TenKho, kh.TenKH, h.TriGia
        FROM Kho k, HoaDon h, KhachHang kh
        WHERE h.MaKho = k.MaKho 
          AND h.MaKH = kh.MaKH 
          AND k.MaKho = p_MaKho
    ) 
    LOOP
        DBMS_OUTPUT.PUT_LINE('Ma Kho: ' || variable.MaKho || 
                             ' - Ten Kho: ' || variable.TenKho || 
                             ' - Khach: ' || variable.TenKH || 
                             ' - Tri gia: ' || variable.TriGia);
        v_Count := v_Count + 1; -- Đếm số dòng đã in
    END LOOP;

    RETURN v_Count; -- Function bắt buộc phải có RETURN
END;
/

SET SERVEROUTPUT ON;
DECLARE
    v_Result NUMBER;
BEGIN
    v_Result := FN_Product_PrintDetails('0003');
    DBMS_OUTPUT.PUT_LINE('--> Tong so hoa don da in: ' || v_Result);
END;
/


SELECT FN_Product_PrintDetails('0003') AS SoLuongHoaDon FROM DUAL;

-- Thực thi procedure
SET SERVEROUTPUT ON;
EXEC SP_InChiTietKho('KH001');

-- 5. Giao dịch (Transaction) - Mô phỏng các bước
-- Dòng 1(BanGD)
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- Dòng 2(BanGD)
UPDATE HoaDon SET Thue = 0.1 WHERE SoHD = '001';

-- Dòng 3(KeToan)
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- Dòng 4(KeToan)
UPDATE HoaDon SET Thue = 0.15 WHERE SoHD = '001'; 
--> NHẬN XÉT: Phiên KeToan bị treo (Wait) vì dòng '001' đang bị khóa bởi BanGD.

-- Dòng 5 (BanGD Commit)
COMMIT;
--> NHẬN XÉT: Ngay sau khi BanGD Commit, phiên KeToan hết bị treo và thực hiện lệnh update thành công.
-- Dòng 6
UPDATE HoaDon SET Thue = 0.15 WHERE SoHD = '001'; 

-- Dòng 7 (BanGD quan sát)
SELECT * FROM HoaDon;
--> NHẬN XÉT: BanGD thấy kết quả Thue = 0.1 (do KeToan chưa commit).

-- Dòng 8 (KeToan Rollback)
ROLLBACK;
--> NHẬN XÉT: Kết quả Thue quay về 0.1 (giá trị cuối cùng được commit bởi BanGD).

-- Dòng 9 (BanGD quan sát)
SELECT * FROM HoaDon;


