-- Cap quyen he thong
grant create procedure to UserQLDuAn;
-- Tao ham (function)
create or replace function DemSoDuAn(VMaChuDuAn char) return number
IS
  SoDuAn number;
begin
  SoDuAn := 0;
  for CountSoDA in
    (select MaDuAn from DuAn where MaChuDuAn=VMaChuDuAn)
  loop
    SoDuAn:= SoDuAn + 1;
  end loop;
  return SoDuAn;
end DemSoDuAn;
--Goi Ham 
select distinct DemSoDuAn('0003') as SoDuAn from DuAn;

--Viet thu tuc
create or replace procedure inChuDuAn(VMaChuDuAn nvarchar2)  is
cursor contro is  select b.MaChuDuAn, TenChuDuAn, count(*) as TongSoDuAn
                    from DuAn a, ChuDuAn b
                    where a.MaChuDuAn = b.MaChuDuAn and b.MaChuDuAn=VMaChuDuAn
                    group by b.MaChuDuAn, TenChuDuAn;
tam contro%rowtype;
begin
    open contro;
    loop
        fetch contro into tam ;
        exit when contro%notfound;
        dbms_output.put_line (tam.MaChuDuAn||'-'||tam.TenChuDuAn||'-'||tam.TongSoDuAn);
     end loop;
    close contro;
end;   
-- Goi thu tuc
set serveroutput on;     
execute inChuDuAn('0003');





