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