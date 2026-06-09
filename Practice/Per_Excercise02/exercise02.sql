--Cau II.1
CREATE USER DTH225650_QLBV IDENTIFIED BY DTH225650_QLBV 
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT CREATE SESSION, CREATE TABLE TO DTH225650_QLBV;


--Cau II.2.a 
CREATE TABLE LoaiDV (
    MaLoai NVARCHAR2(5) PRIMARY KEY CHECK (REGEXP_LIKE(MaLoai, 'L\d{2}')),
    TenLoai NVARCHAR2(50),
    GhiChu NVARCHAR2(50)
);

CREATE TABLE DichVu (
    MaDV NVARCHAR2(6) PRIMARY KEY CHECK (REGEXP_LIKE(MaDV, 'L\d{5}')),
    TenDV NVARCHAR2(100),
    DVT NVARCHAR2(10),
    DonGia INTEGER,
    MaLoai NVARCHAR2(5),
    FOREIGN KEY (MaLoai) REFERENCES LoaiDV(MaLoai)
);


CREATE TABLE BenhNhan (
    MaBN NVARCHAR2(5) PRIMARY KEY CHECK (REGEXP_LIKE(MaBN, '\d{5}')),
    HoTen NVARCHAR2(50),
    NgaySinh DATE,
    Phai NVARCHAR2(5),
    DiaChi NVARCHAR2(50),
    DienThoai NVARCHAR2(12)
);


CREATE TABLE CT_SuDung_DV (
    MaBN NVARCHAR2(5),
    MaDV NVARCHAR2(6),
    NgaySD DATE,
    SoLuong INTEGER CHECK (SoLuong > 0),
    PhuThem INTEGER,
    ThanhTien INTEGER,
    PRIMARY KEY (MaBN, MaDV, NgaySD),
    FOREIGN KEY (MaBN) REFERENCES BenhNhan(MaBN),
    FOREIGN KEY (MaDV) REFERENCES DichVu(MaDV)
);

--Cau II.2.b
insert into LoaiDV values ('L01','Cham soc be tai nha','');
insert into LoaiDV values ('L02','Tai benh vien','');
insert into LoaiDV values ('L03','Cham soc benh nhan va san phu tai nha','');
insert into LoaiDV values ('L04','Kham suc khoe','');
insert into LoaiDV values ('L05','Dich vu khac','');

insert into DichVu values ('L01001','Tam be, lam ron','Lan',100000,'L01');
insert into DichVu values ('L01002','Cham soc ron','Lan',800000,'L01');
insert into DichVu values ('L01003','Cat chi - thay bang','Lan',80000,'L01');
insert into DichVu values ('L01004','Lam thuoc','Lan',80000,'L01');
insert into DichVu values ('L01005','Xo lo tai be','Lan',80000,'L01');
insert into DichVu values ('L01006','Massage cho be','Lan',80000,'L01');
insert into DichVu values ('L02001','Massage phuc hoi suc khoe cho san phu va benh nhan','Lan',200000,'L02');
insert into DichVu values ('L02002','Chuyen benh nhan tu benh vien ve nha hay nguoc lai','Km',15000,'L02');
insert into DichVu values ('L02003','Kham benh VIP','Lan',100000,'L02');
insert into DichVu values ('L03001','Kham benh tai nha','Lan',400000,'L03');
insert into DichVu values ('L03002','Thay bang vet thuong tai nha','dm2',50000,'L03');
insert into DichVu values ('L03003','Thong tieu tai nha','Lan',200000,'L03');
insert into DichVu values ('L03004','Rut ong thong tieu','Lan',100000,'L03');
insert into DichVu values ('L03005','Xet nghiem, lay mau tai nha','Mau',50000,'L03');
insert into DichVu values ('L04001','Kham suc khoe dinh ky cho CBCNV va truong hoc','Nguoi',70000,'L04');
insert into DichVu values ('L04002','Kham suc khoe di lam','Nguoi',100000,'L04');
insert into DichVu values ('L04003','Kham suc khoe tong quat','Nguoi',200000,'L04');
insert into DichVu values ('L05001','Truyen thong suc khoe cho cac cong ty va truong hoc','Lan',2000000,'L05');

