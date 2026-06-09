-- II.1
CREATE USER DTH225650QLDuAn IDENTIFIED BY DTH225650QLDuAn 
 DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
 
 -- II.2a
GRANT CREATE SESSION, CREATE TABLE TO DTH225650QLDuAn;
 
CREATE TABLE ChuDuAn ( 
    MaChuDuAn NVARCHAR2(4) PRIMARY KEY, 
    TenChuDuAn NVARCHAR2(50), 
    DiaChi NVARCHAR2(50),
    CONSTRAINT CHK_MaChuDuAn CHECK (REGEXP_LIKE(MaChuDuAn, '^[0-9]{4}$'))
); 

CREATE TABLE ChuThau ( 
    MaChuThau NVARCHAR2(4) PRIMARY KEY, 
    TenChuThau NVARCHAR2(50), 
    NguoiDaiDien NVARCHAR2(50), 
    DiaChiChuThau NVARCHAR2(50),
    VonDieuLe INTEGER,
    CONSTRAINT CHK_MaChuThau CHECK (REGEXP_LIKE(MaChuThau, '^C[0-9]{3}$')),
    CONSTRAINT CHK_VonDieuLe CHECK (VonDieuLe > 0)
);

CREATE TABLE DuAn ( 
    MaDuAn NVARCHAR2(4) PRIMARY KEY, 
    TenDuAn NVARCHAR2(50), 
    DiaChiDuAn NVARCHAR2(50),
    KinhPhiDuTru INTEGER,
    MaChuDuAn NVARCHAR2(4),
    CONSTRAINT FK_DuAn_ChuDuAn FOREIGN KEY (MaChuDuAn) REFERENCES ChuDuAn(MaChuDuAn)
);

CREATE TABLE ChiTietThiCong ( 
    MaChuThau NVARCHAR2(4), 
    MaDuAn NVARCHAR2(4), 
    NgayBatDau DATE,
    SoNgayThiCong INTEGER,
    NgayKetThuc DATE,
    TienThiCong INTEGER,
    CONSTRAINT PK_ChiTietThiCong PRIMARY KEY (MaChuThau, MaDuAn),
    CONSTRAINT FK_CTTC_ChuThau FOREIGN KEY (MaChuThau) REFERENCES ChuThau(MaChuThau),
    CONSTRAINT FK_CTTC_DuAn FOREIGN KEY (MaDuAn) REFERENCES DuAn(MaDuAn)
);

-- II.2b
ALTER SESSION SET NLS_DATE_FORMAT = 'DD/MM/YYYY';


--Bang ChuThau
INSERT INTO ChuThau VALUES (  'C001', 'Cong ty xay dung so 1','Nguyen Van Thai','120 Le Thi Minh Khai, CT',2000);
INSERT INTO ChuThau VALUES (  'C002', 'Cong ty TNHH Ngoc Hau','Tran Van Cong','21 Cao Ba Quat, CT',60000);
INSERT INTO ChuThau VALUES (  'C003', 'Cong ty Lien doanh Dong Xuyen','Nguyen Huu Chau','120 Le Loi,Dong Xuyen, LX, AG',40000);
INSERT INTO ChuThau VALUES (  'C004', 'Cong ty xay dung so 2','Bui Van Thanh','230 Dien Bien Phu, LX, AG',80000);

--Bang ChuDuAn
INSERT INTO ChuDuAn VALUES (  '0001', 'Cong ty thiet ke xay dung so 3','100 Hoa Binh, Can Tho');
INSERT INTO ChuDuAn VALUES (  '0002', 'Cong ty thiet ke xay dung Binh An','12 Tran Hung Dao, Long Xuyen, An Giang');
INSERT INTO ChuDuAn VALUES (  '0003', 'Le Tien Phat','141 Tran Binh Trong, Q5, TP.HCM');

--Bang DuAn
INSERT INTO DuAn VALUES (  'P001', 'Kho chua gao','Thoai Son, An Giang',300,'0001' );
INSERT INTO DuAn VALUES (  'P002', 'Khu dan cu My Xuyen','My Xuyen, Long Xuyen, An Giang',9000,'0003' );
INSERT INTO DuAn VALUES (  'P003', 'Trung tam thuong mai Plaza','Binh Thuy, Can Tho',5000,'0002' );
INSERT INTO DuAn VALUES (  'P004', 'Hoi truong H1','UBND tinh Can Tho',1000,'0003' );

--Bang ChiThietThiCong
INSERT INTO ChiTietThiCong VALUES ('C001','P001',to_date('14/7/2012','dd/mm/yyyy'), 60,'',100 );
INSERT INTO ChiTietThiCong VALUES ('C001','P002',to_date('12/6/2012','dd/mm/yyyy'), 180,'',3000 );
INSERT INTO ChiTietThiCong VALUES ('C001','P003',to_date('20/7/2012','dd/mm/yyyy'), 20,'',1000 );
INSERT INTO ChiTietThiCong VALUES ('C002','P001',to_date('25/5/2012','dd/mm/yyyy'), 100,'',100 );
INSERT INTO ChiTietThiCong VALUES ('C002','P002',to_date('10/6/2012','dd/mm/yyyy'), 150,'',5000 );
INSERT INTO ChiTietThiCong VALUES ('C002','P003',to_date('30/7/2012','dd/mm/yyyy'), 180,'',3000 );
INSERT INTO ChiTietThiCong VALUES ('C003','P001',to_date('20/6/2012','dd/mm/yyyy'), 10,'',100 );
INSERT INTO ChiTietThiCong VALUES ('C003','P002',to_date('16/5/2012','dd/mm/yyyy'), 60,'',1000 );
INSERT INTO ChiTietThiCong VALUES ('C003','P003',to_date('20/7/2012','dd/mm/yyyy'), 40,'',1000 );
INSERT INTO ChiTietThiCong VALUES ('C004','P001',to_date('23/6/2012','dd/mm/yyyy'), 90,'',50 );


