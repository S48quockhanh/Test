procedure SP_BC_TINH_BSS_124018
	(
		vphanvung_id in number,
		vtrungtam_id in number,
		vto_id in number,
		vnhanvien_id in number,
		vreturn out sys_refcursor
	)
	is
		str varchar2(5000);
	begin
		str:='
		with cap2 as
		(
			select dvc.ten_dv tentrungtam,
				dv.ten_dv tento,
				nv.ten_nv ,
				a.portvl_id,
				b.ketcuoi_id idct2 ,
				''Splitter cấp 2'' cap_sp2,
				b.kyhieu kyhieu2,
				b.diachi,
				b.kinhdo,
				b.vido
			from cabman.port_gpon_sp partition for({?vphanvung_id}) a,
				cabman.ketcuoi  partition for({?vphanvung_id}) b ,
				cabman.ql_ketcuoi  partition for({?vphanvung_id}) ql ,
				admin.nhanvien nv ,
				admin.donvi dv , admin.donvi dvc
			where cap_sp=2
				and a.ketcuoi_id=b.ketcuoi_id
				and  a.ketcuoi_id=ql.ketcuoi_id(+)
				and b.donvi_id=dv.donvi_id
				and dv.donvi_cha_id=dvc.donvi_id
				and ql.nhanvien_id=nv.nhanvien_id(+)
				and a.phanvung_id={?vphanvung_id}
				and b.phanvung_id={?vphanvung_id}
				and ql.phanvung_id(+)={?vphanvung_id}
				and decode('||vtrungtam_id||',0,0,dvc.donvi_id)='||vtrungtam_id||'
				and decode('||vto_id||',0,0,b.donvi_id)='||vto_id||'
				and decode('||vnhanvien_id||',0,0,ql.nhanvien_id)='||vnhanvien_id||'
		),
		cap1 as(
			select a.portvl_id,
				b.ketcuoi_id idct1 ,
				''Splitter cấp 1'' cap_sp1,
				b.kyhieu kyhieu_kcc,
				kcc.ketcuoi_id idct_kc_cha,
				kcc.kyhieu kyhieu_kc_cha,
				case when kcc.cap_sp=1 then ''Splitter cấp 1'' else ''Splitter cấp 2'' end cap_sp_cha,
				kcc.diachi diachi_cha,
				kcc.kinhdo  kinhdo_cha,
				kcc.vido  vido_cha
			 from cabman.port_gpon_sp partition for({?vphanvung_id}) a,
				cabman.ketcuoi  partition for({?vphanvung_id}) b ,
				cabman.ketcuoi partition for({?vphanvung_id}) kcc
			 where b.cap_sp=1
				and a.ketcuoi_id=b.ketcuoi_id
				and b.ketcuoi_cha_id=kcc.ketcuoi_id(+)
				and a.phanvung_id={?vphanvung_id}
				and b.phanvung_id={?vphanvung_id}
				and kcc.phanvung_id(+)={?vphanvung_id}
		)

		select
		    c2.tentrungtam ,
			c2.tento,
			CABMAN.CABMANV2.LAY_TEN_THIETBI({?vphanvung_id},10,port_gpon.cardgp_id)||''/''||port_gpon.vitri  port_olt,
			c2.ten_nv,
			to_char(c1.idct1)idct1 ,
			c1.kyhieu_kcc,
			'' '' capdivao_s1,
			1 soidivao_s1,
			c1.cap_sp1,
			to_char(c1.idct_kc_cha) idct_kc_cha,
			c1.kyhieu_kc_cha,
			c1.cap_sp_cha,
			c1.diachi_cha,
			to_char(c1.kinhdo_cha) long_cha,
			to_char(c1.vido_cha) lat_cha,
			to_char(c2.idct2)idct2 ,
			c2.cap_sp2,
			c2.kyhieu2,
			c2.diachi diachi_c2,
			to_char(c2.kinhdo) long_c2,
			to_char(c2.vido) lat_c2
		from cap1 c1, cap2 c2, ecms.port_gpon partition for({?vphanvung_id}) port_gpon
		where 
			c2.portvl_id=c1.portvl_id(+)
			and c2.portvl_id=port_gpon.portvl_id
		order by c2.tentrungtam, c2.tento, port_gpon.cardgp_id,port_gpon.vitri,c2.ten_nv';

		str:=replace(str,'{?vphanvung_id}',vphanvung_id);

		DBMS_OUTPUT.PUT_LINE(str);
		open vreturn for str;
	end;