insert into BenhNhan values ('00001','Tran Thi Thanh',to_date('12/12/2013','dd/mm/yyyy'),'Nu','13-Tran Hung Dao-Long Xuyen-AG','0918-035897');
insert into BenhNhan values ('00002','Vo Thanh Ai',to_date('10/12/1975','dd/mm/yyyy'),'Nam','13-Tran Hung Dao-Long Xuyen-AG','0903-485932');
insert into BenhNhan values ('00003','Bui Quang Thai',to_date('11/11/1978','dd/mm/yyyy'),'Nam','Phung Hiep-Kien Giang','01234-035867');
insert into BenhNhan values ('00004','Le Thi Tuyet',to_date('4/2/1983','dd/mm/yyyy'),'Nu','Tri Ton-AG','0913-035757');
insert into BenhNhan values ('00005','Ha Anh Tuan',to_date('30/11/2013','dd/mm/yyyy'),'Nam','56-Ha Hoang Ho-Long Xuyen-AG','0918-035282');
insert into BenhNhan values ('00006','Truong tieu hoc Binh Chanh','','','Chau Phu-AG','0908-895897');
insert into BenhNhan values ('00007','Le Hong Thang',to_date('17/12/1970','dd/mm/yyyy'),'Nam','Phu Tan-AG','01234-033456');
insert into BenhNhan values ('00008','Tran Thanh Phong',to_date('28/10/1989','dd/mm/yyyy'),'Nam','558-Le Anh Xuan-Long Xuyen-AG','01236-033456');
insert into BenhNhan values ('00009','Le Van Tong',to_date('5/12/2013','dd/mm/yyyy'),'Nam','23-Bui Thi Xuan-Long Xuyen-AG','0903-035723');
insert into BenhNhan values ('00010','Tran Thi Mai',to_date('3/12/1978','dd/mm/yyyy'),'Nu','34-Le Hong Phong-Long Xuyen-AG','0938-035897');

