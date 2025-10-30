insert into report.t_bss_120175_ttdhtt
select count(1) as ts_tbql 
                , round(sum ( (to_date('14/10/2024','dd/MM/yyyy') -
                    (case when to_char(b.ngay_sd,'yyyymm')=substr('14/10/2024',7,4)||substr('14/10/2024',4,2)
                    then b.ngay_sd
                        else to_date('13/10/2024','dd/MM/yyyy') end)+1)*24*60 ),3) tg_trongky
            from css.dbtb_dv PARTITION FOR (28) a,
			  css.db_thuebao PARTITION FOR (28) b,
			  admin.donvi c
            where
                c.phanvung_id = 28
				and a.loaidv_id = 5 and a.donvi_id = c.donvi_id and c.donvi_cha_id in (283451,283452,283453,283454,283455,283466,283467,283468,283469)
                and b.thuebao_id = a.thuebao_id and b.trangthaitb_id not in (7,8,9) and b.dichvuvt_id in (1,4,7,8,9,10,11);

-- ??y d? li?u vào b?ng tt:
insert into report.t_bss_120175_tt
select d.donvi_id, count(1) as ts_tbql
            , round(sum ( (to_date('14/10/2024','dd/MM/yyyy') -
                    (case when to_char(b.ngay_sd,'yyyymm')=substr('14/10/2024',7,4)||substr('14/10/2024',4,2)
                    then b.ngay_sd
                        else to_date('13/10/2024','dd/MM/yyyy') end)+1)*24*60 ),3) tg_trongky
            from css.dbtb_dv PARTITION FOR (28) a,
			  css.db_thuebao PARTITION FOR (28) b,
			  admin.donvi c, admin.donvi d
            where
             c.phanvung_id = 28
			 And d.phanvung_id = 28
			 and a.loaidv_id = 5 and a.donvi_id = c.donvi_id
			 And c.donvi_cha_id = d.donvi_id
			 and c.donvi_cha_id in (283451,283452,283453,283454,283455,283466,283467,283468,283469)
             and b.thuebao_id = a.thuebao_id and b.trangthaitb_id not in (7,8,9) and b.dichvuvt_id in (1,4,7,8,9,10,11)
            group by d.donvi_id;

-- ??y d? li?u vào b?ng ttvt:
insert into report.t_bss_120175_ttvt
select a.donvi_id, count(1) as ts_tbql
            , round(sum ( (to_date('14/10/2024','dd/MM/yyyy') -
                    (case when to_char(b.ngay_sd,'yyyymm')=substr('14/10/2024',7,4)||substr('14/10/2024',4,2)
                    then b.ngay_sd
                        else to_date('13/10/2024','dd/MM/yyyy') end)+1)*24*60 ),3) tg_trongky
            from css.dbtb_dv PARTITION FOR (28) a,
			  css.db_thuebao PARTITION FOR (28) b,
			  admin.donvi c
            where
             c.phanvung_id = 28
			 and a.loaidv_id = 5 and b.dichvuvt_id in (1,4,7,8,9,10,11)
			 and a.donvi_id = c.donvi_id and c.donvi_cha_id =283469
             and b.thuebao_id = a.thuebao_id and b.trangthaitb_id not in (7,8,9)
            group by a.donvi_id;

-- ??y d? li?u vào b?ng ktdh_ttvt:
insert into report.t_bss_120175_ktdh_ttvt
select a.*,dv.donvi_id, dv.ten_dv from ( select c.donvi_cha_id, count(1) as ts_tbql
                , round(sum ( (to_date('14/10/2024','dd/MM/yyyy') -
                    (case when to_char(b.ngay_sd,'yyyymm')=substr('14/10/2024',7,4)||substr('14/10/2024',4,2)
                    then b.ngay_sd
                        else to_date('13/10/2024','dd/MM/yyyy') end)+1)*24*60 ),3) tg_trongky
            from css.dbtb_dv PARTITION FOR (28) a,
			  css.db_thuebao PARTITION FOR (28) b,
			  admin.donvi c
                where
                 c.phanvung_id = 28
				 and a.loaidv_id = 5 and a.donvi_id = c.donvi_id and c.donvi_cha_id in (283451,283452,283453,283454,283455,283466,283467,283468,283469)
                 and b.thuebao_id = a.thuebao_id and b.trangthaitb_id not in (7,8,9) and b.dichvuvt_id in (1,4,7,8,9,10,11)
                group by c.donvi_cha_id ) a, admin.donvi dv , admin.donvi_ldv ldv
            where dv.phanvung_id = 28 and a.donvi_cha_id = dv.donvi_cha_id and dv.donvi_id = ldv.donvi_id and ldv.loaidv_id = 631;

