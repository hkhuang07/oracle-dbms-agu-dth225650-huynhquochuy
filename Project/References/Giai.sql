CREATE USER Nhom02_N8 IDENTIFIED BY Nhom02_N8
DEFAULT TABLESPACE USERS QUOTA 5M ON USERS; 
GRANT CREATE SESSION, CREATE TABLE TO Nhom02_N8;

create table Khachhang
(
  MaKH nvarchar2(10) primary key,
  TenKH nvarchar2(40),
  DiaChiKH nvarchar2(30),
  DonViKH nvarchar2(30)
);
drop table Khachhang
drop table Kho
drop table HoaDon
create table Kho
(
  MaKho nvarchar2(5) primary key check(regexp_like(MaKho,'KH\d{3}')),
  TenKho nvarchar2(40),
  DiaChiKho nvarchar2(40)
);

create table HoaDon
(
  SoHD nvarchar2(5) primary key check(regexp_like(SoHD,'\d{3}')),
  NgayHD date,
  LoaiHD nvarchar2(10),
  MaKH nvarchar2(10) CONSTRAINT MaKH_FK REFERENCES Khachhang(MaKH),
  MaKho nvarchar2(5) CONSTRAINT MaKho_FK REFERENCES Kho(MaKho),
  TriGia Float check(TriGia>0),
  Thue Float,
  TriGiaTang Float,
  DienGiaiHD nvarchar2(50)
);
select * from Kho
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
select * from Khachhang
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

--user Ban GD
CREATE USER Nhom02_N8BanGD IDENTIFIED BY Nhom02_N8BanGD
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT CREATE SESSION TO Nhom02_N8BanGD;

--User Khachhang
CREATE USER Nhom02_N8Khachhang IDENTIFIED BY Nhom02_N8Khachhang
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT CREATE SESSION TO Nhom02_N8Khachhang;
GRANT SELECT ON Khachhang TO Nhom02_N8Khachhang;

select * from Nhom02_N8.Khachhang
--User KeToan
CREATE USER Nhom02_N8KeToan IDENTIFIED BY Nhom02_N8KeToan
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT CREATE SESSION TO Nhom02_N8KeToan;
GRANT SELECT,INSERT,UPDATE ON Khachhang TO Nhom02_N8KeToan;
GRANT SELECT,INSERT,UPDATE ON Kho TO Nhom02_N8KeToan;
GRANT SELECT,INSERT,UPDATE ON HoaDon TO Nhom02_N8KeToan;
--User Quan Tri
CREATE USER Nhom02_N8QuanTri IDENTIFIED BY Nhom02_N8QuanTri
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT CREATE SESSION TO Nhom02_N8QuanTri;

-- cau II.3.b
CREATE ROLE r_all;
GRANT r_all TO Nhom02_N8BanGD,Nhom02_N8QuanTri;
GRANT SELECT,INSERT,UPDATE, delete ON Khachhang TO r_all;
GRANT SELECT,INSERT,UPDATE, delete ON Kho TO r_all;
GRANT SELECT,INSERT,UPDATE, delete ON HoaDon TO r_all;

--tao role
CREATE ROLE r_all;
GRANT r_all TO UserBanGD, UserQuanTri;

GRANT SELECT,INSERT,UPDATE,DELETE ON Khachhang TO r_all;
GRANT SELECT,INSERT,UPDATE,DELETE ON Kho TO r_all;
GRANT SELECT,INSERT,UPDATE,DELETE ON HoaDon TO r_all;
-- Y 2
GRANT CREATE SESSION TO Nhom02_N8BanGD;


--Cau 3b
GRANT CREATE SESSION TO UserBanGD;
select * from QLKhoHang.KhachHang

--Cau 3c
update QLKhoHang.HoaDon hd set hd.TriGiaTang=hd.TriGia*0.1 where hd.MaKH like'CTA%';
commit;
select * from QLKhoHang.HoaDon;

--4
drop procedure chitiet_hoadon
grant create procedure to QLKhoHang;
create procedure chitiet_hoadon(Makho1 char)
is
begin
  for emp in
    (select ko.MaKho, ko.TenKho, Kh.TenKH, hd.TriGia 
    from KhachHang kh, Kho ko, HoaDon hd 
    where kh.MaKH=hd.MaKH and ko.MaKho=hd.MaKho and ko.MaKho=MaKho1)
  loop
    dbms_output.put_line(' Ma kho: '||emp.MaKho||' Ten Kho: '||emp.TenKho||' Ten Khach Hang: '||emp.TenKH||' Tri Gia: '||emp.TriGia);
  end loop;
end;

set serveroutput on;
execute chitiet_hoadon('KH004');

set transaction isolation level
read committed;
update QLKhoHang.HoaDon hd set hd.Thue=0.1 where hd.SoHD='001';

set transaction isolation level
read committed;
update QLKhoHang.HoaDon hd set hd.Thue=0.15 where hd.SoHD='001';
--

commit;
update QLKhoHang.HoaDon hd set hd.Thue=0.15 where hd.SoHD='001';
select * from QLKhoHang.HoaDon;
rollback;
select * from QLKhoHang.HoaDon

