PROCEDURE SP_BC_TINH_BSS_126597(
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
  
    v_sql := 'with all_tb as(
                select thuebao_id from css.db_thuebao partition for('||vphanvung_id||') where loaitb_id=58 and trangthaitb_id=1
                minus 
                select thuebao_id from css.db_bancheo where loai_bc=1 and phanvung_id='||vphanvung_id||'
                minus
                select thuebao_id --Loại bỏ thuê bao ko phải GPON
                from 
                  css.db_adsl partition for('||vphanvung_id||') a,
                  css.port partition for('||vphanvung_id||') b,
                  css.dslam partition for('||vphanvung_id||') c
                where
                  a.port_id=b.port_id
                  and b.dslam_id=c.dslam_id
                  and c.loaitbi_id<>3 
              )
              select 
                '''||r_matinh||''' ma_tinh,ma_tb,ten_tb,diachi_ld,b.kinhdo_ld,b.vido_ld,
                (
                  select LISTAGG(ten_nv, '', '') WITHIN GROUP (ORDER BY ten_nv) 
                  from admin.nhanvien nv,css.khuvuc_nv kv
                  where nv.nhanvien_id=kv.nhanvien_id
                    and kv.khuvuc_id=c.khuvuc_id
                    and kv.loaikv_id=4
                    and loainv_id=51
                    and nhiemvu=1
                    and nv.phanvung_id = '||vphanvung_id||'
                    and kv.phanvung_id = '||vphanvung_id||'
                ) ten_nv,e.ten_dv toql,g.ten_dv ttvt
              from 
                css.db_thuebao partition for('||vphanvung_id||') a,
                css.diachi_tb partition for('||vphanvung_id||') b,
                css.dbtb_kv partition for('||vphanvung_id||') c,
                css.dbtb_dv partition for('||vphanvung_id||') d,
                admin.donvi e,
                admin.donvi g
              where 
                a.thuebao_id=b.thuebao_id
                and a.thuebao_id=c.thuebao_id(+)
                and c.loaikv_id(+)=4
                and c.kieukv_id(+)=2
                and a.thuebao_id = d.thuebao_id(+)
                and d.loaidv_id(+) = 5
                and d.kieudv_id(+) = 2
                and d.donvi_id = e.donvi_id(+)
                and a.donvi_id = g.donvi_id(+)
                and a.thuebao_id in(
                  select thuebao_id from all_tb
                  minus
                  select thuebao_id from dhsx.dbtb_sp2 partition for('||vphanvung_id||')                  
                )';
    dbms_output.put_line(v_sql); 
    ELSE
        v_sql := '
		with all_tb as(
			select thuebao_id from css.db_thuebao partition for('||vphanvung_id||') where loaitb_id=58 and trangthaitb_id=1
			minus 
			select thuebao_id from css.db_bancheo where loai_bc=1 and phanvung_id='||vphanvung_id||'
			minus
			select thuebao_id --Loại bỏ thuê bao ko phải GPON
			from 
				css.db_adsl partition for('||vphanvung_id||') a,
				css.port partition for('||vphanvung_id||') b,
				css.dslam partition for('||vphanvung_id||') c
			where
				a.port_id=b.port_id
				and b.dslam_id=c.dslam_id
				and c.loaitbi_id<>3 
		)
              select 
                '''||r_matinh||''' ma_tinh,ma_tb,ten_tb,diachi_ld,b.kinhdo_ld,b.vido_ld,
                (
                  select LISTAGG(ten_nv, '', '') WITHIN GROUP (ORDER BY ten_nv) 
                  from admin.nhanvien nv,css.khuvuc_nv kv
                  where nv.nhanvien_id=kv.nhanvien_id
                    and kv.khuvuc_id=c.khuvuc_id
                    and kv.loaikv_id=4
                    and loainv_id=51
                    and nhiemvu=1
                    and nv.phanvung_id = '||vphanvung_id||'
                    and kv.phanvung_id = '||vphanvung_id||'
                ) ten_nv,e.ten_dv toql,g.ten_dv ttvt
              from 
                css.db_thuebao partition for('||vphanvung_id||') a,
                css.diachi_tb partition for('||vphanvung_id||') b,
                css.dbtb_kv partition for('||vphanvung_id||') c,
                css.dbtb_dv partition for('||vphanvung_id||') d,
                admin.donvi e,
                admin.donvi g
              where 
                a.thuebao_id=b.thuebao_id
                and a.thuebao_id=c.thuebao_id(+)
                and c.loaikv_id(+)=4
                and c.kieukv_id(+)=2
                and a.thuebao_id = d.thuebao_id(+)
                and d.loaidv_id(+) = 5
                and d.kieudv_id(+) = 2
                and d.donvi_id = e.donvi_id(+)
                and a.donvi_id = g.donvi_id(+)
                and a.donvi_id= '||vttvt_id||'
                and a.thuebao_id in(
                  select thuebao_id from all_tb
                  minus
                  select thuebao_id from dhsx.dbtb_sp2 partition for('||vphanvung_id||')                  
                )';
      dbms_output.put_line(v_sql); 
    END IF;              
    OPEN returnds FOR v_sql;       
END;
END;