-- ??y d? li?u vào b?ng ds_sc_tb:
insert into report.t_bss_120175_ds_sc_tb
select distinct a.ma_sc, c.thuebao_id, case when a.hensuatu is null then a.ngay_yc else a.hensuatu end hensuatu
             , case when a.ngay_kt is null then to_date('14/10/2024','dd/MM/yyyy') else a.ngay_kt end ngay_kt
             , a.ghichu_hong ly_do, 'CHAN_TU_DHXL_SU_CO' ghi_chu_chan, dv.donvi_id,dv.ten_dv,dv.donvi_cha_id
             , case when dv.donvi_cha_id in (283423,283517) then 'TT?HTT' else dv.ten_dvql end donvi_yc
             , nd.ma_nd || ' - ' || nd.ten_nd nguoi_yc, a.khoaphieu
            from QLSC.suco PARTITION FOR (28) a,
			  QLSC.chitiet_sc PARTITION FOR (28) b,
			  QLSC.suco_thuebao PARTITION FOR (28) c,
			  admin.nguoidung nd,
			  admin.donvi dv
            where lower(a.ghichu_hong) not like '%test%'
             and nd.phanvung_id = 28
			 and dv.phanvung_id = 28
			 and a.suco_id = b.suco_id and b.rsc_id = c.rsc_id and a.donvi_yc_id <> 283413 and dv.donvi_cha_id <> 283413 --and a.suco_cha_id is null
             and a.nhanvien_yc_id = nd.nhanvien_id and a.donvi_yc_id = dv.donvi_id and to_number(to_char(a.ngay_yc, 'yyyymm')) > 202006
             and (a.ngay_kt) >= to_date('13/10/2024', 'dd/MM/yyyy') 
			 and (a.ngay_kt) < to_date('14/10/2024', 'dd/MM/yyyy') + 1
             and (a.ngay_bd) >= to_date('13/10/2024', 'dd/MM/yyyy') 
			 and (a.ngay_bd) < to_date('14/10/2024', 'dd/MM/yyyy') + 1
             and (a.hensuatu) >= to_date('13/10/2024', 'dd/MM/yyyy') 
			 and (a.hensuatu) < to_date('14/10/2024', 'dd/MM/yyyy') + 1 and dv.donvi_cha_id =283469
            union all
            -- Nap file chan su co se luu trong ds_khongxuly where loaids = 5
            -- Xoa file chan su co se luu trong ls_khongxuly where loaids = 5
            select '' ma_sc, a.thuebao_id, a.ngay_th hensuatu, to_date('14/10/2024','dd/MM/yyyy') ngay_kt, a.lydo ly_do
             , 'Nap file_' || to_char(a.ngay_th, 'ddmmyyhh24mi') || '_' || a.nguoi_cn ghi_chu_chan
             , dv.donvi_id,dv.ten_dv,dv.donvi_cha_id, case when dv.donvi_cha_id in (283423,283517) then 'TT?HTT' else dv.ten_dvql end donvi_yc
             , a.nguoi_cn ||' - ' || nd.ten_nd nguoi_yc, 0 khoaphieu
            from QLTN.ds_khongxuly a,
			  admin.donvi dv,
			  admin.nhanvien nv,
			  admin.nguoidung nd
            where
			 a.phanvung_id = 28
			 and dv.phanvung_id = 28
			 and nv.phanvung_id = 28
			 and nd.phanvung_id = 28
			 and a.loaids = 5 and nv.nhanvien_id = a.nhanvien_id and dv.donvi_id <> 283413 and dv.donvi_cha_id <> 283413 and dv.ten_dvql is not null
             and dv.donvi_id = nv.donvi_id and nd.ma_nd = a.nguoi_cn and to_number(to_char(a.ngay_th, 'yyyymm')) > 202206
             and (a.ngay_cn) >= to_date('13/10/2024', 'dd/MM/yyyy') 
			 and (a.ngay_cn) < to_date('14/10/2024', 'dd/MM/yyyy') + 1
             and (a.ngay_th) >=  to_date('13/10/2024', 'dd/MM/yyyy') 
			 and (a.ngay_th) < to_date('14/10/2024', 'dd/MM/yyyy') + 1 and dv.donvi_cha_id =283469
            union all
            -- Nap file chan su co se luu trong ds_khongxuly where loaids = 5
            -- Xoa file chan su co se luu trong ls_khongxuly where loaids = 5
            select '' ma_sc, a.thuebao_id, a.ngay_th hensuatu, a.ngay_huy ngay_kt, a.lydo ly_do
             , 'Nap file_' || to_char(a.ngay_th, 'ddmmyyhh24mi') || '_' || a.nguoi_cn ghi_chu_chan
             , dv.donvi_id,dv.ten_dv,dv.donvi_cha_id, case when dv.donvi_cha_id in (283423,283517) then 'TT?HTT' else dv.ten_dvql end donvi_yc
             , nd.ma_nd || ' - ' || nd.ten_nd nguoi_yc, 1 khoaphieu
            from QLTN.ls_khongxuly a,
			  admin.nhanvien nv,
			  admin.nguoidung nd,
			  admin.donvi dv
            where
			 a.phanvung_id = 28
			 and dv.phanvung_id = 28
			 and nv.phanvung_id = 28
			 and nd.phanvung_id = 28
			 and a.loaids = 5 and nv.nhanvien_id = a.nhanvien_id and dv.donvi_id = nv.donvi_id
             and nd.nhanvien_id = a.nhanvien_id and nv.donvi_id <> 283413 and dv.donvi_cha_id <> 283413 and dv.ten_dvql is not null
             and to_number(to_char(a.ngay_th, 'yyyymm')) > 202206 and dv.donvi_cha_id =283469
             and (a.ngay_cn) >= to_date('13/10/2024', 'dd/MM/yyyy') and (a.ngay_cn) < to_date('14/10/2024', 'dd/MM/yyyy') + 1;
