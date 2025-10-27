PROCEDURE SP_BC_TINH_BSS_126587(
  vphanvung_id      in NUMBER,
  vttvt_id in NUMBER,
returnds OUT SYS_REFCURSOR
)IS
  v_sql   CLOB;
  r_matinh varchar2(500);
  BEGIN
    select tentat INTO r_matinh
    from css.tinh where phanvung_id = vphanvung_id;

    IF vttvt_id = 0 THEN

    v_sql := 'with t_tokt as (select donvi_id,ten_dv,ttvt_id from cabman.view_donvi where phanvung_id='||vphanvung_id||' and muc=2),
     t_ttvt as (select donvi_id,ten_dv from cabman.view_donvi where phanvung_id='||vphanvung_id||' and muc=1)                              
     select '''||r_matinh||''' ma_tinh,
                kc.ketcuoi_id,kc.ten_kc,kc.kyhieu,kc.diachi,kc.kinhdo,kc.vido,
                (select LISTAGG(ten_nv, '', '') WITHIN GROUP (ORDER BY ten_nv)
                 from admin.nhanvien nv,cabman.ql_ketcuoi partition for('||vphanvung_id||') ql
                 where nv.nhanvien_id=ql.nhanvien_id and ql.ketcuoi_id=kc.ketcuoi_id) nhanvien,
                 nvl(tokt.ten_dv,''KXĐ'') toql,nvl(ttvt.ten_dv,''KXĐ'') ttvt
              from cabman.ketcuoi partition for('||vphanvung_id||') kc
               left join t_tokt tokt on kc.donvi_id=tokt.donvi_id
               left join t_ttvt ttvt on tokt.ttvt_id=ttvt.donvi_id
              where kc.ketcuoi_id in(
                                  select ketcuoi_id from cabman.ketcuoi partition for('||vphanvung_id||') kc where kc.loaikc_id=5 and kc.cap_sp=2
                                  minus
                                  select ketcuoi_id from cabman.port_gpon_sp partition for('||vphanvung_id||'))';
    dbms_output.put_line(v_sql);
    ELSE
        v_sql := 'with t_tokt as (select donvi_id,ten_dv,ttvt_id from cabman.view_donvi where phanvung_id='||vphanvung_id||' and muc=2),
     t_ttvt as (select donvi_id,ten_dv from cabman.view_donvi where phanvung_id='||vphanvung_id||' and muc=1)                              
select '''||r_matinh||''' ma_tinh,
                kc.ketcuoi_id,kc.ten_kc,kc.kyhieu,kc.diachi,kc.kinhdo,kc.vido,
                (select LISTAGG(ten_nv, '', '') WITHIN GROUP (ORDER BY ten_nv)
                 from admin.nhanvien nv,cabman.ql_ketcuoi partition for('||vphanvung_id||') ql
                 where nv.nhanvien_id=ql.nhanvien_id and ql.ketcuoi_id=kc.ketcuoi_id) nhanvien,
                 nvl(tokt.ten_dv,''KXĐ'') toql,nvl(ttvt.ten_dv,''KXĐ'') ttvt
              from cabman.ketcuoi partition for('||vphanvung_id||') kc
               left join t_tokt tokt on kc.donvi_id=tokt.donvi_id
               left join t_ttvt ttvt on tokt.ttvt_id=ttvt.donvi_id
              where ttvt.donvi_id = '||vttvt_id||'
                    and kc.ketcuoi_id in(
                                  select ketcuoi_id from cabman.ketcuoi partition for('||vphanvung_id||') kc where kc.loaikc_id=5 and kc.cap_sp=2
                                  minus
                                  select ketcuoi_id from cabman.port_gpon_sp partition for('||vphanvung_id||'))';
      dbms_output.put_line(v_sql);
    END IF;
    OPEN returnds FOR v_sql;
END;