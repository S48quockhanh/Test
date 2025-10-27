PROCEDURE SP_BC_KQ_CHUANHOA_MANG_ODF(
    vphanvung_id      in NUMBER,
    vphanloai_id in number,
    vttvt_id in number,
    returnds OUT SYS_REFCURSOR
  )IS
    v_sql   CLOB;
    v_temp varchar(1000);
  BEGIN
if vphanvung_id=8 then ----https://cntt.vnpt.vn/browse/BSS-127034
   v_temp := ' and  a.donvi_id not in (288008, 288010)';
else 
    v_temp := ' ';
end if;

  IF vphanloai_id = 0 THEN
    v_sql := '
    select
      (select tentinh from css.tinh where phanvung_id='||vphanvung_id||') tinh,
      tong_tb,
      co_s2,round(co_s2/tong_tb*100,2) tyle_co_s2,
      tong_tb-co_s2 ko_co_s2
    from
    (
      with all_tb as(
        select a.thuebao_id from css.db_thuebao partition for('||vphanvung_id||') a where a.loaitb_id=58 and a.trangthaitb_id=1            
                '||v_temp ||'
           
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
      ),
      co_ketnoi_s2 as(
        select thuebao_id from dhsx.dbtb_sp2 partition for('||vphanvung_id||')
      )
      select
        (select count(1) from all_tb) tong_tb,
        (select count(1) from co_ketnoi_s2 a,all_tb b where a.thuebao_id=b.thuebao_id) co_s2
      from dual
    )';
    dbms_output.put_line(v_sql);
 ELSIF vttvt_id = 0 THEN
    v_sql := '
    SELECT
    NVL(b.ten_dv,''KXĐ'') AS tinh,
    tong_tb,
    COALESCE(co_s2, 0) AS co_s2,
    ROUND(COALESCE(co_s2, 0)/tong_tb*100, 2) AS tyle_co_s2,
    tong_tb - COALESCE(co_s2, 0) AS ko_co_s2
    FROM (
        WITH all_tb AS (
            SELECT 
                a.donvi_id AS ttvt_id, 
                a.thuebao_id 
            FROM css.db_thuebao PARTITION FOR ('||vphanvung_id||') a
            WHERE a.loaitb_id = 58 
                AND trangthaitb_id = 1
                '||v_temp ||'
                AND NOT EXISTS (
                    SELECT 1 
                    FROM css.db_bancheo bc 
                    WHERE bc.thuebao_id = a.thuebao_id
                        AND bc.loai_bc = 1
                        AND bc.phanvung_id = '||vphanvung_id||'
                )
               AND NOT EXISTS  (
                select 1 --Loại bỏ thuê bao ko phải GPON
                from 
                  css.db_adsl partition for('||vphanvung_id||') a1,
                  css.port partition for('||vphanvung_id||') b1,
                  css.dslam partition for('||vphanvung_id||') c1
                where
                  a1.port_id=b1.port_id
                  and b1.dslam_id=c1.dslam_id
                  and c1.loaitbi_id<>3 
                  and a1.thuebao_id = a.thuebao_id)
        ),
        co_s2_tb AS (
            SELECT 
                a.ttvt_id,
                COUNT(a.thuebao_id) AS co_s2
            FROM all_tb a
            INNER JOIN dhsx.dbtb_sp2 PARTITION FOR ('||vphanvung_id||') s2
                ON a.thuebao_id = s2.thuebao_id
            GROUP BY a.ttvt_id
        )
        SELECT
            tb.ttvt_id,
            COUNT(tb.thuebao_id) AS tong_tb,
            s2.co_s2
        FROM all_tb tb
        LEFT JOIN co_s2_tb s2 ON tb.ttvt_id = s2.ttvt_id
        GROUP BY tb.ttvt_id, s2.co_s2
    ) a
    LEFT JOIN admin.donvi b 
        ON a.ttvt_id = b.donvi_id AND b.phanvung_id = '||vphanvung_id||'';
    dbms_output.put_line(v_sql);   
 ELSE
    v_sql := '
    SELECT
    NVL(b.ten_dv,''KXĐ'') AS tinh,
    tong_tb,
    COALESCE(co_s2, 0) AS co_s2,
    ROUND(COALESCE(co_s2, 0)/tong_tb*100, 2) AS tyle_co_s2,
    tong_tb - COALESCE(co_s2, 0) AS ko_co_s2
    FROM (
        WITH all_tb AS (
            SELECT 
                a.donvi_id AS ttvt_id, 
                a.thuebao_id 
            FROM css.db_thuebao PARTITION FOR ('||vphanvung_id||') a
            WHERE loaitb_id = 58 
                AND trangthaitb_id = 1
                '||v_temp ||'
                AND donvi_id = '||vttvt_id||'
                AND NOT EXISTS (
                    SELECT 1 
                    FROM css.db_bancheo bc 
                    WHERE bc.thuebao_id = a.thuebao_id
                        AND bc.loai_bc = 1
                        AND bc.phanvung_id = '||vphanvung_id||'
                )
                AND NOT EXISTS  (
                select 1 --Loại bỏ thuê bao ko phải GPON
                from 
                  css.db_adsl partition for('||vphanvung_id||') a1,
                  css.port partition for('||vphanvung_id||') b1,
                  css.dslam partition for('||vphanvung_id||') c1
                where
                  a1.port_id=b1.port_id
                  and b1.dslam_id=c1.dslam_id
                  and c1.loaitbi_id<>3 
                  and a1.thuebao_id = a.thuebao_id)
        ),
        co_s2_tb AS (
            SELECT 
                a.ttvt_id,
                COUNT(a.thuebao_id) AS co_s2
            FROM all_tb a
            INNER JOIN dhsx.dbtb_sp2 PARTITION FOR ('||vphanvung_id||') s2
                ON a.thuebao_id = s2.thuebao_id
            WHERE a.ttvt_id = '||vttvt_id||'
            GROUP BY a.ttvt_id
        )
        SELECT
            tb.ttvt_id,
            COUNT(tb.thuebao_id) AS tong_tb,
            s2.co_s2
        FROM all_tb tb
        LEFT JOIN co_s2_tb s2 ON tb.ttvt_id = s2.ttvt_id
        GROUP BY tb.ttvt_id, s2.co_s2
    ) a
    LEFT JOIN admin.donvi b 
        ON a.ttvt_id = b.donvi_id AND b.phanvung_id = '||vphanvung_id||'';
    dbms_output.put_line(v_sql);
 END IF;
    OPEN returnds FOR v_sql;
 END;