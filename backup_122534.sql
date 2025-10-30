 procedure SP_BC_TINH_BSS_28105 (
        P_PHANVUNG_ID   number,
        P_DONVI         number,
        P_KENHTHU       number,
        P_TUNGAY        varchar2,
        P_DENNGAY       varchar2,
        cur_return      out refCursor
    )
    is
      --v_tungay date:= to_date(P_TUNGAY, 'dd/MM/yyyy');
      --v_denngay date:= to_date(P_DENNGAY, 'dd/MM/yyyy');
    str varchar2(32000);
    begin
      --open cur_return for
    str:= '
    WITH THUEBAO as (select /*result cache*/ phanvung_id, hdtb_id , hdkh_id ,   ma_tb ,kieuld_id
    ,ghichu, ngay_ht,dichvuvt_id, loaitb_id ,donvi_id ,tthd_id
    from CSS.HD_THUEBAO  PARTITION FOR ('||P_PHANVUNG_ID||')
    where  ngay_ins >= to_date('''||P_TUNGAY||''',''dd/mm/yyyy'')
            and ngay_ins <= to_date('''||P_DENNGAY||''',''dd/mm/yyyy'')+0.999
      and tthd_id=6
    )

      select
        tinh, hdtb_id, ma_gd,ngay_yc, ngaylap_hd, nhanvienra_pct, ten_nguoirapct, donvi_rapct, ten_dv_pct, phongbh,
        ten_kh, diachi_kh, kieuld_id, ma_tb, ghichu, ngay_ht, dichvuvt_id, ten_dvvt, loaitb_id, loaihinh_tb,
        donvi_tb, donvi_cha_id, ttvt, donvi_id_doi, doivt, ten_nv_ttvt_th,
        kenhthu_id, ten_kenhthu , ht_tra_id , HT_TRA, nguoi_bl, soseri, ngay_hd,
    sum(case when khoanmuctt_id in(1,29) then tien else 0 end ) tien_dnhm
        ,sum(case when khoanmuctt_id in(1,29) then vat else 0 end ) vat_dnhm
        ,sum(case when khoanmuctt_id in(11,34) then tien else 0 end ) tien_tratruoc
        ,sum(case when khoanmuctt_id in(11,34) then vat else 0 end ) vat_tratruoc

    ,sum(tien) tien, sum(vat) vat, sum(tien+ vat) tongtien
      from
        (
          select
            (select tentinh tinh from CSS.tinh where tinh_id = b.phanvung_id) tinh,
            a.ma_gd, a.ma_hd, to_char(a.ngay_yc,''dd/mm/yyyy'') ngay_yc , to_char(a.ngaylap_hd,''dd/mm/yyyy'') ngaylap_hd,
            a.nhanvien_id nhanvienra_pct, nv.ten_nv ten_nguoirapct, a.donvi_id donvi_rapct, dv.ten_dv ten_dv_pct,
            (select h.ten_dv from ADMIN.donvi k, ADMIN.donvi h where k.donvi_id = a.donvi_id and k.donvi_cha_id = h.donvi_id and rownum=1 ) phongbh,
            a.ten_kh, a.diachi_kh,
            b.kieuld_id, b.ma_tb, b.ghichu, to_char(b.ngay_ht,''dd/mm/yyyy'') ngay_ht,
            b.dichvuvt_id, dvvt.ten_dvvt, b.loaitb_id,
            lhtb.loaihinh_tb,
            b.donvi_id donvi_tb,
            dvn.donvi_cha_id,
            dvn.ten_dvql ttvt,
            d.donvi_nhan_id donvi_id_doi, dvn.ten_dv doivt,
            d.phieu_id,
            --d.nhanvien_th_id,
            (select nvth.ten_nv from ADMIN.nhanvien nvth where nvth.phanvung_id = b.phanvung_id and nvth.nhanvien_id = d.nhanvien_th_id and rownum=1 ) ten_nv_ttvt_th,
            --(select nvth.ten_nv from ADMIN.nhanvien nvth where nvth.nhanvien_id=gpnv.nhanvien_th_id and rownum=1 ) ten_nv_ttvt_th,
            g.tien, g.vat, g.khoanmuctt_id,
            (select ten_kmtt from CSS.khoanmuc_tt tt where g.khoanmuctt_id = tt.khoanmuctt_id and rownum=1) ten_khoanmuc,
            f.kenhthu_id,
            (select kt.kenhthu from CSS.kenhthu kt where f.kenhthu_id = kt.kenhthu_id and rownum=1) ten_kenhthu,
			htt.ht_tra_id , htt.HT_TRA,
            f.nguoi_bl, b.hdtb_id, --gpnv.nhanvien_th_id,
            f.soseri, to_char(f.ngay_hd,''dd/MM/yyyy'') ngay_hd
          from
            CSS.HD_KHACHHANG  PARTITION FOR ('||P_PHANVUNG_ID||') a
      , THUEBAO b
      , (select * from  CSS.GIAOPHIEU   PARTITION FOR ('||P_PHANVUNG_ID||') g1
        where ttph_id = 4 and EXISTS (select 1 from THUEBAO k  where k.hdtb_id = g1.hdtb_id)
        and phieu_id in (select max(phieu_id) from  CSS.GIAOPHIEU   PARTITION FOR ('||P_PHANVUNG_ID||') g2
                where g2.ttph_id = 4 and g2.hdtb_id = g1.hdtb_id
                and g2.huonggiao_id = g1.huonggiao_id )) d
      , CSS.PHIEUTT_HD  PARTITION FOR ('||P_PHANVUNG_ID||') f
      , CSS.CT_PHIEUTT  PARTITION FOR ('||P_PHANVUNG_ID||') g
      , CSS.LOAIHINH_TB lhtb
            , CSS.DICHVU_VT dvvt
      , ADMIN.NHANVIEN nv
      , CSS.GIAOPHIEU_NV  PARTITION FOR ('||P_PHANVUNG_ID||') gpnv
            ,CSS.HUONGGIAO PARTITION FOR ('||P_PHANVUNG_ID||') hg
      , ADMIN.DONVI dv, ADMIN.DONVI dvn
	  , css.HINHTHUC_TRA htt
          where a.hdkh_id = b.hdkh_id
            --and b.thuebao_id = c.thuebao_id(+)
            and b.hdtb_id = d.hdtb_id
            and b.phanvung_id = d.phanvung_id
            and b.hdtb_id = g.hdtb_id
            and b.phanvung_id = g.phanvung_id
            and g.phieutt_id = f.phieutt_id
            and g.phanvung_id = f.phanvung_id
            and f.phieutt_id = g.phieutt_id(+)
--            and b.tthd_id=6 --hoan tat
            and d.ttph_id =4  --da thuc hien
            and hg.tthd_id=4 --phieu da hoan tat
            and f.ht_tra_id <>6
			and f.ht_tra_id  = htt.ht_tra_id
            and ((f.trangthai=0) or(f.LOAIHOADON_ID is not null and f.SERI_ID is not null and f.TRANGTHAI=0)) --chua thanh toan hoac da co hoa don nhung chua thanh toan
            and f.kenhthu_id not in (6) --loai nhung ho so khong thu tien
            and EXISTS
              (
                Select 1
                from ADMIN.donvi k, ADMIN.donvi_ldv h
                where
                    k.donvi_id = h.donvi_id
                    and h.loaidv_id = 5
          and  k.donvi_id = d.donvi_nhan_id
              ) --don vi thi cong
            and d.donvi_nhan_id = dvn.donvi_id   --doi vien thong
            and a.phanvung_id = dvn.phanvung_id
            --cong nhan thuc hien
            and d.phieu_id = gpnv.phieu_id(+)
            and d.phanvung_id = gpnv.phanvung_id(+)
            and d.huonggiao_id = hg.huonggiao_id
            and d.phanvung_id = hg.phanvung_id
            --tien >0
            and g.tien <>0
            and b.dichvuvt_id = dvvt.dichvuvt_id
            and b.loaitb_id = lhtb.loaitb_id
            and a.nhanvien_id = nv.nhanvien_id(+)
            and a.donvi_id = dv.donvi_id(+)
            and a.phanvung_id = dv.phanvung_id(+)
            and ('||P_PHANVUNG_ID||' = 0 or a.phanvung_id = '||P_PHANVUNG_ID||')
            and a.phanvung_id = b.phanvung_id
            --and b.ngay_ins >= to_date('''||P_TUNGAY||''',''dd/mm/yyyy'')
            --and b.ngay_ins <= to_date('''||P_DENNGAY||''',''dd/mm/yyyy'')+0.999
            and ('||P_DONVI||' = 0 or b.donvi_id = '||P_DONVI||')
            and ('||P_KENHTHU||' = 0 or f.kenhthu_id = '||P_KENHTHU||')
          group by
            b.phanvung_id, a.ma_gd, a.ma_hd, to_char(a.ngay_yc,''dd/mm/yyyy''), to_char(a.ngaylap_hd,''dd/mm/yyyy''),
            a.nhanvien_id, nv.ten_nv, a.donvi_id, dv.ten_dv, a.donvi_id, a.ten_kh, a.diachi_kh,
            b.kieuld_id, b.ma_tb, b.ghichu, to_char(b.ngay_ht,''dd/mm/yyyy''), b.dichvuvt_id, dvvt.ten_dvvt, b.loaitb_id,
            lhtb.loaihinh_tb, b.donvi_id, dvn.donvi_cha_id, dvn.ten_dvql, d.donvi_nhan_id, dvn.ten_dv,
            d.nhanvien_th_id, d.phieu_id, g.tien, g.vat, g.khoanmuctt_id,
            f.kenhthu_id,htt.ht_tra_id , htt.HT_TRA, f.nguoi_bl, b.hdtb_id, f.soseri, to_char(f.ngay_hd,''dd/MM/yyyy'')
        )
      group by
        tinh, ma_gd, ngay_yc, ngaylap_hd, nhanvienra_pct, ten_nguoirapct, donvi_rapct, ten_dv_pct, phongbh,
        ten_kh, diachi_kh, kieuld_id, ma_tb, ghichu, ngay_ht, dichvuvt_id, ten_dvvt, loaitb_id, loaihinh_tb, donvi_tb,
        ttvt, donvi_cha_id, doivt, ten_nv_ttvt_th, hdtb_id, ma_tb, donvi_id_doi, kenhthu_id, ten_kenhthu, ht_tra_id , HT_TRA, nguoi_bl, soseri, ngay_hd
      order by tinh, to_date(ngay_ht,''dd/mm/yyyy'') desc ';
    DBMS_OUTPUT.PUT_LINE (str);
    open cur_return for str;
    end;
