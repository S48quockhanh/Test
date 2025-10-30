---check chi tiết chung tu =-----
select * from qlvt.chitiet_ct where ctct_id = 2859227 and phanvung_id = 28;

--------------
select a.nguoidung_id, a.ma_nd, a.nhom_nd_id
from admin.v_nguoidung a, admin.ds_quyen_nhom_nd b
where a.phanvung_id= 28
and a.nhom_nd_id = b.nhom_nd_id
and b.quyen_id = 525193
union all
select a.nguoidung_id, a.ma_nd, a.nhom_nd_id
from admin.v_nguoidung a, admin.v_ds_quyen_nd b
where a.phanvung_id= 28
and b.phanvung_id = 28
and a.nguoidung_id = b.nguoidung_id
and b.quyen_id = 525193;


select * from admin.ds_quyen where lower(ten_quyen) like'%serial%';

*COde lấy user có quyền xác nhận hoặc tác động trên kho 46:
select nv.ma_nv, nv.ten_nv,dv.ten_dvql,dv.donvi_id, LISTAGG(k.kho_id, '; ')
         WITHIN GROUP (ORDER BY nv.ma_nv) "kho_id"
from qlvt.v_kho_nv@dataguard k, admin.v_nhanvien@dataguard nv, admin.v_donvi@dataguard dv where k.quyen_kn =1
and  nv.nhanvien_id = k.nhanvien_id and  nv.donvi_id = dv.donvi_id and 
k.kho_id in (5838,5839,59,5940,5920,5883,5695,5872,5882,5881,5918,60,5824,5874
,61,5907,62,5873,63,64,65,66,67,5979,5978,68,5700,69,5898,5953,5952
,5951,70,71,5959,72,73,5861,74,75,5866,76,77,5972,5973,
            5974,78,79,5878,81,5879,80,82,83,84,85,86)
            and dv.donvi_id not in (11487,10908,283456,10979,283446,10846,10845,283413,11027,10945)
group by nv.ma_nv, nv.ten_nv,dv.ten_dvql,dv.donvi_id
;


*Lấy địa chỉ ô địa bàn:
select DISTINCT kvpx.khuvuc_id,q.quan_id,q.ten_quan, kvpx.phuong_id , p.ten_phuong, dv.donvi_id
, dvcha.donvi_id ttvt , dvcha.ten_dv, dv.donvi_id doivt_id, dv.ten_dv doivt
from css.v_khuvuc_px kvpx
left join css.phuong p on  kvpx.phuong_id = p.phuong_id
left join css.quan q on  kvpx.quan_id = q.quan_id
left join css.v_khuvuc_dv kvdv on kvpx.khuvuc_id = kvdv.khuvuc_id
left join admin.v_donvi dv on kvdv.donvi_id = dv.donvi_id
left join admin.v_donvi dvcha on dv.donvi_cha_id = dvcha.donvi_id
where dvcha.donvi_id in (283468,283454,283451,283467,283469,283455,283453,283466,283452)
;
==================================================================================
*UPDATE LẠI DONVI_ID CHO TB:
update  css.v_hdtb_dv set donvi_id=892531 where hdtb_id =23620113 and loaidv_id =5;
commit;
====================================================================================
*TÌM DONVI_ID CHO TB:
select DISTINCT kvpx.khuvuc_id,q.quan_id,q.ten_quan, kvpx.phuong_id , p.ten_phuong, dv.donvi_id
, dvcha.donvi_id ttvt , dvcha.ten_dv, dv.donvi_id doivt_id, dv.ten_dv doivt
from css.v_khuvuc_px@dataguard kvpx
left join css.phuong@dataguard p on  kvpx.phuong_id = p.phuong_id
left join css.quan@dataguard q on  kvpx.quan_id = q.quan_id
left join css.v_khuvuc_dv@dataguard kvdv on kvpx.khuvuc_id = kvdv.khuvuc_id
left join admin.v_donvi@dataguard dv on kvdv.donvi_id = dv.donvi_id
left join admin.v_donvi@dataguard dvcha on dv.donvi_cha_id = dvcha.donvi_id
where dvcha.donvi_id in (283468,
283454,
283451,
283467,
283469,
283455,
283453,
283466,283452)
and dv.ten_dv like '%Nhà Bè%'
============================================================================================
*XEM QUYỀN NV:
select a.ten_nd, a.ma_nd, b.ten_quyen
from admin.v_nguoidung@dataguard a ,
		admin.ds_quyen@dataguard b,
		admin.v_ds_quyen_nd@dataguard c
where 1=1
and a.phanvung_id= 28
and c.phanvung_id = 28
and a.nguoidung_id = c.nguoidung_id
and b.quyen_id = c.quyen_id
and a.ma_nd = '15566'


