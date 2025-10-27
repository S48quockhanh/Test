PROCEDURE SP_BC_TINH_BSS_28200 (
        P_PHANVUNG_ID   number,
        P_TUNGAY        varchar2, --dd/mm/yyyy
        P_DENNGAY       varchar2, --dd/mm/yyyy
        --P_DONVI_TT_ID   number,
        P_DONVI         number,   --pbh
        P_HTTT          number,
        P_LOAIVI        number,   --1:vi ca nhan; 2:vi nghiep vu
        P_DA_TTOAN      number,   --1:Da thu tien; 0: Chua thu tien
        cur_return      out refCursor
      )
      is
        str clob;

        --v_tungay date:= to_date(P_TUNGAY, 'dd/MM/yyyy');
        --v_denngay date:= to_date(P_DENNGAY, 'dd/MM/yyyy');
      begin


        str :='with m_view as (
                select
                  t.tinh,t.donvi_tt_id,t.ten_dv,t.phong,t.nguoi_tt,t.ten_kh,t.diachi_kh,t.mst,
                  to_char(t.ngay_tt,''dd/mm/yyyy'') ngay_tt,
                  t.seri,t.hoadon,to_char(t.ngay_hd,''dd/mm/yyyy'') ngay_hd,t.sophieu,
                  t.ma_gd,t.magd_vnpt_pay,t.httt,t.diemcham_tt,t.ma_kmtt,t.loaihd_id,t.hdtb_id,t.thuebao_id,t.ma_tb,t.tienthu,t.tien,t.vat,
                  t.kenhthu,t.ma_tt,t.ma_nvtc,t.ten_nvtc,t.ghichu,t.ghichu_tt,t.loaihinh_tb,t.rkm_id,
                  to_char(t.ngay_bddc,''dd/mm/yyyy'') ngay_bddc,
                  to_char(t.ngay_ktdc,''dd/mm/yyyy'') ngay_ktdc,
                  t.ky_batdau,t.ky_ketthuc, t.ten_ctkm,
                  LISTAGG(t.ten_goi,'' ; '') WITHIN GROUP(ORDER BY t.ma_gd,t.hdtb_id,t.thuebao_id,t.ma_tb,t.loaihinh_tb,t.ten_ctkm) AS ten_goi,
                  LISTAGG(t.nhomtb_id,'' ; '') WITHIN GROUP(ORDER BY t.ma_gd,t.hdtb_id,t.thuebao_id,t.ma_tb,t.loaihinh_tb,t.ten_ctkm) AS nhom
                from (
                  SELECT
                    t.tinh,t.donvi_tt_id,t.ten_dv,t.phong,t.nguoi_tt,t.ten_kh,t.diachi_kh,t.mst,t.ngay_tt,t.seri,t.hoadon,t.ngay_hd,t.sophieu,
                    t.ma_gd,t.magd_vnpt_pay,t.httt,t.diemcham_tt,t.ma_kmtt,t.loaihd_id,t.hdtb_id,t.thuebao_id,t.ma_tb,t.tienthu,t.tien,t.vat,
                    t.kenhthu,t.ma_tt,t.ma_nvtc,t.ten_nvtc,t.ghichu,t.ghichu_tt,t.loaihinh_tb, gddv.ten_ctkm, gddv.ten_goi, gddv.nhomtb_id,
                    case when t.rkm_id is null then (
                        SELECT MAX(rkm_id)
                        FROM CSS.khuyenmai_dbtb partition for ('||P_PHANVUNG_ID||')
                        WHERE thuebao_id=t.thuebao_id AND hdtb_id=t.hdtb_id
                      )
                      else t.rkm_id end rkm_id,
                    case when t.rkm_id is null then (
                        SELECT DECODE(thang_bddc,NULL,thang_bd,0,thang_bd,thang_bddc)
                        FROM CSS.khuyenmai_dbtb partition for ('||P_PHANVUNG_ID||')
                        WHERE thuebao_id = t.thuebao_id AND hdtb_id = t.hdtb_id AND rownum=1
                      )
                      else t.ky_batdau end ky_batdau,
                    case when t.rkm_id is null then (
                        SELECT DECODE(thang_ktdc,NULL,thang_kt,0,thang_kt,thang_ktdc)
                        FROM CSS.khuyenmai_dbtb partition for ('||P_PHANVUNG_ID||')
                        WHERE thuebao_id = t.thuebao_id AND hdtb_id = t.hdtb_id AND rownum=1
                      )
                      else t.ky_ketthuc end ky_ketthuc,
                      ngay_bddc,
                      ngay_ktdc
                  FROM
                    (
                      SELECT t_2.*
                        ,(select tentinh from CSS.tinh where tinh_id = t_2.phanvung_id) tinh
                        ,u.ten_ungdung diemcham_tt
                        ,CASE WHEN t_2.loaihd_id IN (1,3,6,8,17) THEN kmdbtb.rkm_id
                         ELSE hdtbdc.rkm_id END AS rkm_id
                        ,CASE WHEN t_2.loaihd_id IN (1,3,6,8,17) THEN DECODE(kmdbtb.thang_bddc,NULL,kmdbtb.thang_bd,0,kmdbtb.thang_bd,kmdbtb.thang_bddc)
                         ELSE hdtbdc.thang_bd END AS ky_batdau
                        ,CASE WHEN t_2.loaihd_id IN (1,3,6,8,17) THEN DECODE(kmdbtb.thang_ktdc,NULL,kmdbtb.thang_kt,0,kmdbtb.thang_kt,kmdbtb.thang_ktdc)
                         ELSE hdtbdc.thang_kt END AS ky_ketthuc
                        ,CASE WHEN t_2.loaihd_id IN (1,3,6,8,17) THEN kmdbtb.ngay_bddc
                         ELSE hdtbdc.ngay_bddc END AS ngay_bddc
                        ,CASE WHEN t_2.loaihd_id IN (1,3,6,8,17) THEN kmdbtb.ngay_ktdc
                         ELSE hdtbdc.ngay_ktdc END AS ngay_ktdc
                      FROM
                        (--t_2
                          SELECT
                            b2.phanvung_id,
                            b2.donvi_tt_id,dvi.ten_dv,dvc.ten_dv phong,b2.nguoi_cn nguoi_tt,b2.ten_kh,
                            b2.diachi_kh,b2.mst,b2.ngay_tt,b2.seri,LPAD(b2.soseri,7,''0'') hoadon,b2.ngay_hd,b2.sophieu,b2.ma_gd,
                            htt.ht_tra httt,
                            kmtt.ma_kmtt,a2.loaihd_id,a2.hdtb_id,a2.thuebao_id,a2.ma_tb,a2.tienthu,a2.tien,a2.vat,ht.kenhthu,ma_tt,ma_nvtc,ten_nvtc,
                            ( SELECT dm.ten_km
                              FROM CSS.khuyenmai_hdtb partition for ('||P_PHANVUNG_ID||')  km,CSS.khuyenmai dm
                              WHERE
                                km.hdtb_id = a2.hdtb_id
                                and dm.khuyenmai_id = km.khuyenmai_id
                                and dm.phanvung_id='||P_PHANVUNG_ID||'
                                and ROWNUM = 1
                            ) ghichu,
                            b2.ghichu ghichu_tt,lh.loaihinh_tb,b2.ma_gd magd_vnpt_pay,b2.phieutt_id,b2.ungdung_id
                          FROM
                            (--a2
                              SELECT
                                phanvung_id,hdkh_id,loaihd_id,hdtb_id,thuebao_id,ma_tb,khoanmuctt_id,
                                SUM(tienthu) tienthu,
                                SUM(tien) tien,
                                SUM(vat) vat,
                                ma_tt,ma_nvtc,
                                ten_nvtc,
                                loaitb_id
                              FROM
                                (
                                  SELECT
                                    a3.phanvung_id,a3.phieutt_id,a3.hdkh_id,k3.loaihd_id,b3.hdtb_id,d3.thuebao_id,d3.ma_tb,b3.khoanmuctt_id,
                                    b3.tien + b3.vat tienthu,b3.tien,b3.vat,p3.ma_tt,r3.ma_nv ma_nvtc,r3.ten_nv ten_nvtc,d3.loaitb_id
                                  FROM CSS.phieutt_hd partition for ('||P_PHANVUNG_ID||') a3
                                      ,CSS.ct_phieutt partition for ('||P_PHANVUNG_ID||') b3
                                      ,CSS.hd_thuebao partition for ('||P_PHANVUNG_ID||') d3
                                      ,CSS.db_thuebao partition for ('||P_PHANVUNG_ID||') e3
                                      ,CSS.db_thanhtoan partition for ('||P_PHANVUNG_ID||') p3
                                      ,(select phanvung_id, nhanvien_id, tuyenthu_id from CSS.tuyenthu where phanvung_id = '||P_PHANVUNG_ID||') q3
                                      ,(select phanvung_id, nhanvien_id, ma_nv, ten_nv from ADMIN.nhanvien where phanvung_id = '||P_PHANVUNG_ID||') r3
                                      ,CSS.hd_khachhang partition for ('||P_PHANVUNG_ID||') k3
                                      ,admin.donvi dv
                                  WHERE
                                    /*exists (
                                      SELECT  + nl_sj
                                        1
                                      FROM CSS.loaihinh_tb lhtb
                                      WHERE
                                        d3.dichvuvt_id = lhtb.dichvuvt_id
                                        AND lhtb.dichvuvt_id NOT IN (13,14,15,16)
                                    )
                                    AND */ a3.phieutt_id = b3.phieutt_id
                                    AND a3.hdkh_id = d3.hdkh_id
                                    AND b3.hdtb_id = d3.hdtb_id
                                    AND d3.hdkh_id = k3.hdkh_id
                --                    AND k3.loaihd_id <> 17 --25/1/2022 b? ?k <>17 do không l?y ???c MA_GD = HCM-TP/00021925
                                    AND d3.thuebao_id = e3.thuebao_id(+)
                                    AND e3.thanhtoan_id = p3.thanhtoan_id(+)
                                    AND p3.tuyenthu_id = q3.tuyenthu_id(+)
                                    AND q3.nhanvien_id = r3.nhanvien_id(+)
                                    AND d3.kieuld_id <> 553
                                    AND a3.trangthai = '||P_DA_TTOAN||'  /*--1:Da thu tien; 0: Chua thu tien*/
                                    and a3.donvi_tt_id = dv.donvi_id(+)
                                    and (dv.donvi_cha_id = '||P_DONVI||' or '||P_DONVI||' = 0) and
                                   (a3.ht_tra_id = '||P_HTTT||' or '||P_HTTT||' = 0) and
                                    a3.ht_tra_id in (7,204,207,216,220,214) and
                                    (
                                      --'||P_HTTT||' <> 7 or
                                      a3.ht_tra_id = 220 or
                                      (a3.ht_tra_id in (7,204) AND '||P_LOAIVI||' = 1 AND a3.ungdung_id in (13,10) ) or
                                      (a3.ht_tra_id = 214 AND '||P_LOAIVI||' = 1) or
                                      (a3.ht_tra_id = 207 AND a3.ungdung_id = 13) or
                                      (a3.ht_tra_id = 216 AND '||P_LOAIVI||' = 1 AND a3.ungdung_id in (10,13)) or
                                      (a3.ht_tra_id in (7,204) AND '||P_LOAIVI||' <> 1 AND a3.ungdung_id not in(10,13) )
                                    ) -- neu httt la Thanh toan qua VNPT Pay moi xet
                                    AND TRUNC(a3.ngay_tt) >= to_date('''||P_TUNGAY||''', ''DD/MM/YYYY'')
                                    AND TRUNC(a3.ngay_tt) <= to_date('''||P_DENNGAY||''', ''DD/MM/YYYY'')
                                  --------------------
                                    UNION ALL
                                  --------------------
                                    --row thoai tra truoc khi KH tra tien: ton tai 1 row da thu tien; ngay_tt sau ngay thoai tra : cot trang thai ??? xem lai
                                    SELECT
                                      a4.phanvung_id,a4.phieutt_id,a4.hdkh_id,k4.loaihd_id,b4.hdtb_id,c4.thuebao_id,c4.ma_tb,b4.khoanmuctt_id,
                                      b4.tien + b4.vat tienthu,b4.tien,b4.vat,p4.ma_tt,r4.ma_nv ma_nvtc,r4.ten_nv ten_nvtc,c4.loaitb_id
                                    FROM CSS.phieutt_hd partition for ('||P_PHANVUNG_ID||') a4
                                        ,CSS.ct_phieutt partition for ('||P_PHANVUNG_ID||') b4
                                        ,CSS.hd_thuebao partition for ('||P_PHANVUNG_ID||') c4
                                        ,CSS.hd_khachhang partition for ('||P_PHANVUNG_ID||') k4
                                        ,CSS.db_thuebao partition for ('||P_PHANVUNG_ID||') e4
                                        ,CSS.db_thanhtoan partition for ('||P_PHANVUNG_ID||') p4
                                        ,(select phanvung_id, nhanvien_id, tuyenthu_id from CSS.tuyenthu where phanvung_id = '||P_PHANVUNG_ID||') q4
                                        ,(select phanvung_id, nhanvien_id, ma_nv, ten_nv from ADMIN.nhanvien where phanvung_id = '||P_PHANVUNG_ID||') r4
                                    WHERE
                                      /*exists (
                                        SELECT + nl_sj
                                          1
                                        FROM CSS.loaihinh_tb lhtb
                                        WHERE
                                          c4.dichvuvt_id = lhtb.dichvuvt_id
                                          AND lhtb.dichvuvt_id NOT IN (13,14,15,16)
                                      )

                                      AND */a4.phieutt_id = b4.phieutt_id
                                      AND b4.hdtb_id = c4.hdtb_id
                                      AND a4.hdkh_id = k4.hdkh_id
                --                      AND k4.loaihd_id <> 17 --25/1/2022 b? ?k <>17 do không l?y ???c MA_GD = HCM-TP/00021925
                                      AND c4.thuebao_id = e4.thuebao_id(+)
                                      AND e4.thanhtoan_id = p4.thanhtoan_id(+)
                                      AND p4.tuyenthu_id = q4.tuyenthu_id(+)
                                      AND q4.nhanvien_id = r4.nhanvien_id(+)
                                      AND c4.tthd_id = 7
                                      AND ht_tra_id = 6
                                      AND EXISTS (
                                        SELECT /*+ nl_sj */
                                          1
                                        FROM CSS.phieutt_hd partition for ('||P_PHANVUNG_ID||') b5  -- thanh toan sau khi thoai tra
                                          ,admin.donvi dv
                                        WHERE b5.phanvung_id = a4.phanvung_id
                                          AND b5.hdkh_id = a4.hdkh_id
                                          AND b5.ht_tra_id <> 6
                                          AND b5.trangthai = 1
                                          and b5.donvi_tt_id = dv.donvi_id(+)
                                          and (dv.donvi_cha_id = '||P_DONVI||' or '||P_DONVI||' = 0) and
                                          (b5.ht_tra_id = '||P_HTTT||' or '||P_HTTT||' = 0) and
                                          b5.ht_tra_id in (7,204,207,216,220,214) and
                                          (
                                            --'||P_HTTT||' <> 7 or
                                            b5.ht_tra_id = 220 or
                                            (b5.ht_tra_id in (7,204) AND '||P_LOAIVI||' = 1 AND b5.ungdung_id in (13,10) ) or
                                            (b5.ht_tra_id = 214 AND '||P_LOAIVI||' = 1) or
                                            (b5.ht_tra_id = 207 AND b5.ungdung_id = 13) or
                                            (b5.ht_tra_id = 216 AND '||P_LOAIVI||' = 1 AND b5.ungdung_id in (10,13)) or
                                            (b5.ht_tra_id in(7,204) AND '||P_LOAIVI||' <> 1 AND b5.ungdung_id not in(10,13) )
                                          ) -- neu httt la Thanh toan qua VNPT Pay moi xet
                                          AND TRUNC(b5.ngay_tt) >= to_date('''||P_TUNGAY||''', ''DD/MM/YYYY'')
                                          AND TRUNC(b5.ngay_tt) <= to_date('''||P_DENNGAY||''', ''DD/MM/YYYY'')
                                          AND b5.ngay_tt > a4.ngay_tt
                                      )
                                   )
                                GROUP BY phanvung_id,hdkh_id,loaihd_id,hdtb_id,thuebao_id,ma_tb,khoanmuctt_id,ma_tt,ma_nvtc,ten_nvtc,loaitb_id
                             ) a2
                             ,CSS.phieutt_hd partition for ('||P_PHANVUNG_ID||') b2
                             ,(select * from CSS.khoanmuc_tt where phanvung_id='||P_PHANVUNG_ID||') kmtt
                             ,(select * from ADMIN.donvi where phanvung_id='||P_PHANVUNG_ID||') dvi
                             ,(select * from ADMIN.donvi where phanvung_id='||P_PHANVUNG_ID||') dvc
                             ,CSS.kenhthu ht
                             ,CSS.loaihinh_tb lh
                             ,admin.donvi dv
                             ,css.hinhthuc_tra htt
                        WHERE a2.hdkh_id = b2.hdkh_id
                          AND a2.khoanmuctt_id = kmtt.khoanmuctt_id
                          --AND b2.donvi_tt_id = dvi.donvi_id
                          --AND dvi.donvi_cha_id = dvc.donvi_id
                          AND b2.donvi_tt_id = dvi.donvi_id(+)   --lay luon donvi_tt_id NULL
                          AND dvi.donvi_cha_id = dvc.donvi_id(+) --lay luon donvi_tt_id NULL
                          AND b2.kenhthu_id = ht.kenhthu_id(+)
                          and htt.ht_tra_id(+) = b2.ht_tra_id
                          AND TRUNC(b2.ngay_tt) >= to_date('''||P_TUNGAY||''', ''DD/MM/YYYY'')
                          AND TRUNC(b2.ngay_tt) <= to_date('''||P_DENNGAY||''', ''DD/MM/YYYY'')
                          AND b2.trangthai='||P_DA_TTOAN||'
                          and b2.donvi_tt_id = dv.donvi_id(+)
                          and (dv.donvi_cha_id = '||P_DONVI||' or '||P_DONVI||' = 0) and
                          (b2.ht_tra_id = '||P_HTTT||' or '||P_HTTT||' = 0) and
                          b2.ht_tra_id in (7,204,207,216,220,214) and
                          (
                            --'||P_HTTT||' <> 7 or
                            b2.ht_tra_id = 220 or
                             (b2.ht_tra_id in (7,204) AND '||P_LOAIVI||' = 1 AND b2.ungdung_id in (13,10) ) or
                             (b2.ht_tra_id = 214 AND '||P_LOAIVI||' = 1) or
                            (b2.ht_tra_id = 207 AND b2.ungdung_id = 13) or
                            (b2.ht_tra_id = 216 AND '||P_LOAIVI||' = 1 AND b2.ungdung_id in (10,13)) or
                            (b2.ht_tra_id in (7,204) AND '||P_LOAIVI||' <> 1 AND b2.ungdung_id not in(10,13) )
                          ) -- neu httt la Thanh toan qua VNPT Pay moi xet
                          AND a2.tienthu <> 0
                          AND b2.ht_tra_id <> 6
                          AND a2.khoanmuctt_id <> 27 --lo?i khoanmuctt_id <> 27(ti?n gói ?a DV)
                          AND a2.loaitb_id = lh.loaitb_id(+)
                          ORDER BY b2.seri,hoadon
                        ) t_2
                      LEFT JOIN CSS.hdtb_datcoc partition for ('||P_PHANVUNG_ID||') hdtbdc ON hdtbdc.hdtb_id = t_2.hdtb_id
                      LEFT JOIN
                      (
                           SELECT phanvung_id,hdtb_id,thuebao_id,ngay_bddc,ngay_ktdc,thang_bd,thang_kt,thang_bddc,thang_ktdc,rkm_id
                           FROM (
                              SELECT phanvung_id,hdtb_id,thuebao_id,thang_bd,thang_kt,ngay_bddc,ngay_ktdc,thang_bddc,thang_ktdc,rkm_id
                                    ,MAX(rkm_id) OVER (PARTITION BY thuebao_id) AS max_rkm_id
                              FROM CSS.khuyenmai_dbtb partition for ('||P_PHANVUNG_ID||')
                              WHERE datcoc_csd > 0 AND hieuluc = 1
                              )
                           WHERE rkm_id = max_rkm_id
                      ) kmdbtb ON kmdbtb.phanvung_id = t_2.phanvung_id AND
                      -- kmdbtb.hdtb_id = t_2.hdtb_id AND
                      kmdbtb.thuebao_id = t_2.thuebao_id
                      LEFT JOIN CSS.ds_ungdung_online u ON u.ungdung_id = t_2.ungdung_id
                    ) t
                     ---23/5/2022 bs thông tin gói ?a dv: Ten-CTKM(ten chtrinh khuyen mai),Ten goi,Nhom(NHOMTB_ID)
                       LEFT JOIN(SELECT a.hdtb_id,hd.thuebao_id,hd.ma_tb,a.goi_id,a.nhomtb_id,a.chunhom,k.khuyenmai_id
                                       ,c.ten_km ten_ctkm,d.ten_goi,hd.ghichu
                                 FROM css.hdtb_goi_dadv partition for ('||P_PHANVUNG_ID||') a --hdtb_id,goi_id,nhomtb_id,chunhom
                                     ,css.hd_thuebao partition for ('||P_PHANVUNG_ID||') hd   --hdtb_id,thuebao_id,ma_tb
                                     ,css.bd_goi_dadv partition for ('||P_PHANVUNG_ID||') bd  --ma_tb,thuebao_id,goi_id,nhomtb_id,chunhom,thang_bd,thang_kt
                                     ,(select khuyenmai_id, ten_km from css.khuyenmai where phanvung_id = '||P_PHANVUNG_ID||') c     --khuyenmai_id,ten_km
                                     ,(select goi_id, ten_goi from css.goi_dadv where phanvung_id = '||P_PHANVUNG_ID||') d      --goi_id,ten_goi
                                     ,css.khuyenmai_hdtb partition for ('||P_PHANVUNG_ID||') k --hdtb_id,khuyenmai_id
                                 WHERE hd.hdtb_id=a.hdtb_id
                                   AND a.hdtb_id=k.hdtb_id(+)
                                   AND hd.thuebao_id=bd.thuebao_id(+) --and hd.ma_tb=bd.ma_tb(+)
                                   AND k.khuyenmai_id=c.khuyenmai_id
                                   AND a.goi_id=d.goi_id AND k.datcoc_csd>0
                                group by a.hdtb_id,hd.thuebao_id,hd.ma_tb,a.goi_id,a.nhomtb_id,a.chunhom,k.khuyenmai_id
                                       ,c.ten_km,d.ten_goi,hd.ghichu ---30/6/2022 thêm ?k cùng HDTB_ID n?u có nhi?u KHUYENMAI_ID thì ch? l?y các dòng KHUYENMAI_ID có DATCOC_CSD >0
                       )gddv ON gddv.hdtb_id=t.hdtb_id
                       ---11/7/2022 bs c?t ttvt_pbh c?n c? c?t nguoi_tt(ma_nd)
                       LEFT JOIN(SELECT a.ma_nd,b.donvi_id,c.donvi_cha_id,d.ten_dv ttvt_pbh
                                 FROM (select * from admin.nguoidung where phanvung_id = '||P_PHANVUNG_ID||') a
                                  LEFT JOIN (select * from admin.nhanvien where phanvung_id = '||P_PHANVUNG_ID||') b ON b.nhanvien_id=a.nhanvien_id
                                  LEFT JOIN (select * from admin.donvi where phanvung_id = '||P_PHANVUNG_ID||') c ON c.donvi_id=b.donvi_id
                                  LEFT JOIN (select * from admin.donvi where phanvung_id = '||P_PHANVUNG_ID||') d ON d.donvi_id=c.donvi_cha_id
                       )dvi ON dvi.ma_nd=t.nguoi_tt
                ) t
                group by t.tinh,t.donvi_tt_id,t.ten_dv,t.phong,t.nguoi_tt,t.ten_kh,t.diachi_kh,t.mst,t.ngay_tt,t.seri,t.hoadon,t.ngay_hd,t.sophieu,
                  t.ma_gd,t.magd_vnpt_pay,t.httt,t.diemcham_tt,t.ma_kmtt,t.loaihd_id,t.hdtb_id,t.thuebao_id,t.ma_tb,t.tienthu,t.tien,t.vat,
                  t.kenhthu,t.ma_tt,t.ma_nvtc,t.ten_nvtc,t.ghichu,t.ghichu_tt,t.loaihinh_tb,t.rkm_id,
                  t.ngay_bddc,
                  t.ngay_ktdc,
                  t.ky_batdau,t.ky_ketthuc, t.ten_ctkm
                order by t.tinh, t.ten_dv, t.phong
                )
                select
                  rownum stt, m_view.*
                from m_view
                ';
        DBMS_OUTPUT.PUT_LINE(str);
        open cur_return for str;
      end;