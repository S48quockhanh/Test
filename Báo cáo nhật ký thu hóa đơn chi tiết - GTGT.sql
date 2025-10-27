PROCEDURE  BSS_96755 --report.PKG_HCM_HOTRO.BSS_96755(28, '01/05/2023', '30/05/2023', 0,0,0,0, 1648,:xdo_cursor);
(
 p_phanvung_id in number,
 p_tungay IN VARCHAR2,
 p_denngay IN VARCHAR2,
 p_pbh IN NUMBER,        --PBHKV
 p_donvitt_id IN NUMBER, --ToSBH và các T? thu?c PBHKV
 p_httt IN NUMBER,
 p_da_ttoan IN NUMBER,
 p_nguoidung IN VARCHAR2,
 vreturn OUT sys_refcursor
)
is
 -- c INT;
  v_sql VARCHAR2(32000);
  v_tenbc VARCHAR2(200);
  v_donvi VARCHAR2(1000);

BEGIN
  v_tenbc:='Bao cao nhat ky thu hoa don chi tiet-GTGT(them ky_batdau, ky_ketthuc)';
--Tao bang tam trung gian baocao_pttb.nktgtgt_temp de cai thien toc do query dl
  v_sql:='with 
  
  phihd as
(
select mtb.phanvung_id, mtb.hdtb_id, lp.loaiphi_id,lp.ten_loaiphi, sum(mtb.tien*soluong) tien, sum(mtb.vat*soluong) vat
from css.CT_Mua_tbi partition for ('||p_phanvung_id||') mtb, css.loai_tbi ltb, css.loai_phi lp
    where mtb.loaitbi_id=ltb.loaitbi_id and ltb.phanvung_id ='||p_phanvung_id||'
    and ltb.loaiphi_id = lp.loaiphi_id
    and exists 
        (select 1 from 
            (
            select hdtb_id from css.phieutt_hd      partition for ('||p_phanvung_id||') a, css.hd_thuebao partition for ('||p_phanvung_id||') b
            where a.hdkh_id =b.hdkh_id 
            and a.ngay_tt>= TO_DATE('''||p_tungay||''',''DD/MM/YYYY'')
            and a.ngay_tt <=TO_DATE('''||p_denngay||''',''DD/MM/YYYY'') + 0.999988425925926
            ) ds1 
        where mtb.hdtb_id =ds1.hdtb_id
        )
group by mtb.phanvung_id, mtb.hdtb_id, lp.loaiphi_id, lp.ten_loaiphi
),  
  
  
ds as
(
SELECT A2.TRANGTHAI, B2.HT_TRA_ID, dvi.donvi_id, dvi.ten_dv ten_don_vi,dvc.donvi_id pbh_id, dvc.ten_dv phong_bh,b2.nguoi_cn nguoi_tt,b2.ten_kh,b2.diachi_kh,b2.mst,b2.ngay_tt,b2.seri
                ,lpad(b2.soseri,7,''0'') hoadon,b2.ngay_hd
                ,b2.sophieu
                ,b2.so_ct 
                ,b2.ma_gd
                ,(SELECT ten_dvvt FROM css.dichvu_vt WHERE dichvuvt_id=a2.dichvuvt_id)dichvu
                ,(SELECT lh.loaihinh_tb FROM css.loaihinh_tb lh WHERE lh.loaitb_id = a2.loaitb_id) loai_hinh_tb
                ,CASE b2.ht_tra_id
                       WHEN 1 THEN ''TM''
                       WHEN 2 THEN ''CK''
                       WHEN 3 THEN ''TM''
                       WHEN 4 THEN ''UNC''
                       WHEN 5 THEN ''UNC''
                       WHEN 6 THEN ''TT''
                       WHEN 7 THEN ''PAY''
                       WHEN 8 THEN ''TGDD''
                       WHEN 9 THEN ''SHOP''
                       ELSE ''''
                 END AS httt, kmtt.ma_kmtt, 
                
                 
                 case when kmtt.ma_kmtt in (''ThemThietBi'', ''ThietBi'') then phd.loaiphi_id else null end loaiphi_id,
                case when kmtt.ma_kmtt in (''ThemThietBi'', ''ThietBi'') then phd.ten_loaiphi else null end ten_loaiphi,
                 
                 
                 a2.loaihd_id,a2.hdtb_id,a2.thuebao_id,a2.ma_tb,
                 
                 case when kmtt.ma_kmtt in (''ThemThietBi'', ''ThietBi'') then phd.tien+phd.vat else a2.tienthu end tienthu,
                 case when kmtt.ma_kmtt in (''ThemThietBi'', ''ThietBi'') then phd.tien else a2.tien end tien,
                 case when kmtt.ma_kmtt in (''ThemThietBi'', ''ThietBi'') then phd.vat else a2.vat end vat,
                 
                 
                 
                 
                 ht.kenhthu,ma_tt,ma_nvtc,ten_nvtc,
                ( SELECT dm.ten_km
                   FROM css.khuyenmai_hdtb partition for ('||p_phanvung_id||') km, css.khuyenmai dm
                   WHERE dm.phanvung_id ='||p_phanvung_id||' and km.hdtb_id = a2.hdtb_id AND dm.khuyenmai_id = km.khuyenmai_id AND ROWNUM = 1) ghichu, b2.ghichu ghichu_tt
                   ,DONVI_LHD
          FROM (
                SELECT donvi_hd_id donvi_lhd, TRANGTHAI, hdkh_id,loaihd_id,hdtb_id,dichvuvt_id,loaitb_id,thuebao_id,ma_tb,khoanmuctt_id,ma_tt,ma_nvtc,ten_nvtc
                      ,SUM(tien) tien,SUM(vat) vat,SUM(tienthu) tienthu
                FROM (
                      SELECT A3.TRANGTHAI, a3.phieutt_id,a3.hdkh_id,k3.loaihd_id,b3.hdtb_id,d3.dichvuvt_id,d3.loaitb_id,d3.thuebao_id,d3.ma_tb,b3.khoanmuctt_id
                            ,DECODE(d3.loaitb_id,80,NVL(b3.tien,0)+NVL(b3.vat,0),140,NVL(b3.tien,0)+NVL(b3.vat,0),NVL(b3.tien,0)) tien
                            ,DECODE(d3.loaitb_id,80,0,140,0,NVL(b3.vat,0)) vat
                            ,NVL(b3.tien,0)+NVL(b3.vat,0) tienthu
                            ,p3.ma_tt,r3.ma_nv ma_nvtc,r3.ten_nv ten_nvtc
                            ,a3.donvi_hd_id
                      FROM css.phieutt_hd      partition for ('||p_phanvung_id||') a3
                          ,css.ct_phieutt      partition for ('||p_phanvung_id||') b3
                          ,css.hd_thuebao      partition for ('||p_phanvung_id||') d3
                          ,css.db_thuebao      partition for ('||p_phanvung_id||') e3
                          ,css.db_thanhtoan    partition for ('||p_phanvung_id||') p3
                          ,css.tuyenthu        partition for ('||p_phanvung_id||') q3
                          , (select * from admin.nhanvien where phanvung_id ='||p_phanvung_id||') r3
                          ,css.hd_khachhang    partition for ('||p_phanvung_id||') k3
                      WHERE d3.dichvuvt_id IN(14,15,16,13)
                        AND d3.kieuld_id<>553
                        AND a3.phieutt_id=b3.phieutt_id
                        AND a3.hdkh_id=d3.hdkh_id
                        AND b3.hdtb_id=d3.hdtb_id
                        AND d3.hdkh_id=k3.hdkh_id ';
--https://cntt.vnpt.vn/browse/BSS-116228
if ( p_phanvung_id <>28) then
   v_sql:=v_sql||'         AND k3.loaihd_id <> 17 ';
end if;


v_sql:=v_sql||'         AND d3.thuebao_id=e3.thuebao_id(+)
                        AND e3.thanhtoan_id=p3.thanhtoan_id(+)
                        AND p3.tuyenthu_id=q3.tuyenthu_id(+)
                        AND q3.nhanvien_id=r3.nhanvien_id(+)';

        if (p_nguoidung <>'') then
        v_sql:=v_sql||' And exists (select 1 from admin.nguoidung nd where nd.phanvung_id ='||p_phanvung_id||' and nd.nhanvien_id = k3.nhanvien_id and nd.ma_nd = '||p_nguoidung||') ';
        end if;

        v_sql:=v_sql||' AND DECODE('||p_httt||',0,0, a3.ht_tra_id ) = '||p_httt||'
                        AND (a3.ngay_tt) >= TO_DATE('''||p_tungay||''',''DD/MM/YYYY'')
                        AND (a3.ngay_tt) <= TO_DATE('''||p_denngay||''',''DD/MM/YYYY'') + 0.999988425925926
                       
                       
             UNION ALL
                       SELECT A4.TRANGTHAI,  a4.phieutt_id,a4.hdkh_id,k4.loaihd_id,b4.hdtb_id,c4.dichvuvt_id,c4.loaitb_id,c4.thuebao_id,c4.ma_tb,b4.khoanmuctt_id
                            ,NVL(b4.tien,0) tien
                            ,DECODE(c4.loaitb_id,80,0,140,0,NVL(b4.vat,0)) vat
                            ,DECODE(c4.loaitb_id,40,NVL(b4.tien,0),152,NVL(b4.tien,0),153,NVL(b4.tien,0),NVL(b4.tien,0)+NVL(b4.vat,0)) tienthu
                            ,p4.ma_tt,r4.ma_nv ma_nvtc,r4.ten_nv ten_nvtc
                            ,a4.donvi_hd_id
                                  from
                                  css.phieutt_hd      partition for ('||p_phanvung_id||') a4,
                                  css.ct_phieutt      partition for ('||p_phanvung_id||') b4,
                                  css.hd_khachhang    partition for ('||p_phanvung_id||') k4,
                                  css.hd_thuebao      partition for ('||p_phanvung_id||') c4,
                                  css.hd_thanhtoan    partition for ('||p_phanvung_id||') p4,
                                  css.tuyenthu        partition for ('||p_phanvung_id||') q4,
                                   (select * from admin.nhanvien where phanvung_id ='||p_phanvung_id||') r4

                                  where a4.hdkh_id =k4.hdkh_id
                                  and k4.hdkh_id = c4.hdkh_id(+)
                                  and a4.phieutt_id =b4.phieutt_id
                                  and c4.hdtt_id = p4.hdtt_id(+)
                                  and p4.tuyenthu_id = q4.tuyenthu_id(+)
                                  and q4.nhanvien_id = r4.nhanvien_id(+)

                                  and c4.dichvuvt_id IN(14,15,16,13)
                                  AND c4.kieuld_id <> 553
                                  and a4.ht_tra_id=6 ';
--https://cntt.vnpt.vn/browse/BSS-116228
if ( p_phanvung_id <>28) then
   v_sql:=v_sql||'                AND k4.loaihd_id <> 17 ';
end if;

v_sql:=v_sql||'                   AND c4.tthd_id=7
                                  AND ht_tra_id=6
                                  AND EXISTS (SELECT 1
                                              FROM css.phieutt_hd partition for ('||p_phanvung_id||') b5
                                              WHERE b5.hdkh_id=a4.hdkh_id
                                                AND b5.ht_tra_id <> 6
                                                AND b5.trangthai=1
                                                AND DECODE('||p_httt||',0,0,b5.ht_tra_id) = '||p_httt||'
                                                AND (b5.ngay_tt) >= TO_DATE('''||p_tungay||''',''DD/MM/YYYY'')
                                                AND (b5.ngay_tt) <= TO_DATE('''||p_denngay||''',''DD/MM/YYYY'') + 0.999988425925926
                                                AND b5.ngay_tt > a4.ngay_tt
                                             ) ';

        if (p_nguoidung <>'' ) then
        v_sql:=v_sql||'           And exists (select 1 from admin.nguoidung nd where nd.phanvung_id ='||p_phanvung_id||' and nd.nhanvien_id = k4.nhanvien_id and nd.ma_nd = '||p_nguoidung||') ';
        end if;

        v_sql:=v_sql||'
                        
                     )
                GROUP BY donvi_hd_id, TRANGTHAI, hdkh_id,loaihd_id,hdtb_id,dichvuvt_id,loaitb_id,thuebao_id,ma_tb,khoanmuctt_id,ma_tt,ma_nvtc,ten_nvtc
               )a2
               ,css.phieutt_hd partition for ('||p_phanvung_id||') b2
               ,css.khoanmuc_tt kmtt

               ,phihd phd
               ,admin.donvi dvi
               ,admin.donvi dvc
               ,css.kenhthu ht
          WHERE kmtt.phanvung_id ='||p_phanvung_id||'
            and dvi.phanvung_id ='||p_phanvung_id||' and dvc.phanvung_id = '||p_phanvung_id||'
            and a2.hdkh_id=b2.hdkh_id
            AND a2.khoanmuctt_id=kmtt.khoanmuctt_id
             and a2.hdtb_id = phd.hdtb_id(+)
           
            AND b2.donvi_tt_id=dvi.donvi_id
            AND dvi.donvi_cha_id=dvc.donvi_id
            AND b2.kenhthu_id=ht.kenhthu_id(+)
            AND (b2.ngay_tt) >= TO_DATE('''||p_tungay||''',''DD/MM/YYYY'')
            AND (b2.ngay_tt) <= TO_DATE('''||p_denngay||''',''DD/MM/YYYY'') + 0.999988425925926
            AND DECODE('||p_httt||',0,0, b2.ht_tra_id) = '||p_httt||'
            AND a2.tienthu <> 0
            AND b2.ht_tra_id <> 6
            AND a2.khoanmuctt_id <> 27
            AND a2.khoanmuctt_id<>36
),
ds2 as
(
SELECT t_2.*
          ,CASE when hdtbdc.rkm_id is null then
           (SELECT rkm_id FROM css.khuyenmai_dbtb partition for ('||p_phanvung_id||') where thuebao_id=kmdbtb.thuebao_id AND rownum=1)
          WHEN t_2.loaihd_id IN (1,3,6,8,17) THEN kmdbtb.rkm_id
           ELSE hdtbdc.rkm_id END AS rkm_id
          ,CASE when hdtbdc.rkm_id is null then
            (SELECT thang_bd FROM css.khuyenmai_dbtb partition for ('||p_phanvung_id||') where thuebao_id=kmdbtb.thuebao_id AND rownum=1)
          WHEN t_2.loaihd_id IN(1,3,6,8,17) THEN
                DECODE(kmdbtb.thang_bddc,NULL,kmdbtb.thang_bd,0,kmdbtb.thang_bd,kmdbtb.thang_bddc)
           ELSE hdtbdc.thang_bd END AS ky_batdau
          ,CASE when hdtbdc.rkm_id is null then
            (SELECT thang_kt FROM css.khuyenmai_dbtb partition for ('||p_phanvung_id||') where thuebao_id=kmdbtb.thuebao_id AND rownum=1)
          WHEN t_2.loaihd_id IN(1,3,6,8,17) THEN
                DECODE(kmdbtb.thang_ktdc,NULL,kmdbtb.thang_kt,0,kmdbtb.thang_kt,kmdbtb.thang_ktdc)
           ELSE hdtbdc.thang_kt END AS ky_ketthuc
    FROM ds t_2
    LEFT JOIN (SELECT a.*
               FROM css.hdtb_datcoc partition for ('||p_phanvung_id||') a
               WHERE a.rkm_id IN(SELECT MAX(rkm_id) FROM css.hdtb_datcoc partition for ('||p_phanvung_id||') WHERE hdtb_id=a.hdtb_id)
         )hdtbdc ON hdtbdc.hdtb_id=t_2.hdtb_id
    LEFT JOIN (SELECT a.thuebao_id,a.hdtb_id,rkm_id,a.thang_bd,a.thang_kt,a.thang_bddc,a.thang_ktdc
              FROM css.khuyenmai_dbtb partition for ('||p_phanvung_id||') a
              WHERE a.datcoc_csd>0 AND a.hieuluc=1
                AND a.rkm_id IN(SELECT MAX(rkm_id) FROM css.khuyenmai_dbtb partition for('||p_phanvung_id||') WHERE hdtb_id=a.hdtb_id)
             )kmdbtb ON kmdbtb.hdtb_id=t_2.hdtb_id AND kmdbtb.thuebao_id=t_2.thuebao_id
),

DVI AS
(SELECT DONVI_ID, TEN_DV, DONVI_CHA_ID FROM  ADMIN.DONVI WHERE PHANVUNG_ID ='||p_phanvung_id||'),

DVI_MAP AS
(SELECT DISTINCT  A.DONVI_ID, A.TEN_DV TEN_TO, A.DONVI_CHA_ID, B.TEN_DV FROM DVI A, DVI B
WHERE A.DONVI_CHA_ID = B.DONVI_ID)
----------------------

SELECT DISTINCT 
T.DONVI_ID, T.PBH_ID, T.HT_TRA_ID, T.TRANGTHAI, t.ten_don_vi, t.phong_bh,  
 DVI_MAP.TEN_TO TEN_DONVI_HD, DVI_MAP.TEN_DV PHONG_BH_HD, 
 t.nguoi_tt
,nv.ma_nv MANV_NGUOI_TT
,nv.ten_nv TEN_NGUOI_TT
,t.ten_kh,t.diachi_kh,t.mst,

to_char(t.ngay_tt,''dd/mm/yyyy hh24:mi:ss'') ngay_tt,t.seri,t.hoadon,
to_char(t.ngay_hd,''dd/mm/yyyy hh24:mi:ss'') ngay_hd,t.sophieu
,t.so_ct   -- theo yc task https://cntt.vnpt.vn/browse/BSS-99113?filter=-1
,t.ma_gd,t.dichvu,t.loai_hinh_tb,t.httt,t.ma_kmtt, t.loaiphi_id, t.ten_loaiphi, t.loaihd_id,t.hdtb_id,t.thuebao_id,t.ma_tb
                ,ROUND(t.tienthu,0) tienthu,ROUND(t.tien,0) tien,ROUND(t.vat,0) vat
                ,t.kenhthu,t.ma_tt,t.ma_nvtc,t.ten_nvtc,t.ghichu,t.ghichu_tt,t.rkm_id,TO_CHAR(t.ky_batdau) ky_batdau,TO_CHAR(t.ky_ketthuc) ky_ketthuc
                ,hdtbcntt.domain ten_mien ,t.ghichu as ten_ctkm, gddv.ten_goi, hdg.nhomtb_id
          FROM ds2 t
           LEFT JOIN css.hdtb_cntt partition for ('||p_phanvung_id||') hdtbcntt ON hdtbcntt.hdtb_id=t.hdtb_id
           left join css.hdtb_goi_dadv partition for ('||p_phanvung_id||') hdg on hdg.hdtb_id=t.hdtb_id
           left join (select goi_id, ten_goi from css.goi_dadv where  phanvung_id = '||p_phanvung_id||') gddv on hdg.goi_id = gddv.goi_id
           LEFT JOIN DVI_MAP ON T.DONVI_LHD = DVI_MAP.DONVI_ID
            left join admin.nguoidung nd on t.NGUOI_TT=nd.ma_nd and nd.phanvung_id='||p_phanvung_id||'
            left join admin.nhanvien nv on nd.nhanvien_id=nv.nhanvien_id and nd.phanvung_id='||p_phanvung_id||' and nv.phanvung_id='||p_phanvung_id||'
           where decode('||p_pbh||', 0,0, pbh_id) = '||p_pbh||'
           and decode('||p_donvitt_id||',0,0, t.donvi_id) = '||p_donvitt_id||'
           and t.trangthai ='||p_da_ttoan||'
';
  DBMS_OUTPUT.PUT_LINE(v_sql);
  OPEN vreturn FOR v_sql  ;
END;