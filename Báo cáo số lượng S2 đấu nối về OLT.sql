 procedure SP_BC_TINH_BSS_126126
  (
    vphanvung_id in number,
    vphanloai_id in number,
    vttvt_id in number,
    vreturn out sys_refcursor
  )
  is
        vtentat varchar2(10);
        vtentinh varchar2(50);
  begin
        select tentat, tentinh into vtentat, vtentinh
          from css.tinh
          where tinh_id = vphanvung_id;
IF vphanloai_id = 0 THEN
    open vreturn for
    select rownum "STT",tbl.* from (
      select
        vtentat "Mã tỉnh",
        vtentinh "VNPT Tỉnh/Thành",
        sl_sp2 "Tổng số SP2",
        sl_sp2_olt "Số lượng SP2 đã đấu nối về OLT",
        ROUND(sl_sp2_olt/sl_sp2*100,2) "Tỷ lệ(%)",
        sl_sp2- sl_sp2_olt "Số lượng SP2 chưa đấu nối về OLT"
      from (
        select
          vphanvung_id phanvung_id,
          (select count(1) from cabman.ketcuoi kc where kc.phanvung_id=vphanvung_id and loaikc_id=5 and cap_sp=2) sl_sp2,
          (
            select count(distinct kc.ketcuoi_id) from cabman.ketcuoi kc,cabman.port_gpon_sp b
            where
              kc.phanvung_id=vphanvung_id
              and b.phanvung_id=vphanvung_id
              and kc.ketcuoi_id=b.ketcuoi_id
              and kc.loaikc_id=5
              and kc.cap_sp=2
              --and b.chuan=1
          ) sl_sp2_olt
        from dual
      ) order by ROUND(sl_sp2_olt/sl_sp2*100,2) desc
    ) tbl;
 ELSIF vttvt_id = 0 THEN
   open vreturn for
    select rownum "STT",tbl."Mã tỉnh", nvl(tbl."VNPT Tỉnh/Thành",'KXĐ') "VNPT Tỉnh/Thành",tbl."Tổng số SP2",tbl."Số lượng SP2 đã đấu nối về OLT",
       tbl."Tỷ lệ(%)",tbl."Số lượng SP2 chưa đấu nối về OLT"
    from 
    (
        select  vtentat "Mã tỉnh",
                (select ten_dv from admin.donvi where donvi_id = x.ttvt_id) "VNPT Tỉnh/Thành",
                sl_sp2 "Tổng số SP2",
                sl_sp2_olt "Số lượng SP2 đã đấu nối về OLT",
                ROUND(sl_sp2_olt/sl_sp2*100,2) "Tỷ lệ(%)",
                sl_sp2- sl_sp2_olt "Số lượng SP2 chưa đấu nối về OLT"
        from (
                
            SELECT * 
             FROM (                
                select nvl(dv.ttvt_id,-1) ttvt_id, 'sl_sp2' type, count(1) giatri
                   from cabman.ketcuoi kc, 
                        cabman.view_donvi dv                       
                   where kc.phanvung_id=vphanvung_id 
                     and loaikc_id=5 
                     and cap_sp=2
                     and kc.donvi_id = dv.donvi_id (+)
                     and dv.phanvung_id (+) = vphanvung_id
                  group by dv.ttvt_id
                  UNION ALL
                 select nvl(dv.ttvt_id,-1) ttvt_id, 'sl_sp2_olt' type, count(distinct kc.ketcuoi_id) giatri
                     from cabman.ketcuoi kc,
                        cabman.port_gpon_sp b,
                        cabman.view_donvi dv
                    where kc.phanvung_id=vphanvung_id
                        and b.phanvung_id=vphanvung_id
                        and kc.ketcuoi_id=b.ketcuoi_id
                        and kc.loaikc_id=5
                        and kc.cap_sp=2
                        and kc.donvi_id = dv.donvi_id (+)
                        and dv.phanvung_id (+) = vphanvung_id
                    group by dv.ttvt_id

                ) 
                PIVOT (
                    SUM(giatri) FOR type IN ('sl_sp2' AS sl_sp2, 'sl_sp2_olt' AS sl_sp2_olt)
                )

        ) x 
      order by ROUND(sl_sp2_olt/sl_sp2*100,2) desc
    ) tbl;
 ELSE
   open vreturn for
    select rownum "STT",tbl."Mã tỉnh", nvl(tbl."VNPT Tỉnh/Thành",'KXĐ') "VNPT Tỉnh/Thành",tbl."Tổng số SP2",tbl."Số lượng SP2 đã đấu nối về OLT",
       tbl."Tỷ lệ(%)",tbl."Số lượng SP2 chưa đấu nối về OLT"
    from 
    (
        select  vtentat "Mã tỉnh",
                (select ten_dv from admin.donvi where donvi_id = x.ttvt_id) "VNPT Tỉnh/Thành",
                sl_sp2 "Tổng số SP2",
                sl_sp2_olt "Số lượng SP2 đã đấu nối về OLT",
                ROUND(sl_sp2_olt/sl_sp2*100,2) "Tỷ lệ(%)",
                sl_sp2- sl_sp2_olt "Số lượng SP2 chưa đấu nối về OLT"
        from (
                
            SELECT * 
             FROM (                
                select nvl(dv.ttvt_id,-1) ttvt_id, 'sl_sp2' type, count(1) giatri
                   from cabman.ketcuoi kc, 
                        cabman.view_donvi dv                       
                   where kc.phanvung_id=vphanvung_id 
                     and loaikc_id=5 
                     and cap_sp=2
                     and kc.donvi_id = dv.donvi_id (+)
                     and dv.phanvung_id (+) = vphanvung_id
                     and dv.donvi_id = vttvt_id
                  group by dv.ttvt_id
                  UNION ALL
                 select nvl(dv.ttvt_id,-1) ttvt_id, 'sl_sp2_olt' type, count(distinct kc.ketcuoi_id) giatri
                     from cabman.ketcuoi kc,
                        cabman.port_gpon_sp b,
                        cabman.view_donvi dv
                    where kc.phanvung_id=vphanvung_id
                        and b.phanvung_id=vphanvung_id
                        and kc.ketcuoi_id=b.ketcuoi_id
                        and kc.loaikc_id=5
                        and kc.cap_sp=2
                        and kc.donvi_id = dv.donvi_id (+)
                        and dv.phanvung_id (+) = vphanvung_id
                        and dv.donvi_id = vttvt_id
                    group by dv.ttvt_id

                ) 
                PIVOT (
                    SUM(giatri) FOR type IN ('sl_sp2' AS sl_sp2, 'sl_sp2_olt' AS sl_sp2_olt)
                )

        ) x 
      order by ROUND(sl_sp2_olt/sl_sp2*100,2) desc
    ) tbl; 
   END IF;      
  END;