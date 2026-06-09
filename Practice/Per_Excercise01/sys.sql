ALTER SESSION SET "_ORACLE_SCRIPT" = true;

#1. (0.5đ) Hãy tạo user MSSVQLDuAn (password: MSSVQLDuAn) với các quyền cần thiết để
đăng nhập CSDL và tạo bảng

CREATE USER DTH225650QLDA IDENTIFIED BY DTH225650QLDA
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;

GRANT CREATE SESSION, CREATE TABLE, CREATE ROLE TO DTH225650QLDA;

#2. (3.5đ) Đăng nhập bằng user MSSVQLDuAn làm các công việc sau:
#a. Theo cấu trúc các bảng được mô tả ở mục I.1 và mối quan hệ giữa các bảng ở mục I.2, hãy dùng lệnh create table để tạo cấu trúc và mối quan hệ (relationship) cho các bảng.
CREATE TABLE ChuDuAn(
    MaChuDuAn NVARCHAR2(4) PRIMARY KEY,
    TenChuDuAn  NVARCHAR2(50),
    DiaChi  NVARCHAR2(50),
    CONSTRAINT CHK_MaChuDuAn CHECK (REGEXP_LIKE(MaChuDuAn, '^[0-9]{4}$'))
);

CREATE TABLE ChuThau(
    MaChuThau       NVARCHAR2(4) PRIMARY KEY,
    TenChuThau      NVARCHAR2(50),
    NguoiDaiDien    NVARCHAR2(50),
    DiaChiChuThau   NVARCHAR2(50),
    VonDieuLe       INTEGER,
    CONSTRAINT CHK_MaChuThau CHECK (REGEXP_LIKE(MaChuThau, '^C[0-9]{3}$')),
    CONSTRAINT CK_VonDieuLe CHECK (VonDieuLe > 0)
);

CREATE TABLE DuAn(
    MaDuAn      NVARCHAR2(4) PRIMARY KEY,
    TenDuAn     NVARCHAR2(50),
    DiaChiDuAn  NVARCHAR2(50),
    KinhPhiDuAn Integer,
    MaChuDuAn   NVARCHAR2(4),
    CONSTRAINT FK_MaChuDuAn_DuAn FOREIGN KEY (MaChuDuAn) REFERENCES ChuDuAn(MaChuDuAn)
);

CREATE TABLE ChiTietThiCong(
    MaChuThau       NVARCHAR2(4) ,
    MaDuAn          NVARCHAR2(4) ,
    NgayBatDau      DATE,
    SoNgayThiCong   Integer,
    NgayKetThuc     DATE,
    TienThiCong     INTEGER,
    CONSTRAINT PK_ChiTietThiCong PRIMARY KEY (MaChuThau,MaDuAn),
    CONSTRAINT FK_MaChuThau_ChuThau FOREIGN KEY (MaChuThau) REFERENCES ChuThau(MaChuThau),
    CONSTRAINT FK_MaDuAn_DuAn FOREIGN KEY (MaDuAn) REFERENCES DuAn(MaDuAn)
);


#Chú ý:
-- Phải ràng buộc MaChuThau trong bảng ChuThau theo định dạng: 1 ký tự đầu là C và 3 kí tự sau là số.

-- Phải ràng buộc VonDieuLe trong bảng ChuThau theo định dạng: VonDieuLe>0 khi nhập liệu.
-- Phải ràng buộc MaChuDuAn trong bảng ChuDuAn theo định dạng: 4 kí tự đều là số.
ALTER SESSION SET NLS_DATE_FORMAT='DD/MM/YYYY';
#b. Theo dữ liệu cho trước ở mục I.3, hãy kết hợp lệnh insert và tập tin Z:\DuLieu.sql để hoàn chỉnh việc chèn dữ liệu cho tất cả các bảng tương ứng. Phải định dạng tất cả các trường kiểu date trong oracle theo kiểu ‘dd/mm/yyyy’.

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