insert into CT_SuDung_DV values ('00001','L01002',to_date('16/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00001','L01004',to_date('20/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00001','L01005',to_date('20/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00001','L01006',to_date('21/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00002','L03001',to_date('03/11/2017','dd/mm/yyyy'),1,40000,400000);
insert into CT_SuDung_DV values ('00003','L03001',to_date('01/10/2017','dd/mm/yyyy'),1,48000,480000);
insert into CT_SuDung_DV values ('00003','L03005',to_date('01/10/2017','dd/mm/yyyy'),3,15000,150000);
insert into CT_SuDung_DV values ('00004','L02001',to_date('09/10/2017','dd/mm/yyyy'),1,30000,300000);
insert into CT_SuDung_DV values ('00004','L02003',to_date('09/10/2017','dd/mm/yyyy'),1,10000,100000);
insert into CT_SuDung_DV values ('00005','L01002',to_date('02/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00005','L01004',to_date('05/12/2017','dd/mm/yyyy'),1,80000,80000);
insert into CT_SuDung_DV values ('00005','L01006',to_date('05/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00006','L04001',to_date('06/10/2017','dd/mm/yyyy'),60,420000,4200000);
insert into CT_SuDung_DV values ('00007','L02002',to_date('11/10/2017','dd/mm/yyyy'),250,375000,3750000);
insert into CT_SuDung_DV values ('00008','L04003',to_date('05/11/2017','dd/mm/yyyy'),1,20000,200000);
insert into CT_SuDung_DV values ('00009','L01002',to_date('18/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00009','L01006',to_date('18/12/2017','dd/mm/yyyy'),1,8000,80000);
insert into CT_SuDung_DV values ('00010','L03001',to_date('05/11/2017','dd/mm/yyyy'),1,40000,400000);
insert into CT_SuDung_DV values ('00010','L03005',to_date('05/11/2017','dd/mm/yyyy'),1,5000,50000);

SELECT * FROM LoaiDV
SELECT * FROM DichVu
SELECT * FROM BenhNhan
SELECT * FROM CT_SuDung_DV

--Chinh ngay he thong trong Oracle
alter session set NLS_DATE_FORMAT='dd/mm/yyyy';

--Cau II.3.a
--BGD
CREATE USER DTH225650_BGD IDENTIFIED BY DTH225650_BGD
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT INSERT, UPDATE, DELETE ON LoaiDV TO DTH225650_BGD;
GRANT INSERT, UPDATE, DELETE ON DichVu TO DTH225650_BGD;
GRANT INSERT, UPDATE, DELETE ON BenhNhan TO DTH225650_BGD;
GRANT INSERT, UPDATE, DELETE ON CT_SuDung_DV TO DTH225650_BGD;
GRANT CREATE SESSION TO DTH225650_BGD;

-- BN
CREATE USER DTH225650_BN IDENTIFIED BY DTH225650_BN
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT INSERT ON CT_SuDung_DV TO DTH225650_BN;

-- KT
CREATE USER DTH225650_KT IDENTIFIED BY DTH225650_KT
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT INSERT, UPDATE ON BenhNhan TO DTH225650_KT;
GRANT INSERT, UPDATE ON CT_SuDung_DV TO DTH225650_KT;

-- QT
CREATE USER DTH225650_QT IDENTIFIED BY DTH225650_QT
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS; 
GRANT INSERT, UPDATE, DELETE ON LoaiDV TO DTH225650_QT;
GRANT INSERT, UPDATE, DELETE ON DichVu TO DTH225650_QT;
GRANT INSERT, UPDATE, DELETE ON BenhNhan TO DTH225650_QT;
GRANT INSERT, UPDATE, DELETE ON CT_SuDung_DV TO DTH225650_QT;

--II.3.b
Create role r_SelectAll;
GRANT r_SelectAll TO DTH225650_BGD, DTH225650_BN, DTH225650_KT, DTH225650_QT;
 
GRANT  select ON LoaiDV TO r_SelectAll;
GRANT select ON DichVu TO r_SelectAll;
GRANT select ON BenhNhan TO r_SelectAll;
GRANT select ON CT_SuDung_DV TO r_SelectAll;

select * from DTH225650_QLBV.BenhNhan

--Cau II.3.c
GRANT CREATE SESSION TO DTH225650_KT;

UPDATE DTH225650_QLBV.CT_SuDung_DV
SET PhuThem = ThanhTien * 0.15
WHERE MaDV = 'L01002';

COMMIT;

SELECT * FROM DTH225650_QLBV.CT_SuDung_DV WHERE MaDV = 'L01002';

--Cau II.4
GRANT CREATE PROCEDURE TO DTH225650_QLBV;

SELECT 
  bn.MaBN, 
  bn.HoTen, 
  dv.MaDV, 
  dv.TenDV, 
  sd.NgaySD, 
  sd.PhuThem, 
  sd.ThanhTien
FROM 
  BenhNhan bn
  JOIN CT_SuDung_DV sd ON bn.MaBN = sd.MaBN
  JOIN DichVu dv ON sd.MaDV = dv.MaDV;

CREATE OR REPLACE PROCEDURE InChiTietSDDV(vMaBN NVARCHAR2)
IS
BEGIN
  DBMS_OUTPUT.PUT_LINE('======== CHI TIET SU DUNG DICH VU =======');
  DBMS_OUTPUT.PUT_LINE('Ma benh nhan: ' || vMaBN);
  DBMS_OUTPUT.PUT_LINE('-----------------------------------------');
  DBMS_OUTPUT.PUT_LINE(
    RPAD('ma', 10) ||
    RPAD('dv-Ten', 25) ||
    RPAD('dv-NgaySuDung', 15) ||
    RPAD('PhuThem', 10) ||
    'ThanhTien'
  );
  DBMS_OUTPUT.PUT_LINE('-----------------------------------------');

  FOR rec IN (
    SELECT 
      dv.MaDV, 
      dv.TenDV, 
      sd.NgaySD, 
      sd.PhuThem, 
      sd.ThanhTien
    FROM 
      DichVu dv
      JOIN CT_SuDung_DV sd ON dv.MaDV = sd.MaDV
    WHERE 
      sd.MaBN = vMaBN
  )
  LOOP
    DBMS_OUTPUT.PUT_LINE(
      RPAD(rec.MaDV, 10) ||
      RPAD(SUBSTR(rec.TenDV, 1, 25), 25) ||
      RPAD(TO_CHAR(rec.NgaySD, 'dd/mm/yyyy'), 15) ||
      RPAD(TO_CHAR(rec.PhuThem), 10) ||
      TO_CHAR(rec.ThanhTien)
    );
  END LOOP;

  DBMS_OUTPUT.PUT_LINE('==============================================================');
END;
/
SET SERVEROUTPUT ON;
EXEC InChiTietSDDV('00001');  

--Cau II.5
--d1
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

--d2
UPDATE DTH225650_QLBV.CT_SuDung_DV
SET PhuThem = 15000
WHERE MaBN = '00001' AND MaDV = 'L01002';

-- KHÔNG COMMIT
--d3
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

--d4
UPDATE DTH225650_QLBV.CT_SuDung_DV
SET PhuThem = 20000
WHERE MaBN = '00001' AND MaDV = 'L01002';

--d5
COMMIT;
--d6
UPDATE DTH225650_QLBV.CT_SuDung_DV
SET PhuThem = 20000
WHERE MaBN = '00001' AND MaDV = 'L01002';
--d7
SELECT * FROM DTH225650_QLBV.CT_SuDung_DV

--d8
ROLLBACK;
--d9
SELECT * FROM DTH225650_QLBV.CT_SuDung_DV