commit;
--Câu l?nh báo cáo:
select a.*
                 , round((case when nvl(b.ts_tbql,0) = 0 and nvl(c.ts_tbql,0) = 0 then (select tg_trongky from report.t_bss_120175_ttdhtt)
                     when nvl(b.ts_tbql,0) <> 0 then b.tg_trongky
                     when nvl(c.ts_tbql,0) <> 0 then c.tg_trongky
                     else 0
                     end),4) tong_tg_trongky_cac_thue_bao_thuoc_?V

             from ( select aa.ma_sc,to_char(aa.thuebao_id) thuebao_id,db.ma_tb,aa.donvi_id,aa.ten_dv, aa.donvi_cha_id,aa.donvi_yc trung_tam
                , to_char(aa.hensuatu,'dd/mm/yyyy hh24:mi:ss') hensuatu, to_char(aa.ngay_kt,'dd/mm/yyyy hh24:mi:ss') ngay_kt, 1 tb_anh_huong
                , round((aa.ngay_kt - aa.hensuatu)*24*60,5) thoigian_sc, aa.ly_do, aa.ghi_chu_chan --, count(*) so_luong_thue_bao_anh_huong
                from report.t_bss_120175_ds_sc_tb aa, css.db_thuebao PARTITION FOR (28) db where db.thuebao_id = aa.thuebao_id
                ) a, report.t_bss_120175_ttvt b, report.t_bss_120175_ktdh_ttvt c
             where a.donvi_id = b.donvi_id(+) and a.donvi_id = c.donvi_id(+) and a.ngay_kt > a.hensuatu  and a.donvi_cha_id =283469
             order by a.trung_tam