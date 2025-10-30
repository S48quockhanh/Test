----Show all table ---------
select * from css.ton_thicong@dhsxkd;

SELECT * FROM all_tables@dhsxkd where OWNER = 'CSS';


SELECT * FROM all_tables@dhsxkd 
where OWNER = 'CSS' and TABLE_NAME LIKE '%MUC%'






-------Xem MUCUOCTB_ID , TOCDO_ID c?a thuê bao -> Tra c?u theo gói c??c ?ang s? d?ng ------------------
SELECT *
FROM css.v_muccuoc_tb@dhsxkd
WHERE muccuoc LIKE '%Mesh%'

-----------------Select chuquan_id HCM và tinh_id HCM---------
select *
from css.chuquan@dhsxkd 
where  ten_tat like '%TTKD-HCM%'




----------------------------------------------------------------
--- Ki?m tra xem donvi_id trong hdtb_dv ----

select hddv.hdtb_id , hddv.donvi_id, kh.ma_gd, tb.thuebao_id , tb.ma_tb from css.v_hd_khachhang@dhsxkd kh 
left join css.v_hd_thuebao@dhsxkd tb on kh.hdkh_id = tb.hdkh_id 
left join css.v_hdtb_dv@dhsxkd hddv on tb.hdtb_id = hddv.hdtb_id  and hddv.loaidv_id =5
where 1=1
and kh.ma_gd='HCM-LD/01681835'

------------------------------------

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



select * from admin.v_nguoidung@dhsxkd
where ma_nd = '21369'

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