================================================================================================
*Lay  thong tin nguoi tao cong trinh:
select ct.congtrinh_id , ct.ma_ct, ct.sohieu_ct,nv.ma_nv, nv.ten_nv nguoitao_ct,nv.nhanvien_id
    ,dv.ma_dv, dv.donvi_id , dv.ten_dv, dv.donvi_ql, dv.ten_dvql
from qlvt.congtrinh ct
 left join admin.nguoidung nd on ct.nhanvien_id = nd.nhanvien_id
 left join admin.nhanvien nv on nd.nhanvien_id = nv.nhanvien_id
 left join admin.donvi dv on nv.donvi_id = dv.donvi_id
where sohieu_ct = 'DBQLT23331044';

select * from  qlvt.congtrinh ct where phanvung_id = 28 and ten_ct like '%mới cầu Bà Hom%';
DBQLT18331044


*kiem tra user da gan donvi:
select nv.ma_nv, nv.ten_nv,dv.ma_dv, dv.donvi_id, dv.ten_dv
from admin.nhanvien_dv nvdv 
    left join admin.v_donvi dv on nvdv.donvi_id= dv.donvi_id 
    left join admin.v_nhanvien nv on nvdv.nhanvien_id = nv.nhanvien_id
where 1=1 and nv.ma_nv='HCM013668';
select nv.nhanvien_id, dv.donvi_id , dv.ten_dv from admin.nhanvien_dv nv, admin.v_donvi dv where nv.donvi_id= dv.donvi_id;

*Lay  goi cuoc mesh wifi:
select a.loaitb_id, decode (a.loaitb_id,210,'Wifi Mesh',274,'Wifi Mesh TM','') loaihinh_tb, b.* 
from css.v_goi_dadv_lhtb a, CSS.v_goi_dadv b
where a.phanvung_id=28 and b.phanvung_id=28 and a.goi_id=b.goi_id and a.loaitb_id in (210,274) and b.trangthai=1
order by b.ma_goi;

*kiem tra phieu duyet vt, qtoan vt tren app:
select distinct gp.*
from css.v_hd_thuebao hd , baohong.v_baohong bh, baohong.v_giaophieu gp
where hd.thuebao_id = bh.thuebao_id and bh.baohong_id =gp.baohong_id
and bh.ngay_bh >= to_date('01/09/2023','dd/mm/yyyy')  --
and hd.ma_tb='ngocbinheasy';---219749044;219749043

*Lay danh sach nhan vien ngoai nhom nd:
select nv.ma_nv, nv.ten_nv, nnd.ten_nhom
from admin.v_nguoidung nd
left join admin.v_nhanvien nv on nd.nhanvien_id = nv.nhanvien_id
left join admin.nhom_nd nnd on nd.nhom_nd_id = nnd.nhom_nd_id
left join admin.v_donvi dv on nv.donvi_id = dv.donvi_id
where lower(ten_dv) like'%đội viễn thông%'
and nd.nhom_nd_id <>900
;

*Kiem tra tuyen thu thue bao:
select * from css.v_hd_thanhtoan where phanvung_id = 28 and hdtt_id in 
(select hdtt_id from css.v_hd_thuebao where ma_tb in ('37195179')
 and phanvung_id = 28
);

*Lay loai hinh thue bao mesh:
select  * from css.loaihinh_tb where lower(loaihinh_tb) like '%mesh%' ;

*Lệnh check donvi_id trong hdtb_dv code tổng hợp: 
select hddv.hdtb_id , hddv.donvi_id, kh.ma_gd, tb.thuebao_id , tb.ma_tb from css.v_hd_khachhang kh 
left join css.v_hd_thuebao tb on kh.hdkh_id = tb.hdkh_id 
left join css.v_hdtb_dv hddv on tb.hdtb_id = hddv.hdtb_id  and hddv.loaidv_id =5
where 1=1
and kh.ma_gd='HCM-LD/01582537'
;

----Lay  thong tin nguoi tao cong trinh
select ct.congtrinh_id , ct.ma_ct, ct.sohieu_ct,nv.ma_nv, nv.ten_nv nguoitao_ct,nv.nhanvien_id
    ,dv.ma_dv, dv.donvi_id , dv.ten_dv, dv.donvi_ql, dv.ten_dvql
from qlvt.congtrinh ct
 left join admin.nguoidung nd on ct.nhanvien_id = nd.nhanvien_id
 left join admin.nhanvien nv on nd.nhanvien_id = nv.nhanvien_id
 left join admin.donvi dv on nv.donvi_id = dv.donvi_id
where sohieu_ct='DBQLÐ17331003';

select * from qlvt.congtrinh where phanvung_id = 28 and sohieu_ct like '%7331003%';

------kiem tra user da gan donvi
select nv.ma_nv, nv.ten_nv,dv.ma_dv, dv.donvi_id, dv.ten_dv
from admin.nhanvien_dv nvdv 
    left join admin.v_donvi dv on nvdv.donvi_id= dv.donvi_id 
    left join admin.v_nhanvien nv on nvdv.nhanvien_id = nv.nhanvien_id
where 1=1 and nv.ma_nv='HCM013668';
select nv.nhanvien_id, dv.donvi_id , dv.ten_dv from admin.nhanvien_dv nv, admin.v_donvi dv where nv.donvi_id= dv.donvi_id;

Lê Bảo Hoàng, [1/18/2024 1:46 PM]
-------Lay  goi cuoc mesh wifi
select a.loaitb_id, decode (a.loaitb_id,210,'Wifi Mesh',274,'Wifi Mesh TM','') loaihinh_tb, b.* 
from css.v_goi_dadv_lhtb a, CSS.v_goi_dadv b
where a.phanvung_id=28 and b.phanvung_id=28 and a.goi_id=b.goi_id and a.loaitb_id in (210,274) and b.trangthai=1
order by b.ma_goi;

------------kiem tra phieu duyet vt, qtoan vt tren app
select distinct gp.*
from css.v_hd_thuebao hd , baohong.v_baohong bh, baohong.v_giaophieu gp
where hd.thuebao_id = bh.thuebao_id and bh.baohong_id =gp.baohong_id
and bh.ngay_bh >= to_date('01/09/2023','dd/mm/yyyy')  --
and hd.ma_tb='ngocbinheasy';---219749044;219749043

-----Lay danh sach nhan vien ngoai nhom nd
select nv.ma_nv, nv.ten_nv, nnd.ten_nhom
from admin.v_nguoidung nd
left join admin.v_nhanvien nv on nd.nhanvien_id = nv.nhanvien_id
left join admin.nhom_nd nnd on nd.nhom_nd_id = nnd.nhom_nd_id
left join admin.v_donvi dv on nv.donvi_id = dv.donvi_id
where lower(ten_dv) like'%đội viễn thông%'
and nd.nhom_nd_id <>900
;


----- kiem tra tuyen thu thue bao
select * from css.v_hd_thanhtoan where phanvung_id = 28 and hdtt_id in 
(select hdtt_id from css.v_hd_thuebao where ma_tb in ('37195179')
 and phanvung_id = 28
);

lay loai hinh thue bao mesh 
select  * from css.loaihinh_tb where lower(loaihinh_tb) like '%mesh%' ;


*Laydulieumytvbox:
select hdtb.ma_tb, hdtb.thuebao_id , hdtb.diachi_ld, ttbi.trangbi_id,ttbi.tentrangbi,vt.ten_vt,vt.ma_vt,sdvt.serial ,sdvt.ngay_sd, gp.ttph_id, ttph.trangthai_ph
from css.v_hd_thuebao hdtb 
left join css.v_giaophieu gp on hdtb.hdtb_id =gp.hdtb_id and gp.huonggiao_id =207 and gp.donvi_nhan_id=283637
left join css.v_hdtb_adsl adsl on hdtb.hdtb_id = adsl.hdtb_id 
left join css.trangbi ttbi on adsl.trangbi_id =ttbi.trangbi_id and adsl.trangbi_id =4
left join css.trangthai_ph ttph on gp.ttph_id =ttph.ttph_id
left join  qlvt.v_sudung_vt sdvt on hdtb.thuebao_id = sdvt.thuebao_id 
left join  qlvt.v_thietbi  tbi on sdvt.thietbi_id =tbi.thietbi_id 
left join qlvt.v_vattu vt on tbi.vattu_id = vt.vattu_id
where 1=1 and hdtb.loaitb_id in(61,171)
and gp.ttph_id in(1,4)
--and hdtb.ma_tb= 'hcm_kimh_12'
and trunc(gp.ngaygiao) >=to_date('01/01/2023','dd/mm/yyyy') and trunc(gp.ngaygiao)<=to_date('03/11/2023','dd/mm/yyyy')
--and lower(vt.ten_vt) like '%box%'
;

===================================================
* Lệnh check donvi_id trong hdtb_dv code tổng hợp: 
select hddv.hdtb_id , hddv.donvi_id, kh.ma_gd, tb.thuebao_id , tb.ma_tb from css.v_hd_khachhang kh 
left join css.v_hd_thuebao tb on kh.hdkh_id = tb.hdkh_id 
left join css.v_hdtb_dv hddv on tb.hdtb_id = hddv.hdtb_id  and hddv.loaidv_id =5
where 1=1
and kh.ma_gd='HCM-LD/01582537'
;
===================================================
select * from css.v_hd_thuebao where ma_tb='38770671'; —-> sẽ lấy dc hdkh_id
select * from css.v_hd_khachhang where hdkh_id=21188456;
select * from css.v_hd_khachhang where ma_kh='HCM014810918';
========================================================
SELECT ma_tb, donvi_id FROM css.v_db_thuebao@dataguard WHERE ma_tb ='hcmtsl04941'
select donvi_id, ten_dv,ten_dvql from admin.v_donvi@dataguard WHERE donvi_id = '283452'