select * from ChuThau;
select * from ChuDuAn;
select * from DuAn;
select * from ChiTietThiCong;


--II.3a
CREATE USER DTH225650BanGD IDENTIFIED BY DTH225650BanGD;
CREATE USER DTH225650ChuThau IDENTIFIED BY DTH225650ChuThau;
CREATE USER DTH225650KeToan IDENTIFIED BY DTH225650KeToan;
CREATE USER DTH225650QuanTri IDENTIFIED BY DTH225650QuanTri;

GRANT CREATE SESSION, CREATE TABLE TO DTH225650BanGD, DTH225650ChuThau, DTH225650KeToan, DTH225650QuanTri;

GRANT UPDATE ON ChuThau TO DTH225650ChuThau;

GRANT INSERT, UPDATE ON ChiTietThiCong TO DTH225650KeToan;

--II.3b
CREATE ROLE r_All;

GRANT SELECT, INSERT, UPDATE, DELETE ON ChuDuAn TO r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChuThau TO r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON DuAn TO r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChiTietThiCong TO r_All;

GRANT r_All TO DTH225650BanGD;
GRANT r_All TO DTH225650QuanTri;

GRANT CREATE SESSION TO DTH225650BanGD, DTH225650QuanTri;

SELECT * FROM DTH225650QLDuAn.DuAn;


--II.3c
GRANT CREATE SESSION TO DTH225650KeToan;

UPDATE DTH225650DuAn.ChiTietThiCong
SET NgayKetThuc = NgayBatDau + SoNgayThiCong;
COMMIT;

SELECT * FROM DTH225650QLDuAn.ChiTietThiCong


--II.4
grant create procedure to DTH225650QLDuAn;

--procedure Tinh tong so du an ma chu du an lam chu
create procedure project_total(vProjectOwnerID char)
is
begin
  for var in
    (select po.MACHUDUAN, po.TENCHUDUAN, COUNT(*) AS TotalProject
    from CHUDUAN po, DUAN p
    where po.MACHUDUAN = p.MACHUDUAN and po.MACHUDUAN = vProjectOwnerID
    group by po.MACHUDUAN, po.TENCHUDUAN)
  loop
    dbms_output.put_line(var.MACHUDUAN||' - '||var.TENCHUDUAN||' - '||var.TotalProject);
  end loop;
end;
-- Goi procedure
set serveroutput on;
execute project_total('0003');

			
--II.4 them 1
-- Tinh tong tien thi cong cua mot du an cu the
create or replace function total_price_implement_project(vProjectID char) return number
IS
  totalPrice number;
begin
  totalPrice := 0;
  for price in
    (select TIENTHICONG from ChiTietThiCong where MaDuAn=vProjectID)
  loop
    totalPrice:= totalPrice + price.TIENTHICONG;
  end loop;
  return totalPrice;
end total_price_implement_project;
--Goi Ham 
select distinct total_price_implement_project('P001') as TotalPriceProject from ChiTietThiCong;

--II.4 them 2
-- Dem so du an ma chu thau 
--Function
create or replace function count_provider(vProjectID char) return number
IS
  provider number;
begin
  provider := 0;
  for CountProvider in
    (select MaChuThau from ChiTietThiCong where MaDuAn=vProjectID)
  loop
    provider:= provider + 1;
  end loop;
  return provider;
end count_provider;
--Goi Ham 
select distinct count_provider('P001') as Provider from ChiTietThiCong;


--II.5
--d1
SET TRANSACTION ISOLATION LEVEL 
READ COMMITTED; 

--d2
UPDATE DTH225650QLDuAn.ChiTietThiCong  
SET TienThiCong = 2000 WHERE MaChuThau  =  'C001'  and  MaDuAn  = 'P002'; 

--d3

SET TRANSACTION ISOLATION LEVEL 
READ COMMITTED;

--d4
UPDATE DTH225650QLDuAn.ChiTietThiCong  
SET TienThiCong = 2500 WHERE MaChuThau  =  'C001'  and  MaDuAn  = 'P002'; 

--d5
commit;

--d6
UPDATE DTH225650QLDuAn.ChiTietThiCong  
SET TienThiCong = 2500 WHERE MaChuThau  =  'C001'  and  MaDuAn  = 'P002'; 

--d7
select * from DTH225650QLDuAn.ChiTietThiCong

--d8
rollback;

--d9
select * from DTH225650QLDuAn.ChiTietThiCong