#3. (3.5đ) Tạo vai trò (role), người dùng (user), cấp quyền hệ thống và quyền đối tượng:
#a. Hãy tạo các loại người dùng (user) cho hệ thống và phân quyền cụ thể việc sử dụng các bảng cho chúng như sau:
-- Ban Giám đốc:
-- + User name: MSSVBanGD; Password: MSSVBanGD.
CREATE USER DTH225650BanGD IDENTIFIED BY DTH225650BanGD
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
-- Chủ thầu:
-- + User name: MSSVChuThau; Password: MSSVChuThau.
-- + Có quyền update trên bảng ChuThau.
CREATE USER DTH225650ChuThau IDENTIFIED BY DTH225650ChuThau
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;

GRANT UPDATE ON ChuThau TO DTH225650ChuThau
-- Kế toán:
-- + User name: MSSVKeToan; Password: MSSVKeToan.
-- + Có quyền insert, update trên bảng ChiTietThiCong.
CREATE USER DTH225650KeToan IDENTIFIED BY DTH225650KeToan
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;
GRANT SELECT,INSERT,UPDATE ON ChiTietThiCong TO DTH225650KeToan

-- Quản trị:
-- + User name: MSSVQuanTri; Password: MSSVQuanTri.
CREATE USER DTH225650QuanTri IDENTIFIED BY DTH225650QuanTri
DEFAULT TABLESPACE USERS QUOTA 2M ON USERS;

GRANT CREATE SESSION TO DTH225650BanGD,DTH225650ChuThau,DTH225650KeToan,DTH225650QuanTri 

#b. Hãy tạo role (vai trò) có tên r_All, gắn quyền Select, Insert, Update, Delete trên tất cả các bảng cho role r_All và thêm hai user (Ban Giám Đốc, Quản trị) thuộc role r_All? 
CREATE ROLE r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChuDuAn TO r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON DuAn TO r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChuThau TO r_All;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChiTietThiCong TO r_All;

GRANT r_All TO DTH225650BanGD
GRANT r_All TO DTH225650QuanTri
#Hãy đăng nhập trên user Ban Giám Đốc (MSSVBanGD) để kiểm tra quyền Select trên một bảng bất kỳ?Trang 4/4
SELECT * FROM DTH225650QLDA.DuAn;

#c. Đăng nhập vào MSSVKeToan để thực hiện cập nhật trường NgayKetThuc = NgayBatDau + SoNgayThiCong trong bảng ChiTietThiCong.
UPDATE DTH225650QLDA.ChiTietThiCong 
SET NgayKetThuc = NgayBatDau + SoNgayThiCong;
COMMIT;

#4. (1.0đ) Function, procedure và trigger:
#Dựa vào cấu trúc chương trình, kiểu dữ liệu và cấu trúc điều khiển trong PL/SQL, hãy xây dựng một thủ tục thỏa mãn các yêu cầu:
GRANT CREATE PROCEDURE TO DTH225650QLDA;


#Viết một thủ tục in ra màn hình số dự án mà một chủ dự án nào đó làm chủ.
#Ví dụ: Chủ dự án ‘0003’ làm chủ 2 dự án (P002 và P004). Thông tin hiễn thị Mã chủ dự án, Tên chủ dự án, Số dự án thi công theo mẫu sau:
CREATE PROCEDURE total_projects_owner(vProjectOwnerId nvarchar2)
IS
BEGIN
FOR var IN
    (   
    SELECT po.MACHUDUAN, po.TENCHUDUAN, COUNT(*) AS TotalProjects
    FROM CHUDUAN po, DUAN p
    WHERE po.MACHUDUAN = p.MACHUDUAN AND po.MACHUDUAN = vProjectOwnerId
    GROUP BY po.MACHUDUAN, po.TENCHUDUAN
    )
LOOP
    dbms_output.put_line(var.MACHUDUAN||'-'||var.TENCHUDUAN||'-'var.TotalProjects);
END LOOP;
END;

SET severoutput on;
execute project_total('0003');


#5. (2.5đ) Giao dịch (transaction):
#Mở hai phiên làm việc song song (đăng nhập bằng 2 người dùng MSSVBanGD và MSSVKeToan) và thực hiện tuần tự các lệnh theo thứ tự từ trên xuống đã được mô tả như bảng dưới: