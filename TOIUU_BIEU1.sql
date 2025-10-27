-- Tạo bảng can_gh:
drop table report.t_bieu1_can_gh purge;
create global temporary table report.t_bieu1_can_gh (
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"MA_TB" VARCHAR2(200) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"PBH_ID" NUMBER(7,0),
	"DONVI_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"KHUVUC_ID" NUMBER(12,0)
) on commit delete rows;
create index report.idx_t_bieu1_can_gh_THUEBAO_ID on report.t_bieu1_can_gh(THUEBAO_ID);
create index report.idx_t_bieu1_can_gh_KHACHHANG_ID on report.t_bieu1_can_gh(KHACHHANG_ID);
--create index report.idx_t_bieu1_can_gh_THANHTOAN_ID on report.t_bieu1_can_gh(THANHTOAN_ID);
--create index report.idx_t_bieu1_can_gh_MA_TB on report.t_bieu1_can_gh(MA_TB);
--create index report.idx_t_bieu1_can_gh_NGAY_KTDC on report.t_bieu1_can_gh(NGAY_KTDC);
--create index report.idx_t_bieu1_can_gh_NGAY_INSERT on report.t_bieu1_can_gh(NGAY_INSERT);
--create index report.idx_t_bieu1_can_gh_PBH_ID on report.t_bieu1_can_gh(PBH_ID);
--create index report.idx_t_bieu1_can_gh_DONVI_ID on report.t_bieu1_can_gh(DONVI_ID);
--create index report.idx_t_bieu1_can_gh_MA_TT on report.t_bieu1_can_gh(MA_TT);
--create index report.idx_t_bieu1_can_gh_DOIVT_ID on report.t_bieu1_can_gh(DOIVT_ID);
--create index report.idx_t_bieu1_can_gh_KHUVUC_ID on report.t_bieu1_can_gh(KHUVUC_ID);

-- Tạo bảng gh_tcdc:
drop table report.t_bieu1_gh_tcdc purge;
create global temporary table report.t_bieu1_gh_tcdc (
	"THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
	"DICHVUVT_ID" NUMBER(5,0) NOT NULL ENABLE,
	"LOAITB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"CONGVAN_ID" NUMBER(15,0),
	"NGAY_DK" DATE NOT NULL ENABLE,
	"RKM_ID" NUMBER,
	"NGAY_BDDC" DATE,
	"NGAY_KTDC" DATE,
	"NGAY_HUY" DATE,
	"NGAY_THOAI" DATE,
	"NGAY_KTDC_TT" DATE,
	"TT_TCDC" NUMBER,
	"NGUONDB" CHAR(9),
	"HIEULUC" NUMBER(1,0) NOT NULL ENABLE,
	"TTDC_ID" NUMBER(1,0) NOT NULL ENABLE,
	"CUOC_DC" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_HUY" NUMBER(8,0),
	"THANG_BD" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_KT" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_BD_MG" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_KT_MG" NUMBER(12,0) NOT NULL ENABLE,
	"CHITIETKM_ID" NUMBER,
	"SOTHANG" NUMBER(4,0) NOT NULL ENABLE,
	"TEN_KM" VARCHAR2(500) NOT NULL ENABLE,
	"TEN_CTKM" VARCHAR2(500) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bieu1_gh_tcdc_THUEBAO_ID on report.t_bieu1_gh_tcdc(THUEBAO_ID);
--create index report.idx_t_bieu1_gh_tcdc_DICHVUVT_ID on report.t_bieu1_gh_tcdc(DICHVUVT_ID);
--create index report.idx_t_bieu1_gh_tcdc_LOAITB_ID on report.t_bieu1_gh_tcdc(LOAITB_ID);
--create index report.idx_t_bieu1_gh_tcdc_CONGVAN_ID on report.t_bieu1_gh_tcdc(CONGVAN_ID);
--create index report.idx_t_bieu1_gh_tcdc_NGAY_DK on report.t_bieu1_gh_tcdc(NGAY_DK);
--create index report.idx_t_bieu1_gh_tcdc_RKM_ID on report.t_bieu1_gh_tcdc(RKM_ID);
--create index report.idx_t_bieu1_gh_tcdc_NGAY_BDDC on report.t_bieu1_gh_tcdc(NGAY_BDDC);
--create index report.idx_t_bieu1_gh_tcdc_NGAY_KTDC on report.t_bieu1_gh_tcdc(NGAY_KTDC);
--create index report.idx_t_bieu1_gh_tcdc_NGAY_HUY on report.t_bieu1_gh_tcdc(NGAY_HUY);
--create index report.idx_t_bieu1_gh_tcdc_NGAY_THOAI on report.t_bieu1_gh_tcdc(NGAY_THOAI);
--create index report.idx_t_bieu1_gh_tcdc_NGAY_KTDC_TT on report.t_bieu1_gh_tcdc(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_gh_tcdc_TTDC_ID on report.t_bieu1_gh_tcdc(TTDC_ID);
--create index report.idx_t_bieu1_gh_tcdc_CHITIETKM_ID on report.t_bieu1_gh_tcdc(CHITIETKM_ID);

-- Tạo bảng gh_tckm:
drop table report.t_bieu1_gh_tckm purge;
create global temporary table report.t_bieu1_gh_tckm (
	"THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
	"DICHVUVT_ID" NUMBER(5,0) NOT NULL ENABLE,
	"LOAITB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"CONGVAN_ID" NUMBER(15,0) NOT NULL ENABLE,
	"NGAY_DK" DATE,
	"RKM_ID" NUMBER(12,0) NOT NULL ENABLE,
	"NGAY_BDDC" DATE,
	"NGAY_KTDC" DATE,
	"NGAY_HUY" DATE,
	"NGAY_THOAI" DATE,
	"NGAY_KTDC_TT" DATE,
	"TT_TCKM" NUMBER,
	"NGUONDB" CHAR(14),
	"HIEULUC" NUMBER(1,0) NOT NULL ENABLE,
	"TTDC_ID" NUMBER(1,0),
	"DATCOC_CSD" NUMBER(12,0),
	"THANG_HUY" NUMBER(8,0),
	"THANG_BD" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_KT" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_BDDC" NUMBER(12,0) NOT NULL ENABLE,
	"THANG_KTDC" NUMBER(12,0) NOT NULL ENABLE,
	"CHITIETKM_ID" NUMBER(5,0) NOT NULL ENABLE,
	"SOTHANG" NUMBER(4,0) NOT NULL ENABLE,
	"TEN_KM" VARCHAR2(500) NOT NULL ENABLE,
	"TEN_CTKM" VARCHAR2(500) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bieu1_gh_tckm_THUEBAO_ID on report.t_bieu1_gh_tckm(THUEBAO_ID);
--create index report.idx_t_bieu1_gh_tckm_DICHVUVT_ID on report.t_bieu1_gh_tckm(DICHVUVT_ID);
--create index report.idx_t_bieu1_gh_tckm_LOAITB_ID on report.t_bieu1_gh_tckm(LOAITB_ID);
--create index report.idx_t_bieu1_gh_tckm_CONGVAN_ID on report.t_bieu1_gh_tckm(CONGVAN_ID);
--create index report.idx_t_bieu1_gh_tckm_NGAY_DK on report.t_bieu1_gh_tckm(NGAY_DK);
--create index report.idx_t_bieu1_gh_tckm_RKM_ID on report.t_bieu1_gh_tckm(RKM_ID);
--create index report.idx_t_bieu1_gh_tckm_NGAY_BDDC on report.t_bieu1_gh_tckm(NGAY_BDDC);
--create index report.idx_t_bieu1_gh_tckm_NGAY_KTDC on report.t_bieu1_gh_tckm(NGAY_KTDC);
--create index report.idx_t_bieu1_gh_tckm_NGAY_HUY on report.t_bieu1_gh_tckm(NGAY_HUY);
--create index report.idx_t_bieu1_gh_tckm_NGAY_THOAI on report.t_bieu1_gh_tckm(NGAY_THOAI);
--create index report.idx_t_bieu1_gh_tckm_NGAY_KTDC_TT on report.t_bieu1_gh_tckm(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_gh_tckm_TTDC_ID on report.t_bieu1_gh_tckm(TTDC_ID);
--create index report.idx_t_bieu1_gh_tckm_CHITIETKM_ID on report.t_bieu1_gh_tckm(CHITIETKM_ID);

-- Tạo bảng gh_thanhcong:
drop table report.t_bieu1_gh_thanhcong purge;
create global temporary table report.t_bieu1_gh_thanhcong (
	"THUEBAO_ID" NUMBER(12,0),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"CONGVAN_ID" NUMBER(15,0),
	"NGAY_DK" DATE,
	"RKM_ID" NUMBER,
	"NGAY_BDDC" DATE,
	"NGAY_KTDC" DATE,
	"NGAY_HUY" DATE,
	"NGAY_THOAI" DATE,
	"NGAY_KTDC_TT" DATE,
	"TT_TCDC" NUMBER,
	"NGUONDB" VARCHAR2(14),
	"HIEULUC" NUMBER(1,0),
	"TTDC_ID" NUMBER(1,0),
	"CUOC_DC" NUMBER(12,0),
	"THANG_HUY" NUMBER(8,0),
	"THANG_BD" NUMBER(12,0),
	"THANG_KT" NUMBER(12,0),
	"THANG_BD_MG" NUMBER(12,0),
	"THANG_KT_MG" NUMBER(12,0),
	"CHITIETKM_ID" NUMBER,
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500)
) on commit delete rows;
create index report.idx_t_bieu1_gh_thanhcong_THUEBAO_ID on report.t_bieu1_gh_thanhcong(THUEBAO_ID);
--create index report.idx_t_bieu1_gh_thanhcong_DICHVUVT_ID on report.t_bieu1_gh_thanhcong(DICHVUVT_ID);
--create index report.idx_t_bieu1_gh_thanhcong_LOAITB_ID on report.t_bieu1_gh_thanhcong(LOAITB_ID);
--create index report.idx_t_bieu1_gh_thanhcong_CONGVAN_ID on report.t_bieu1_gh_thanhcong(CONGVAN_ID);
--create index report.idx_t_bieu1_gh_thanhcong_NGAY_DK on report.t_bieu1_gh_thanhcong(NGAY_DK);
--create index report.idx_t_bieu1_gh_thanhcong_RKM_ID on report.t_bieu1_gh_thanhcong(RKM_ID);
--create index report.idx_t_bieu1_gh_thanhcong_NGAY_BDDC on report.t_bieu1_gh_thanhcong(NGAY_BDDC);
--create index report.idx_t_bieu1_gh_thanhcong_NGAY_KTDC on report.t_bieu1_gh_thanhcong(NGAY_KTDC);
--create index report.idx_t_bieu1_gh_thanhcong_NGAY_HUY on report.t_bieu1_gh_thanhcong(NGAY_HUY);
--create index report.idx_t_bieu1_gh_thanhcong_NGAY_THOAI on report.t_bieu1_gh_thanhcong(NGAY_THOAI);
--create index report.idx_t_bieu1_gh_thanhcong_NGAY_KTDC_TT on report.t_bieu1_gh_thanhcong(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_gh_thanhcong_TTDC_ID on report.t_bieu1_gh_thanhcong(TTDC_ID);
--create index report.idx_t_bieu1_gh_thanhcong_CHITIETKM_ID on report.t_bieu1_gh_thanhcong(CHITIETKM_ID);


--select * from report.t_bieu1_ghtt;
-- Tạo bảng ghtt:
drop table report.t_bieu1_ghtt purge;
create global temporary table report.t_bieu1_ghtt (
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"PBH_ID" NUMBER(7,0),
	"DONVI_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"KHUVUC_ID" NUMBER(12,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"HIEULUC" NUMBER(1,0),
	"TIEN_DC" NUMBER(12,0),
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"CHUQUAN_ID" NUMBER(12,0),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"NGAY_KTDC_TT" DATE
) on commit delete rows;
create index report.idx_t_bieu1_ghtt_THUEBAO_ID on report.t_bieu1_ghtt(THUEBAO_ID);
create index report.idx_t_bieu1_ghtt_KHACHHANG_ID on report.t_bieu1_ghtt(KHACHHANG_ID);
--create index report.idx_t_bieu1_ghtt_THANHTOAN_ID on report.t_bieu1_ghtt(THANHTOAN_ID);
--create index report.idx_t_bieu1_ghtt_MA_TB on report.t_bieu1_ghtt(MA_TB);
--create index report.idx_t_bieu1_ghtt_NGAY_KTDC on report.t_bieu1_ghtt(NGAY_KTDC);
--create index report.idx_t_bieu1_ghtt_NGAY_INSERT on report.t_bieu1_ghtt(NGAY_INSERT);
--create index report.idx_t_bieu1_ghtt_PBH_ID on report.t_bieu1_ghtt(PBH_ID);
--create index report.idx_t_bieu1_ghtt_DONVI_ID on report.t_bieu1_ghtt(DONVI_ID);
--create index report.idx_t_bieu1_ghtt_MA_TT on report.t_bieu1_ghtt(MA_TT);
--create index report.idx_t_bieu1_ghtt_DOIVT_ID on report.t_bieu1_ghtt(DOIVT_ID);
--create index report.idx_t_bieu1_ghtt_KHUVUC_ID on report.t_bieu1_ghtt(KHUVUC_ID);
--create index report.idx_t_bieu1_ghtt_NGAY_DK_SAU on report.t_bieu1_ghtt(NGAY_DK_SAU);
--create index report.idx_t_bieu1_ghtt_NGAY_BDDC_SAU on report.t_bieu1_ghtt(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_ghtt_NGAY_KTDC_SAU on report.t_bieu1_ghtt(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_ghtt_NGAY_HUY_SAU on report.t_bieu1_ghtt(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_ghtt_NGAY_THOAI_SAU on report.t_bieu1_ghtt(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_ghtt_TRANGTHAITB_ID on report.t_bieu1_ghtt(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_ghtt_NGAY_TD on report.t_bieu1_ghtt(NGAY_TD);
--create index report.idx_t_bieu1_ghtt_CHUQUAN_ID on report.t_bieu1_ghtt(CHUQUAN_ID);
--create index report.idx_t_bieu1_ghtt_DICHVUVT_ID on report.t_bieu1_ghtt(DICHVUVT_ID);
--create index report.idx_t_bieu1_ghtt_LOAITB_ID on report.t_bieu1_ghtt(LOAITB_ID);
--create index report.idx_t_bieu1_ghtt_NGAY_KTDC_TT on report.t_bieu1_ghtt(NGAY_KTDC_TT);

-- Tạo bảng dv_ttkd:
drop table report.t_bieu1_dv_ttkd purge;
create global temporary table report.t_bieu1_dv_ttkd (
	"DONVI_ID" NUMBER(8,0) NOT NULL ENABLE,
	"KHOI" NUMBER,
	"TEN_DV" VARCHAR2(500) NOT NULL ENABLE,
	"MA_DV" VARCHAR2(50) NOT NULL ENABLE,
	"DONVI_CHA_ID" NUMBER(8,0)
) on commit delete rows;
create index report.idx_t_bieu1_dv_ttkd_DONVI_ID on report.t_bieu1_dv_ttkd(DONVI_ID);
--create index report.idx_t_bieu1_dv_ttkd_MA_DV on report.t_bieu1_dv_ttkd(MA_DV);
--create index report.idx_t_bieu1_dv_ttkd_DONVI_CHA_ID on report.t_bieu1_dv_ttkd(DONVI_CHA_ID);

-- Tạo bảng dv_vttp:
drop table report.t_bieu1_dv_vttp purge;
create global temporary table report.t_bieu1_dv_vttp (
	"DONVI_ID" NUMBER(8,0),
	"KHOI" NUMBER,
	"TEN_DV" VARCHAR2(500),
	"MA_DV" VARCHAR2(50),
	"DONVI_CHA_ID" NUMBER(8,0)
) on commit delete rows;
create index report.idx_t_bieu1_dv_vttp_DONVI_ID on report.t_bieu1_dv_vttp(DONVI_ID);
--create index report.idx_t_bieu1_dv_vttp_MA_DV on report.t_bieu1_dv_vttp(MA_DV);
--create index report.idx_t_bieu1_dv_vttp_DONVI_CHA_ID on report.t_bieu1_dv_vttp(DONVI_CHA_ID);

-- Tạo bảng dv_tthtkh:
drop table report.t_bieu1_dv_tthtkh purge;
create global temporary table report.t_bieu1_dv_tthtkh (
	"DONVI_ID" NUMBER(8,0) NOT NULL ENABLE,
	"KHOI" NUMBER,
	"TEN_DV" VARCHAR2(500) NOT NULL ENABLE,
	"MA_DV" VARCHAR2(50) NOT NULL ENABLE,
	"DONVI_CHA_ID" NUMBER(8,0)
) on commit delete rows;
create index report.idx_t_bieu1_dv_tthtkh_DONVI_ID on report.t_bieu1_dv_tthtkh(DONVI_ID);
--create index report.idx_t_bieu1_dv_tthtkh_MA_DV on report.t_bieu1_dv_tthtkh(MA_DV);
--create index report.idx_t_bieu1_dv_tthtkh_DONVI_CHA_ID on report.t_bieu1_dv_tthtkh(DONVI_CHA_ID);

-- Tạo bảng dvth:
drop table report.t_bieu1_dvth purge;
create global temporary table report.t_bieu1_dvth (
	"DONVI_ID" NUMBER(8,0),
	"KHOI" NUMBER,
	"TEN_DV" VARCHAR2(500),
	"MA_DV" VARCHAR2(50),
	"DONVI_CHA_ID" NUMBER(8,0)
) on commit delete rows;
create index report.idx_t_bieu1_dvth_DONVI_ID on report.t_bieu1_dvth(DONVI_ID);
--create index report.idx_t_bieu1_dvth_MA_DV on report.t_bieu1_dvth(MA_DV);
--create index report.idx_t_bieu1_dvth_DONVI_CHA_ID on report.t_bieu1_dvth(DONVI_CHA_ID);

-- Tạo bảng nvdv:
drop table report.t_bieu1_nvdv purge;
create global temporary table report.t_bieu1_nvdv (
	"NHANVIEN_ID" NUMBER(10,0),
	"PBH_ID" NUMBER(8,0),
	"MADV_PBH" VARCHAR2(50),
	"TEN_PBH" VARCHAR2(500),
	"TOBH_ID" NUMBER(8,0),
	"MADV_TOBH" VARCHAR2(50),
	"TEN_TOBH" VARCHAR2(500),
	"KHOI" NUMBER,
	"ND_IPCC" NUMBER,
	"MA_NV" VARCHAR2(30),
	"TEN_NV" VARCHAR2(250),
	"DONVI_ID" NUMBER(8,0),
	"DONVI_ID_NV" NUMBER(10,0)
) on commit delete rows;
create index report.idx_t_bieu1_nvdv_NHANVIEN_ID on report.t_bieu1_nvdv(NHANVIEN_ID);
--create index report.idx_t_bieu1_nvdv_PBH_ID on report.t_bieu1_nvdv(PBH_ID);
--create index report.idx_t_bieu1_nvdv_TOBH_ID on report.t_bieu1_nvdv(TOBH_ID);
--create index report.idx_t_bieu1_nvdv_MA_NV on report.t_bieu1_nvdv(MA_NV);
--create index report.idx_t_bieu1_nvdv_DONVI_ID on report.t_bieu1_nvdv(DONVI_ID);

-- Tạo bảng hdtb:
drop table report.t_bieu1_hdtb purge;
create global temporary table report.t_bieu1_hdtb (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0)
) on commit delete rows;
--create index report.idx_t_bieu1_hdtb_TTHD_ID on report.t_bieu1_hdtb(TTHD_ID);
create index report.idx_t_bieu1_hdtb_HDTB_ID on report.t_bieu1_hdtb(HDTB_ID);
create index report.idx_t_bieu1_hdtb_HDKH_ID on report.t_bieu1_hdtb(HDKH_ID);
--create index report.idx_t_bieu1_hdtb_KIEULD_ID on report.t_bieu1_hdtb(KIEULD_ID);
--create index report.idx_t_bieu1_hdtb_MA_GD on report.t_bieu1_hdtb(MA_GD);
--create index report.idx_t_bieu1_hdtb_LOAIHD_ID on report.t_bieu1_hdtb(LOAIHD_ID);
--create index report.idx_t_bieu1_hdtb_NGAY_TT on report.t_bieu1_hdtb(NGAY_TT);
--create index report.idx_t_bieu1_hdtb_NGAY_HT on report.t_bieu1_hdtb(NGAY_HT);
--create index report.idx_t_bieu1_hdtb_NGAY_TAO_DH on report.t_bieu1_hdtb(NGAY_TAO_DH);
--create index report.idx_t_bieu1_hdtb_CTV_ID on report.t_bieu1_hdtb(CTV_ID);
--create index report.idx_t_bieu1_hdtb_NGAY_INS on report.t_bieu1_hdtb(NGAY_INS);
create index report.idx_t_bieu1_hdtb_THUEBAO_ID on report.t_bieu1_hdtb(THUEBAO_ID);
--create index report.idx_t_bieu1_hdtb_MA_TB on report.t_bieu1_hdtb(MA_TB);
create index report.idx_t_bieu1_hdtb_KHACHHANG_ID on report.t_bieu1_hdtb(KHACHHANG_ID);
--create index report.idx_t_bieu1_hdtb_TRANGTHAITB_ID on report.t_bieu1_hdtb(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_hdtb_NGAY_KTDC_TT on report.t_bieu1_hdtb(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_hdtb_LOAITB_ID on report.t_bieu1_hdtb(LOAITB_ID);

-- Tạo bảng tt_donhang:
drop table report.t_bieu1_tt_donhang purge;
create global temporary table report.t_bieu1_tt_donhang (
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"PHIEUTT_ID" NUMBER(15,0) NOT NULL ENABLE,
	"HT_TRA_ID" NUMBER(3,0),
	"KENHTHU_ID" NUMBER(22,0),
	"MANV_THUNGAN" VARCHAR2(30),
	"TENNV_THUNGAN" VARCHAR2(250),
	"NGAY_TT_THUTIEN" DATE,
	"TIEN_TAMTHU" NUMBER,
	"PHI_TTN" NUMBER,
	"TIEN_DATCOC" NUMBER,
	"TT_THANHTOAN" VARCHAR2(13)
) on commit delete rows;
create index report.idx_t_bieu1_tt_donhang_HDTB_ID on report.t_bieu1_tt_donhang(HDTB_ID);
create index report.idx_t_bieu1_tt_donhang_PHIEUTT_ID on report.t_bieu1_tt_donhang(PHIEUTT_ID);
--create index report.idx_t_bieu1_tt_donhang_HT_TRA_ID on report.t_bieu1_tt_donhang(HT_TRA_ID);
--create index report.idx_t_bieu1_tt_donhang_KENHTHU_ID on report.t_bieu1_tt_donhang(KENHTHU_ID);
--create index report.idx_t_bieu1_tt_donhang_NGAY_TT_THUTIEN on report.t_bieu1_tt_donhang(NGAY_TT_THUTIEN);

-- Tạo bảng hen_tt_donhang:
drop table report.t_bieu1_hen_tt_donhang purge;
create global temporary table report.t_bieu1_hen_tt_donhang (
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"PHIEUTT_ID" NUMBER(15,0) NOT NULL ENABLE,
	"HT_TRA_ID" NUMBER(3,0),
	"KENHTHU_ID" NUMBER(22,0),
	"MANV_THUNGAN" VARCHAR2(30),
	"TENNV_THUNGAN" VARCHAR2(250),
	"NGAY_TT_THUTIEN" DATE,
	"TIEN_TAMTHU" NUMBER,
	"PHI_TTN" NUMBER,
	"TIEN_DATCOC" NUMBER,
	"TT_THANHTOAN" VARCHAR2(13),
	"NGAY_HEN" DATE,
	"KQ_DUYET_HEN_TT" NUMBER(5,0),
	"NGUOIDUYET_ID" NUMBER(20,0),
	"HT_TRA" VARCHAR2(500),
	"KENH_THU" VARCHAR2(300),
	"MA_NV" VARCHAR2(30),
	"TEN_NV" VARCHAR2(250),
	"TT_PTT" NUMBER
) on commit delete rows;
create index report.idx_t_bieu1_hen_tt_donhang_HDTB_ID on report.t_bieu1_hen_tt_donhang(HDTB_ID);
create index report.idx_t_bieu1_hen_tt_donhang_PHIEUTT_ID on report.t_bieu1_hen_tt_donhang(PHIEUTT_ID);
--create index report.idx_t_bieu1_hen_tt_donhang_HT_TRA_ID on report.t_bieu1_hen_tt_donhang(HT_TRA_ID);
--create index report.idx_t_bieu1_hen_tt_donhang_KENHTHU_ID on report.t_bieu1_hen_tt_donhang(KENHTHU_ID);
--create index report.idx_t_bieu1_hen_tt_donhang_NGAY_TT_THUTIEN on report.t_bieu1_hen_tt_donhang(NGAY_TT_THUTIEN);
--create index report.idx_t_bieu1_hen_tt_donhang_NGAY_HEN on report.t_bieu1_hen_tt_donhang(NGAY_HEN);
--create index report.idx_t_bieu1_hen_tt_donhang_NGUOIDUYET_ID on report.t_bieu1_hen_tt_donhang(NGUOIDUYET_ID);
--create index report.idx_t_bieu1_hen_tt_donhang_MA_NV on report.t_bieu1_hen_tt_donhang(MA_NV);

-- Tạo bảng hd_ttgh_thanhcong:
drop table report.t_bieu1_hd_ttgh_thanhcong purge;
create global temporary table report.t_bieu1_hd_ttgh_thanhcong (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0),
	"THUEBAO_DC_ID" NUMBER(12,0),
	"CHITIETKM_ID" NUMBER(12,0),
	"SMS" NUMBER,
	"FILE_COC" VARCHAR2(14),
	"TOCDO_ID" NUMBER(10,0),
	"TT_HDTC" NUMBER,
	"TIEN_DATCOC" NUMBER,
	"NGAY_TT_THUTIEN" DATE
) on commit delete rows;
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_TTHD_ID on report.t_bieu1_hd_ttgh_thanhcong(TTHD_ID);
create index report.idx_t_bieu1_hd_ttgh_thanhcong_HDTB_ID on report.t_bieu1_hd_ttgh_thanhcong(HDTB_ID);
create index report.idx_t_bieu1_hd_ttgh_thanhcong_HDKH_ID on report.t_bieu1_hd_ttgh_thanhcong(HDKH_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_KIEULD_ID on report.t_bieu1_hd_ttgh_thanhcong(KIEULD_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_MA_GD on report.t_bieu1_hd_ttgh_thanhcong(MA_GD);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_LOAIHD_ID on report.t_bieu1_hd_ttgh_thanhcong(LOAIHD_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_NGAY_TT on report.t_bieu1_hd_ttgh_thanhcong(NGAY_TT);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_NGAY_HT on report.t_bieu1_hd_ttgh_thanhcong(NGAY_HT);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_NGAY_TAO_DH on report.t_bieu1_hd_ttgh_thanhcong(NGAY_TAO_DH);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_CTV_ID on report.t_bieu1_hd_ttgh_thanhcong(CTV_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_NGAY_INS on report.t_bieu1_hd_ttgh_thanhcong(NGAY_INS);
create index report.idx_t_bieu1_hd_ttgh_thanhcong_THUEBAO_ID on report.t_bieu1_hd_ttgh_thanhcong(THUEBAO_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_MA_TB on report.t_bieu1_hd_ttgh_thanhcong(MA_TB);
create index report.idx_t_bieu1_hd_ttgh_thanhcong_KHACHHANG_ID on report.t_bieu1_hd_ttgh_thanhcong(KHACHHANG_ID);
create index report.idx_t_bieu1_hd_ttgh_thanhcong_TRANGTHAITB_ID on report.t_bieu1_hd_ttgh_thanhcong(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_NGAY_KTDC_TT on report.t_bieu1_hd_ttgh_thanhcong(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_LOAITB_ID on report.t_bieu1_hd_ttgh_thanhcong(LOAITB_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_THUEBAO_DC_ID on report.t_bieu1_hd_ttgh_thanhcong(THUEBAO_DC_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_CHITIETKM_ID on report.t_bieu1_hd_ttgh_thanhcong(CHITIETKM_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_TOCDO_ID on report.t_bieu1_hd_ttgh_thanhcong(TOCDO_ID);
--create index report.idx_t_bieu1_hd_ttgh_thanhcong_NGAY_TT_THUTIEN on report.t_bieu1_hd_ttgh_thanhcong(NGAY_TT_THUTIEN);

-- Tạo bảng tly:
drop table report.t_bieu1_tly purge;
create global temporary table report.t_bieu1_tly (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0),
	"TT_HD" NUMBER
) on commit delete rows;
--create index report.idx_t_bieu1_tly_TTHD_ID on report.t_bieu1_tly(TTHD_ID);
create index report.idx_t_bieu1_tly_HDTB_ID on report.t_bieu1_tly(HDTB_ID);
create index report.idx_t_bieu1_tly_HDKH_ID on report.t_bieu1_tly(HDKH_ID);
--create index report.idx_t_bieu1_tly_KIEULD_ID on report.t_bieu1_tly(KIEULD_ID);
--create index report.idx_t_bieu1_tly_MA_GD on report.t_bieu1_tly(MA_GD);
--create index report.idx_t_bieu1_tly_LOAIHD_ID on report.t_bieu1_tly(LOAIHD_ID);
--create index report.idx_t_bieu1_tly_NGAY_TT on report.t_bieu1_tly(NGAY_TT);
--create index report.idx_t_bieu1_tly_NGAY_HT on report.t_bieu1_tly(NGAY_HT);
--create index report.idx_t_bieu1_tly_NGAY_TAO_DH on report.t_bieu1_tly(NGAY_TAO_DH);
--create index report.idx_t_bieu1_tly_CTV_ID on report.t_bieu1_tly(CTV_ID);
--create index report.idx_t_bieu1_tly_NGAY_INS on report.t_bieu1_tly(NGAY_INS);
create index report.idx_t_bieu1_tly_THUEBAO_ID on report.t_bieu1_tly(THUEBAO_ID);
--create index report.idx_t_bieu1_tly_MA_TB on report.t_bieu1_tly(MA_TB);
create index report.idx_t_bieu1_tly_KHACHHANG_ID on report.t_bieu1_tly(KHACHHANG_ID);
--create index report.idx_t_bieu1_tly_TRANGTHAITB_ID on report.t_bieu1_tly(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_tly_NGAY_KTDC_TT on report.t_bieu1_tly(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_tly_LOAITB_ID on report.t_bieu1_tly(LOAITB_ID);

-- Tạo bảng phieu_dd:
drop table report.t_bieu1_phieu_dd purge;
create global temporary table report.t_bieu1_phieu_dd (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0),
	"TT_HD" NUMBER,
	"PHIEU_TT" NUMBER
) on commit delete rows;
--create index report.idx_t_bieu1_phieu_dd_TTHD_ID on report.t_bieu1_phieu_dd(TTHD_ID);
create index report.idx_t_bieu1_phieu_dd_HDTB_ID on report.t_bieu1_phieu_dd(HDTB_ID);
create index report.idx_t_bieu1_phieu_dd_HDKH_ID on report.t_bieu1_phieu_dd(HDKH_ID);
--create index report.idx_t_bieu1_phieu_dd_KIEULD_ID on report.t_bieu1_phieu_dd(KIEULD_ID);
--create index report.idx_t_bieu1_phieu_dd_MA_GD on report.t_bieu1_phieu_dd(MA_GD);
--create index report.idx_t_bieu1_phieu_dd_LOAIHD_ID on report.t_bieu1_phieu_dd(LOAIHD_ID);
--create index report.idx_t_bieu1_phieu_dd_NGAY_TT on report.t_bieu1_phieu_dd(NGAY_TT);
--create index report.idx_t_bieu1_phieu_dd_NGAY_HT on report.t_bieu1_phieu_dd(NGAY_HT);
--create index report.idx_t_bieu1_phieu_dd_NGAY_TAO_DH on report.t_bieu1_phieu_dd(NGAY_TAO_DH);
--create index report.idx_t_bieu1_phieu_dd_CTV_ID on report.t_bieu1_phieu_dd(CTV_ID);
--create index report.idx_t_bieu1_phieu_dd_NGAY_INS on report.t_bieu1_phieu_dd(NGAY_INS);
create index report.idx_t_bieu1_phieu_dd_THUEBAO_ID on report.t_bieu1_phieu_dd(THUEBAO_ID);
--create index report.idx_t_bieu1_phieu_dd_MA_TB on report.t_bieu1_phieu_dd(MA_TB);
create index report.idx_t_bieu1_phieu_dd_KHACHHANG_ID on report.t_bieu1_phieu_dd(KHACHHANG_ID);
--create index report.idx_t_bieu1_phieu_dd_TRANGTHAITB_ID on report.t_bieu1_phieu_dd(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_phieu_dd_NGAY_KTDC_TT on report.t_bieu1_phieu_dd(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_phieu_dd_LOAITB_ID on report.t_bieu1_phieu_dd(LOAITB_ID);

-- Tạo bảng tamngung:
drop table report.t_bieu1_tamngung purge;
create global temporary table report.t_bieu1_tamngung (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0),
	"TT_HD" NUMBER,
	"PHIEU_TT" NUMBER
) on commit delete rows;
--create index report.idx_t_bieu1_tamngung_TTHD_ID on report.t_bieu1_tamngung(TTHD_ID);
create index report.idx_t_bieu1_tamngung_HDTB_ID on report.t_bieu1_tamngung(HDTB_ID);
create index report.idx_t_bieu1_tamngung_HDKH_ID on report.t_bieu1_tamngung(HDKH_ID);
--create index report.idx_t_bieu1_tamngung_KIEULD_ID on report.t_bieu1_tamngung(KIEULD_ID);
--create index report.idx_t_bieu1_tamngung_MA_GD on report.t_bieu1_tamngung(MA_GD);
--create index report.idx_t_bieu1_tamngung_LOAIHD_ID on report.t_bieu1_tamngung(LOAIHD_ID);
--create index report.idx_t_bieu1_tamngung_NGAY_TT on report.t_bieu1_tamngung(NGAY_TT);
--create index report.idx_t_bieu1_tamngung_NGAY_HT on report.t_bieu1_tamngung(NGAY_HT);
--create index report.idx_t_bieu1_tamngung_NGAY_TAO_DH on report.t_bieu1_tamngung(NGAY_TAO_DH);
--create index report.idx_t_bieu1_tamngung_CTV_ID on report.t_bieu1_tamngung(CTV_ID);
--create index report.idx_t_bieu1_tamngung_NGAY_INS on report.t_bieu1_tamngung(NGAY_INS);
create index report.idx_t_bieu1_tamngung_THUEBAO_ID on report.t_bieu1_tamngung(THUEBAO_ID);
--create index report.idx_t_bieu1_tamngung_MA_TB on report.t_bieu1_tamngung(MA_TB);
create index report.idx_t_bieu1_tamngung_KHACHHANG_ID on report.t_bieu1_tamngung(KHACHHANG_ID);
--create index report.idx_t_bieu1_tamngung_TRANGTHAITB_ID on report.t_bieu1_tamngung(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_tamngung_NGAY_KTDC_TT on report.t_bieu1_tamngung(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_tamngung_LOAITB_ID on report.t_bieu1_tamngung(LOAITB_ID);

-- Tạo bảng phieudd_tn:
drop table report.t_bieu1_phieudd_tn purge;
create global temporary table report.t_bieu1_phieudd_tn (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0),
	"TT_HD" NUMBER,
	"PHIEU_TT" NUMBER
) on commit delete rows;
--create index report.idx_t_bieu1_phieudd_tn_TTHD_ID on report.t_bieu1_phieudd_tn(TTHD_ID);
create index report.idx_t_bieu1_phieudd_tn_HDTB_ID on report.t_bieu1_phieudd_tn(HDTB_ID);
create index report.idx_t_bieu1_phieudd_tn_HDKH_ID on report.t_bieu1_phieudd_tn(HDKH_ID);
--create index report.idx_t_bieu1_phieudd_tn_KIEULD_ID on report.t_bieu1_phieudd_tn(KIEULD_ID);
--create index report.idx_t_bieu1_phieudd_tn_MA_GD on report.t_bieu1_phieudd_tn(MA_GD);
--create index report.idx_t_bieu1_phieudd_tn_LOAIHD_ID on report.t_bieu1_phieudd_tn(LOAIHD_ID);
--create index report.idx_t_bieu1_phieudd_tn_NGAY_TT on report.t_bieu1_phieudd_tn(NGAY_TT);
--create index report.idx_t_bieu1_phieudd_tn_NGAY_HT on report.t_bieu1_phieudd_tn(NGAY_HT);
--create index report.idx_t_bieu1_phieudd_tn_NGAY_TAO_DH on report.t_bieu1_phieudd_tn(NGAY_TAO_DH);
--create index report.idx_t_bieu1_phieudd_tn_CTV_ID on report.t_bieu1_phieudd_tn(CTV_ID);
--create index report.idx_t_bieu1_phieudd_tn_NGAY_INS on report.t_bieu1_phieudd_tn(NGAY_INS);
create index report.idx_t_bieu1_phieudd_tn_THUEBAO_ID on report.t_bieu1_phieudd_tn(THUEBAO_ID);
--create index report.idx_t_bieu1_phieudd_tn_MA_TB on report.t_bieu1_phieudd_tn(MA_TB);
create index report.idx_t_bieu1_phieudd_tn_KHACHHANG_ID on report.t_bieu1_phieudd_tn(KHACHHANG_ID);
--create index report.idx_t_bieu1_phieudd_tn_TRANGTHAITB_ID on report.t_bieu1_phieudd_tn(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_phieudd_tn_NGAY_KTDC_TT on report.t_bieu1_phieudd_tn(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_phieudd_tn_LOAITB_ID on report.t_bieu1_phieudd_tn(LOAITB_ID);

-- Tạo bảng dichchuyen_dd:
drop table report.t_bieu1_dichchuyen_dd purge;
create global temporary table report.t_bieu1_dichchuyen_dd (
	"TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
	"HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
	"HDKH_ID" NUMBER(12,0),
	"KIEULD_ID" NUMBER(10,0),
	"MA_GD" VARCHAR2(99) NOT NULL ENABLE,
	"LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
	"NGAY_TT" DATE,
	"NGAY_HT" DATE,
	"NGAY_TAO_DH" DATE,
	"CTV_ID" NUMBER(10,0),
	"NGAY_INS" DATE,
	"NHANVIEN_ID_TAODH" NUMBER(10,0) NOT NULL ENABLE,
	"DONVI_ID_TAODH" NUMBER(10,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"GHTT_THANHCONG" NUMBER,
	"RKM_ID_SAU" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"NGAY_KTDC_TT" DATE,
	"LOAITB_ID" NUMBER(10,0)
) on commit delete rows;
--create index report.idx_t_bieu1_dichchuyen_dd_TTHD_ID on report.t_bieu1_dichchuyen_dd(TTHD_ID);
create index report.idx_t_bieu1_dichchuyen_dd_HDTB_ID on report.t_bieu1_dichchuyen_dd(HDTB_ID);
create index report.idx_t_bieu1_dichchuyen_dd_HDKH_ID on report.t_bieu1_dichchuyen_dd(HDKH_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_KIEULD_ID on report.t_bieu1_dichchuyen_dd(KIEULD_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_MA_GD on report.t_bieu1_dichchuyen_dd(MA_GD);
--create index report.idx_t_bieu1_dichchuyen_dd_LOAIHD_ID on report.t_bieu1_dichchuyen_dd(LOAIHD_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_NGAY_TT on report.t_bieu1_dichchuyen_dd(NGAY_TT);
--create index report.idx_t_bieu1_dichchuyen_dd_NGAY_HT on report.t_bieu1_dichchuyen_dd(NGAY_HT);
--create index report.idx_t_bieu1_dichchuyen_dd_NGAY_TAO_DH on report.t_bieu1_dichchuyen_dd(NGAY_TAO_DH);
--create index report.idx_t_bieu1_dichchuyen_dd_CTV_ID on report.t_bieu1_dichchuyen_dd(CTV_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_NGAY_INS on report.t_bieu1_dichchuyen_dd(NGAY_INS);
create index report.idx_t_bieu1_dichchuyen_dd_THUEBAO_ID on report.t_bieu1_dichchuyen_dd(THUEBAO_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_MA_TB on report.t_bieu1_dichchuyen_dd(MA_TB);
create index report.idx_t_bieu1_dichchuyen_dd_KHACHHANG_ID on report.t_bieu1_dichchuyen_dd(KHACHHANG_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_TRANGTHAITB_ID on report.t_bieu1_dichchuyen_dd(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_dichchuyen_dd_NGAY_KTDC_TT on report.t_bieu1_dichchuyen_dd(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_dichchuyen_dd_LOAITB_ID on report.t_bieu1_dichchuyen_dd(LOAITB_ID);

-- Tạo bảng v_baohong:
drop table report.t_bieu1_v_baohong purge;
create global temporary table report.t_bieu1_v_baohong (
	"BAOHONG_ID" NUMBER(12,0) NOT NULL ENABLE,
	"THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
	"NGAY_BH" DATE,
	"NGAY_HT" DATE,
	"TINHTRANG_ID" NUMBER(12,0) NOT NULL ENABLE,
	"TTBH_ID" NUMBER(5,0),
	"KHOAPHIEU" NUMBER(2,0) NOT NULL ENABLE,
	"GHICHU_HONG" VARCHAR2(2000),
	"CHITIEU_TG" NUMBER(14,2),
	"GIO_CONLAI" NUMBER,
	"GHICHU_XL" VARCHAR2(1000),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"NGUOI_BH" VARCHAR2(300)
) on commit delete rows;
create index report.idx_t_bieu1_v_baohong_BAOHONG_ID on report.t_bieu1_v_baohong(BAOHONG_ID);
create index report.idx_t_bieu1_v_baohong_THUEBAO_ID on report.t_bieu1_v_baohong(THUEBAO_ID);
--create index report.idx_t_bieu1_v_baohong_NGAY_BH on report.t_bieu1_v_baohong(NGAY_BH);
--create index report.idx_t_bieu1_v_baohong_NGAY_HT on report.t_bieu1_v_baohong(NGAY_HT);
--create index report.idx_t_bieu1_v_baohong_TINHTRANG_ID on report.t_bieu1_v_baohong(TINHTRANG_ID);
--create index report.idx_t_bieu1_v_baohong_TTBH_ID on report.t_bieu1_v_baohong(TTBH_ID);

-- Tạo bảng v_outbound:
drop table report.t_bieu1_v_outbound purge;
create global temporary table report.t_bieu1_v_outbound (
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"KHACHHANG_ID" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"OB_ID" NUMBER,
	"BAOHONG_ID" NUMBER(20,0),
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"NHANVIEN_ID_OB" NUMBER,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"NGAY_OB" DATE,
	"GHICHU_OB" VARCHAR2(4000),
	"MANV_OB" VARCHAR2(30),
	"TENNV_OB" VARCHAR2(250),
	"DVQL_NVOB" VARCHAR2(500)
) on commit delete rows;
create index report.idx_t_bieu1_v_outbound_KHACHHANG_ID on report.t_bieu1_v_outbound(KHACHHANG_ID);
create index report.idx_t_bieu1_v_outbound_THUEBAO_ID on report.t_bieu1_v_outbound(THUEBAO_ID);
create index report.idx_t_bieu1_v_outbound_OB_ID on report.t_bieu1_v_outbound(OB_ID);
create index report.idx_t_bieu1_v_outbound_BAOHONG_ID on report.t_bieu1_v_outbound(BAOHONG_ID);
--create index report.idx_t_bieu1_v_outbound_NGAY_HEN_TU on report.t_bieu1_v_outbound(NGAY_HEN_TU);
--create index report.idx_t_bieu1_v_outbound_NGAY_HEN_DEN on report.t_bieu1_v_outbound(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_v_outbound_NGAY_OB on report.t_bieu1_v_outbound(NGAY_OB);

-- Tạo bảng csgh_ob:
drop table report.t_bieu1_csgh_ob purge;
create global temporary table report.t_bieu1_csgh_ob (
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"PBH_ID" NUMBER(7,0),
	"DONVI_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"KHUVUC_ID" NUMBER(12,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"HIEULUC" NUMBER(1,0),
	"TIEN_DC" NUMBER(12,0),
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"CHUQUAN_ID" NUMBER(12,0),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"NGAY_KTDC_TT" DATE,
	"OB_ID" NUMBER,
	"BAOHONG_ID" NUMBER(20,0),
	"NHANVIEN_ID_OB" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"NGAY_OB" DATE,
	"GIAO_TTVT_QUAOB" NUMBER,
	"BAOHONG_ID_OB" NUMBER(20,0),
	"NGAY_BH" DATE,
	"NGAY_HT" DATE,
	"TTBH_ID" NUMBER(5,0),
	"KHOAPHIEU" NUMBER(2,0) NOT NULL ENABLE,
	"TINHTRANG_ID" NUMBER(12,0) NOT NULL ENABLE,
	"GHICHU_HONG" VARCHAR2(2000),
	"CHITIEU_TG" NUMBER(14,2),
	"NGUOI_BH" VARCHAR2(300),
	"GIO_CONLAI" NUMBER,
	"GHICHU_XL" VARCHAR2(1000),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE
) on commit delete rows;
create index report.idx_t_bieu1_csgh_ob_THUEBAO_ID on report.t_bieu1_csgh_ob(THUEBAO_ID);
create index report.idx_t_bieu1_csgh_ob_KHACHHANG_ID on report.t_bieu1_csgh_ob(KHACHHANG_ID);
--create index report.idx_t_bieu1_csgh_ob_THANHTOAN_ID on report.t_bieu1_csgh_ob(THANHTOAN_ID);
--create index report.idx_t_bieu1_csgh_ob_MA_TB on report.t_bieu1_csgh_ob(MA_TB);
--create index report.idx_t_bieu1_csgh_ob_NGAY_KTDC on report.t_bieu1_csgh_ob(NGAY_KTDC);
--create index report.idx_t_bieu1_csgh_ob_NGAY_INSERT on report.t_bieu1_csgh_ob(NGAY_INSERT);
--create index report.idx_t_bieu1_csgh_ob_PBH_ID on report.t_bieu1_csgh_ob(PBH_ID);
--create index report.idx_t_bieu1_csgh_ob_DONVI_ID on report.t_bieu1_csgh_ob(DONVI_ID);
--create index report.idx_t_bieu1_csgh_ob_MA_TT on report.t_bieu1_csgh_ob(MA_TT);
--create index report.idx_t_bieu1_csgh_ob_DOIVT_ID on report.t_bieu1_csgh_ob(DOIVT_ID);
--create index report.idx_t_bieu1_csgh_ob_KHUVUC_ID on report.t_bieu1_csgh_ob(KHUVUC_ID);
--create index report.idx_t_bieu1_csgh_ob_NGAY_DK_SAU on report.t_bieu1_csgh_ob(NGAY_DK_SAU);
--create index report.idx_t_bieu1_csgh_ob_NGAY_BDDC_SAU on report.t_bieu1_csgh_ob(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_csgh_ob_NGAY_KTDC_SAU on report.t_bieu1_csgh_ob(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_csgh_ob_NGAY_HUY_SAU on report.t_bieu1_csgh_ob(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_csgh_ob_NGAY_THOAI_SAU on report.t_bieu1_csgh_ob(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_csgh_ob_TRANGTHAITB_ID on report.t_bieu1_csgh_ob(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_csgh_ob_NGAY_TD on report.t_bieu1_csgh_ob(NGAY_TD);
--create index report.idx_t_bieu1_csgh_ob_CHUQUAN_ID on report.t_bieu1_csgh_ob(CHUQUAN_ID);
--create index report.idx_t_bieu1_csgh_ob_DICHVUVT_ID on report.t_bieu1_csgh_ob(DICHVUVT_ID);
--create index report.idx_t_bieu1_csgh_ob_LOAITB_ID on report.t_bieu1_csgh_ob(LOAITB_ID);
--create index report.idx_t_bieu1_csgh_ob_NGAY_KTDC_TT on report.t_bieu1_csgh_ob(NGAY_KTDC_TT);
create index report.idx_t_bieu1_csgh_ob_OB_ID on report.t_bieu1_csgh_ob(OB_ID);
create index report.idx_t_bieu1_csgh_ob_BAOHONG_ID on report.t_bieu1_csgh_ob(BAOHONG_ID);
--create index report.idx_t_bieu1_csgh_ob_NGAY_OB on report.t_bieu1_csgh_ob(NGAY_OB);
--create index report.idx_t_bieu1_csgh_ob_NGAY_BH on report.t_bieu1_csgh_ob(NGAY_BH);
--create index report.idx_t_bieu1_csgh_ob_NGAY_HT on report.t_bieu1_csgh_ob(NGAY_HT);
--create index report.idx_t_bieu1_csgh_ob_TTBH_ID on report.t_bieu1_csgh_ob(TTBH_ID);
--create index report.idx_t_bieu1_csgh_ob_TINHTRANG_ID on report.t_bieu1_csgh_ob(TINHTRANG_ID);
--create index report.idx_t_bieu1_csgh_ob_NGAY_HEN_TU on report.t_bieu1_csgh_ob(NGAY_HEN_TU);
--create index report.idx_t_bieu1_csgh_ob_NGAY_HEN_DEN on report.t_bieu1_csgh_ob(NGAY_HEN_DEN);

-- Tạo bảng csgh_koob:
drop table report.t_bieu1_csgh_koob purge;
create global temporary table report.t_bieu1_csgh_koob (
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"PBH_ID" NUMBER(7,0),
	"DONVI_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"KHUVUC_ID" NUMBER(12,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"HIEULUC" NUMBER(1,0),
	"TIEN_DC" NUMBER(12,0),
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"CHUQUAN_ID" NUMBER(12,0),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"NGAY_KTDC_TT" DATE,
	"OB_ID" NUMBER,
	"BAOHONG_ID" NUMBER(12,0) NOT NULL ENABLE,
	"NHANVIEN_ID_OB" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER,
	"NGAY_OB" DATE,
	"GIAO_TTVT_QUAOB" NUMBER,
	"BAOHONG_ID_OB" NUMBER,
	"NGAY_BH" DATE,
	"NGAY_HT" DATE,
	"TTBH_ID" NUMBER(5,0),
	"KHOAPHIEU" NUMBER(2,0) NOT NULL ENABLE,
	"TINHTRANG_ID" NUMBER(12,0) NOT NULL ENABLE,
	"GHICHU_HONG" VARCHAR2(2000),
	"CHITIEU_TG" NUMBER(14,2),
	"NGUOI_BH" VARCHAR2(300),
	"GIO_CONLAI" NUMBER,
	"GHICHU_XL" VARCHAR2(1000),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE
) on commit delete rows;
create index report.idx_t_bieu1_csgh_koob_THUEBAO_ID on report.t_bieu1_csgh_koob(THUEBAO_ID);
create index report.idx_t_bieu1_csgh_koob_KHACHHANG_ID on report.t_bieu1_csgh_koob(KHACHHANG_ID);
--create index report.idx_t_bieu1_csgh_koob_THANHTOAN_ID on report.t_bieu1_csgh_koob(THANHTOAN_ID);
--create index report.idx_t_bieu1_csgh_koob_MA_TB on report.t_bieu1_csgh_koob(MA_TB);
--create index report.idx_t_bieu1_csgh_koob_NGAY_KTDC on report.t_bieu1_csgh_koob(NGAY_KTDC);
--create index report.idx_t_bieu1_csgh_koob_NGAY_INSERT on report.t_bieu1_csgh_koob(NGAY_INSERT);
--create index report.idx_t_bieu1_csgh_koob_PBH_ID on report.t_bieu1_csgh_koob(PBH_ID);
--create index report.idx_t_bieu1_csgh_koob_DONVI_ID on report.t_bieu1_csgh_koob(DONVI_ID);
--create index report.idx_t_bieu1_csgh_koob_MA_TT on report.t_bieu1_csgh_koob(MA_TT);
--create index report.idx_t_bieu1_csgh_koob_DOIVT_ID on report.t_bieu1_csgh_koob(DOIVT_ID);
--create index report.idx_t_bieu1_csgh_koob_KHUVUC_ID on report.t_bieu1_csgh_koob(KHUVUC_ID);
--create index report.idx_t_bieu1_csgh_koob_NGAY_DK_SAU on report.t_bieu1_csgh_koob(NGAY_DK_SAU);
--create index report.idx_t_bieu1_csgh_koob_NGAY_BDDC_SAU on report.t_bieu1_csgh_koob(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_csgh_koob_NGAY_KTDC_SAU on report.t_bieu1_csgh_koob(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_csgh_koob_NGAY_HUY_SAU on report.t_bieu1_csgh_koob(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_csgh_koob_NGAY_THOAI_SAU on report.t_bieu1_csgh_koob(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_csgh_koob_TRANGTHAITB_ID on report.t_bieu1_csgh_koob(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_csgh_koob_NGAY_TD on report.t_bieu1_csgh_koob(NGAY_TD);
--create index report.idx_t_bieu1_csgh_koob_CHUQUAN_ID on report.t_bieu1_csgh_koob(CHUQUAN_ID);
--create index report.idx_t_bieu1_csgh_koob_DICHVUVT_ID on report.t_bieu1_csgh_koob(DICHVUVT_ID);
--create index report.idx_t_bieu1_csgh_koob_LOAITB_ID on report.t_bieu1_csgh_koob(LOAITB_ID);
--create index report.idx_t_bieu1_csgh_koob_NGAY_KTDC_TT on report.t_bieu1_csgh_koob(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_csgh_koob_OB_ID on report.t_bieu1_csgh_koob(OB_ID);
create index report.idx_t_bieu1_csgh_koob_BAOHONG_ID on report.t_bieu1_csgh_koob(BAOHONG_ID);
--create index report.idx_t_bieu1_csgh_koob_NGAY_OB on report.t_bieu1_csgh_koob(NGAY_OB);
--create index report.idx_t_bieu1_csgh_koob_NGAY_BH on report.t_bieu1_csgh_koob(NGAY_BH);
--create index report.idx_t_bieu1_csgh_koob_NGAY_HT on report.t_bieu1_csgh_koob(NGAY_HT);
--create index report.idx_t_bieu1_csgh_koob_TTBH_ID on report.t_bieu1_csgh_koob(TTBH_ID);
--create index report.idx_t_bieu1_csgh_koob_TINHTRANG_ID on report.t_bieu1_csgh_koob(TINHTRANG_ID);
--create index report.idx_t_bieu1_csgh_koob_NGAY_HEN_TU on report.t_bieu1_csgh_koob(NGAY_HEN_TU);
--create index report.idx_t_bieu1_csgh_koob_NGAY_HEN_DEN on report.t_bieu1_csgh_koob(NGAY_HEN_DEN);

-- Tạo bảng giao_ttvt:
drop table report.t_bieu1_giao_ttvt purge;
create global temporary table report.t_bieu1_giao_ttvt (
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"THUEBAO_ID" NUMBER,
	"KHACHHANG_ID" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"MA_TB" VARCHAR2(100),
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"PBH_ID" NUMBER(7,0),
	"DONVI_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"KHUVUC_ID" NUMBER(12,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"HIEULUC" NUMBER(1,0),
	"TIEN_DC" NUMBER(12,0),
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"CHUQUAN_ID" NUMBER(12,0),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"NGAY_KTDC_TT" DATE,
	"OB_ID" NUMBER,
	"BAOHONG_ID" NUMBER,
	"NHANVIEN_ID_OB" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER,
	"NGAY_OB" DATE,
	"GIAO_TTVT_QUAOB" NUMBER,
	"BAOHONG_ID_OB" NUMBER,
	"NGAY_BH" DATE,
	"NGAY_HT" DATE,
	"TTBH_ID" NUMBER(5,0),
	"KHOAPHIEU" NUMBER(2,0),
	"TINHTRANG_ID" NUMBER(12,0),
	"GHICHU_HONG" VARCHAR2(2000),
	"CHITIEU_TG" NUMBER(14,2),
	"NGUOI_BH" VARCHAR2(300),
	"GIO_CONLAI" NUMBER,
	"GHICHU_XL" VARCHAR2(1000),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"TT_GP" NUMBER,
	"NHANVIEN_TH_ID_KT" NUMBER,
	"TTPH_ID" NUMBER(12,0),
	"TTBH_ID_GP" NUMBER(12,0),
	"PHIEU_ID" NUMBER(12,0) NOT NULL ENABLE,
	"TRANGTHAI_BH" VARCHAR2(100),
	"TRANGTHAI_PH" VARCHAR2(50),
	"NGAYGIAO" DATE,
	"NGAY_TH" DATE,
	"DONVI_NHAN_ID" NUMBER(12,0),
	"DONVI_GIAO_ID" NUMBER(12,0),
	"NHANVIEN_TH_ID" NUMBER(12,0),
	"NHANVIEN_NHANPCT_ID" NUMBER(12,0),
	"KQXL_BH" VARCHAR2(100),
	"DONVI_GIAO" VARCHAR2(500),
	"MANV_TH_PCT" VARCHAR2(30),
	"TENNV_TH_PCT" VARCHAR2(250)
) on commit delete rows;
create index report.idx_t_bieu1_giao_ttvt_THUEBAO_ID on report.t_bieu1_giao_ttvt(THUEBAO_ID);
create index report.idx_t_bieu1_giao_ttvt_KHACHHANG_ID on report.t_bieu1_giao_ttvt(KHACHHANG_ID);
--create index report.idx_t_bieu1_giao_ttvt_THANHTOAN_ID on report.t_bieu1_giao_ttvt(THANHTOAN_ID);
--create index report.idx_t_bieu1_giao_ttvt_MA_TB on report.t_bieu1_giao_ttvt(MA_TB);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_KTDC on report.t_bieu1_giao_ttvt(NGAY_KTDC);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_INSERT on report.t_bieu1_giao_ttvt(NGAY_INSERT);
--create index report.idx_t_bieu1_giao_ttvt_PBH_ID on report.t_bieu1_giao_ttvt(PBH_ID);
--create index report.idx_t_bieu1_giao_ttvt_DONVI_ID on report.t_bieu1_giao_ttvt(DONVI_ID);
--create index report.idx_t_bieu1_giao_ttvt_MA_TT on report.t_bieu1_giao_ttvt(MA_TT);
--create index report.idx_t_bieu1_giao_ttvt_DOIVT_ID on report.t_bieu1_giao_ttvt(DOIVT_ID);
--create index report.idx_t_bieu1_giao_ttvt_KHUVUC_ID on report.t_bieu1_giao_ttvt(KHUVUC_ID);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_DK_SAU on report.t_bieu1_giao_ttvt(NGAY_DK_SAU);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_BDDC_SAU on report.t_bieu1_giao_ttvt(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_KTDC_SAU on report.t_bieu1_giao_ttvt(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_HUY_SAU on report.t_bieu1_giao_ttvt(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_THOAI_SAU on report.t_bieu1_giao_ttvt(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_giao_ttvt_TRANGTHAITB_ID on report.t_bieu1_giao_ttvt(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_TD on report.t_bieu1_giao_ttvt(NGAY_TD);
--create index report.idx_t_bieu1_giao_ttvt_CHUQUAN_ID on report.t_bieu1_giao_ttvt(CHUQUAN_ID);
--create index report.idx_t_bieu1_giao_ttvt_DICHVUVT_ID on report.t_bieu1_giao_ttvt(DICHVUVT_ID);
--create index report.idx_t_bieu1_giao_ttvt_LOAITB_ID on report.t_bieu1_giao_ttvt(LOAITB_ID);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_KTDC_TT on report.t_bieu1_giao_ttvt(NGAY_KTDC_TT);
create index report.idx_t_bieu1_giao_ttvt_OB_ID on report.t_bieu1_giao_ttvt(OB_ID);
create index report.idx_t_bieu1_giao_ttvt_BAOHONG_ID on report.t_bieu1_giao_ttvt(BAOHONG_ID);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_OB on report.t_bieu1_giao_ttvt(NGAY_OB);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_BH on report.t_bieu1_giao_ttvt(NGAY_BH);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_HT on report.t_bieu1_giao_ttvt(NGAY_HT);
--create index report.idx_t_bieu1_giao_ttvt_TTBH_ID on report.t_bieu1_giao_ttvt(TTBH_ID);
--create index report.idx_t_bieu1_giao_ttvt_TINHTRANG_ID on report.t_bieu1_giao_ttvt(TINHTRANG_ID);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_HEN_TU on report.t_bieu1_giao_ttvt(NGAY_HEN_TU);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_HEN_DEN on report.t_bieu1_giao_ttvt(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_giao_ttvt_TTPH_ID on report.t_bieu1_giao_ttvt(TTPH_ID);
--create index report.idx_t_bieu1_giao_ttvt_PHIEU_ID on report.t_bieu1_giao_ttvt(PHIEU_ID);
--create index report.idx_t_bieu1_giao_ttvt_NGAY_TH on report.t_bieu1_giao_ttvt(NGAY_TH);
--create index report.idx_t_bieu1_giao_ttvt_DONVI_NHAN_ID on report.t_bieu1_giao_ttvt(DONVI_NHAN_ID);
--create index report.idx_t_bieu1_giao_ttvt_DONVI_GIAO_ID on report.t_bieu1_giao_ttvt(DONVI_GIAO_ID);
--create index report.idx_t_bieu1_giao_ttvt_NHANVIEN_TH_ID on report.t_bieu1_giao_ttvt(NHANVIEN_TH_ID);
--create index report.idx_t_bieu1_giao_ttvt_NHANVIEN_NHANPCT_ID on report.t_bieu1_giao_ttvt(NHANVIEN_NHANPCT_ID);

-- Tạo bảng lsob:
drop table report.t_bieu1_lsob purge;
create global temporary table report.t_bieu1_lsob (
	"TT_LS" NUMBER,
	"TT_LS_DAUTIEN" NUMBER,
	"LSOB_ID" NUMBER,
	"TT_KETNOI_LS" NUMBER,
	"NHANVIEN_ID_LSOB" NUMBER,
	"KQ_OB_LS" NUMBER,
	"KIEU" NUMBER(5,0),
	"NGAY_CN_LS" DATE,
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"KHACHHANG_ID" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"OB_ID" NUMBER,
	"BAOHONG_ID" NUMBER(20,0),
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"NHANVIEN_ID_OB" NUMBER,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"NGAY_OB" DATE,
	"GHICHU_OB" VARCHAR2(4000),
	"MANV_OB" VARCHAR2(30),
	"TENNV_OB" VARCHAR2(250),
	"DVQL_NVOB" VARCHAR2(500),
	"KHOI_NVCNLSOB" NUMBER,
	"MANV_CNLSOB" VARCHAR2(30),
	"TEN_NV_CNLSOB" VARCHAR2(250),
	"TEN_TO_NVCNLSOB" VARCHAR2(500),
	"TEN_PH_NVCNLSOB" VARCHAR2(500)
) on commit delete rows;
create index report.idx_t_bieu1_lsob_LSOB_ID on report.t_bieu1_lsob(LSOB_ID);
--create index report.idx_t_bieu1_lsob_NGAY_CN_LS on report.t_bieu1_lsob(NGAY_CN_LS);
create index report.idx_t_bieu1_lsob_KHACHHANG_ID on report.t_bieu1_lsob(KHACHHANG_ID);
create index report.idx_t_bieu1_lsob_THUEBAO_ID on report.t_bieu1_lsob(THUEBAO_ID);
create index report.idx_t_bieu1_lsob_OB_ID on report.t_bieu1_lsob(OB_ID);
create index report.idx_t_bieu1_lsob_BAOHONG_ID on report.t_bieu1_lsob(BAOHONG_ID);
--create index report.idx_t_bieu1_lsob_NGAY_HEN_TU on report.t_bieu1_lsob(NGAY_HEN_TU);
--create index report.idx_t_bieu1_lsob_NGAY_HEN_DEN on report.t_bieu1_lsob(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_lsob_NGAY_OB on report.t_bieu1_lsob(NGAY_OB);

-- Tạo bảng lsob_ttvt:
drop table report.t_bieu1_lsob_ttvt purge;
create global temporary table report.t_bieu1_lsob_ttvt (
	"TT_LS" NUMBER,
	"TT_LS_DAUTIEN" NUMBER,
	"LSOB_ID" NUMBER,
	"TT_KETNOI_LS" NUMBER,
	"NHANVIEN_ID_LSOB" NUMBER,
	"KQ_OB_LS" NUMBER,
	"KIEU" NUMBER(5,0) NOT NULL ENABLE,
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"KHACHHANG_ID" NUMBER,
	"THUEBAO_ID" NUMBER,
	"OB_ID" NUMBER,
	"BAOHONG_ID" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER,
	"NHANVIEN_ID_OB" NUMBER,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"NGAY_CN_LS" DATE,
	"THANG_KT" NUMBER(10,0),
	"NGAY_BH" DATE,
	"NGAY_HT" DATE,
	"MA_TB" VARCHAR2(100),
	"KHOI_NVCNLSOB" NUMBER,
	"MANV_CNLSOB" VARCHAR2(30),
	"TEN_NV_CNLSOB" VARCHAR2(250),
	"TEN_TO_NVCNLSOB" VARCHAR2(500),
	"TEN_PH_NVCNLSOB" VARCHAR2(500)
) on commit delete rows;
create index report.idx_t_bieu1_lsob_ttvt_LSOB_ID on report.t_bieu1_lsob_ttvt(LSOB_ID);
create index report.idx_t_bieu1_lsob_ttvt_KHACHHANG_ID on report.t_bieu1_lsob_ttvt(KHACHHANG_ID);
create index report.idx_t_bieu1_lsob_ttvt_THUEBAO_ID on report.t_bieu1_lsob_ttvt(THUEBAO_ID);
create index report.idx_t_bieu1_lsob_ttvt_OB_ID on report.t_bieu1_lsob_ttvt(OB_ID);
create index report.idx_t_bieu1_lsob_ttvt_BAOHONG_ID on report.t_bieu1_lsob_ttvt(BAOHONG_ID);
--create index report.idx_t_bieu1_lsob_ttvt_NGAY_HEN_TU on report.t_bieu1_lsob_ttvt(NGAY_HEN_TU);
--create index report.idx_t_bieu1_lsob_ttvt_NGAY_HEN_DEN on report.t_bieu1_lsob_ttvt(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_lsob_ttvt_NGAY_CN_LS on report.t_bieu1_lsob_ttvt(NGAY_CN_LS);
--create index report.idx_t_bieu1_lsob_ttvt_NGAY_BH on report.t_bieu1_lsob_ttvt(NGAY_BH);
--create index report.idx_t_bieu1_lsob_ttvt_NGAY_HT on report.t_bieu1_lsob_ttvt(NGAY_HT);
--create index report.idx_t_bieu1_lsob_ttvt_MA_TB on report.t_bieu1_lsob_ttvt(MA_TB);

-- Tạo bảng trasau_kotamthu_cn:
drop table report.t_bieu1_trasau_kotamthu_cn purge;
create global temporary table report.t_bieu1_trasau_kotamthu_cn (
	"KHACHHANG_ID" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"PHANVUNG_ID" NUMBER NOT NULL ENABLE,
	"THANG" VARCHAR2(20),
	"THUEBAO_ID" NUMBER,
	"KIEUTRA_ID" NUMBER,
	"NGAY_CN" DATE,
	"MAY_CN" VARCHAR2(50),
	"NGUOI_CN" VARCHAR2(50),
	"IP_CN" VARCHAR2(50),
	"NGAY_KTDC" DATE,
	"THANG_KTDC" NUMBER(10,0),
	"TRANGTHAI" NUMBER(5,0),
	"TT_TB" NUMBER,
	"TB_TRASAU_KOTAMTHU" NUMBER,
	"HDTB_ID" NUMBER(10,0)
) on commit delete rows;
create index report.idx_t_bieu1_trasau_kotamthu_cn_KHACHHANG_ID on report.t_bieu1_trasau_kotamthu_cn(KHACHHANG_ID);
--create index report.idx_t_bieu1_trasau_kotamthu_cn_MA_TB on report.t_bieu1_trasau_kotamthu_cn(MA_TB);
--create index report.idx_t_bieu1_trasau_kotamthu_cn_PHANVUNG_ID on report.t_bieu1_trasau_kotamthu_cn(PHANVUNG_ID);
create index report.idx_t_bieu1_trasau_kotamthu_cn_THUEBAO_ID on report.t_bieu1_trasau_kotamthu_cn(THUEBAO_ID);
--create index report.idx_t_bieu1_trasau_kotamthu_cn_KIEUTRA_ID on report.t_bieu1_trasau_kotamthu_cn(KIEUTRA_ID);
--create index report.idx_t_bieu1_trasau_kotamthu_cn_NGAY_CN on report.t_bieu1_trasau_kotamthu_cn(NGAY_CN);
--create index report.idx_t_bieu1_trasau_kotamthu_cn_NGAY_KTDC on report.t_bieu1_trasau_kotamthu_cn(NGAY_KTDC);
create index report.idx_t_bieu1_trasau_kotamthu_cn_HDTB_ID on report.t_bieu1_trasau_kotamthu_cn(HDTB_ID);

-- Tạo bảng xd_kq:
drop table report.t_bieu1_xd_kq purge;
create global temporary table report.t_bieu1_xd_kq (
	"THUEBAO_ID" NUMBER,
	"MA_TB" VARCHAR2(100),
	"KHACHHANG_ID" NUMBER,
	"MA_GD" VARCHAR2(99),
	"KETQUA_GH" VARCHAR2(25),
	"GH_TC" NUMBER,
	"LOAIHD_ID" NUMBER,
	"KIEULD_ID" NUMBER,
	"CTV_ID" NUMBER,
	"TTHD_ID" NUMBER,
	"DONVI_ID_TAODH" NUMBER,
	"NHANVIEN_ID_TAODH" NUMBER,
	"HDTB_ID" NUMBER(10,0),
	"HDKH_ID" NUMBER,
	"NGAY_TT" DATE,
	"NGAY_TAO_DH" DATE,
	"NGAY_HT" DATE,
	"NGAY_KTDC_TT" DATE
) on commit delete rows;
create index report.idx_t_bieu1_xd_kq_THUEBAO_ID on report.t_bieu1_xd_kq(THUEBAO_ID);
--create index report.idx_t_bieu1_xd_kq_MA_TB on report.t_bieu1_xd_kq(MA_TB);
create index report.idx_t_bieu1_xd_kq_KHACHHANG_ID on report.t_bieu1_xd_kq(KHACHHANG_ID);
--create index report.idx_t_bieu1_xd_kq_MA_GD on report.t_bieu1_xd_kq(MA_GD);
--create index report.idx_t_bieu1_xd_kq_LOAIHD_ID on report.t_bieu1_xd_kq(LOAIHD_ID);
--create index report.idx_t_bieu1_xd_kq_KIEULD_ID on report.t_bieu1_xd_kq(KIEULD_ID);
--create index report.idx_t_bieu1_xd_kq_CTV_ID on report.t_bieu1_xd_kq(CTV_ID);
--create index report.idx_t_bieu1_xd_kq_TTHD_ID on report.t_bieu1_xd_kq(TTHD_ID);
create index report.idx_t_bieu1_xd_kq_HDTB_ID on report.t_bieu1_xd_kq(HDTB_ID);
create index report.idx_t_bieu1_xd_kq_HDKH_ID on report.t_bieu1_xd_kq(HDKH_ID);
--create index report.idx_t_bieu1_xd_kq_NGAY_TT on report.t_bieu1_xd_kq(NGAY_TT);
--create index report.idx_t_bieu1_xd_kq_NGAY_TAO_DH on report.t_bieu1_xd_kq(NGAY_TAO_DH);
--create index report.idx_t_bieu1_xd_kq_NGAY_HT on report.t_bieu1_xd_kq(NGAY_HT);
--create index report.idx_t_bieu1_xd_kq_NGAY_KTDC_TT on report.t_bieu1_xd_kq(NGAY_KTDC_TT);

-- Tạo bảng kieunai:
drop table report.t_bieu1_kieunai purge;
create global temporary table report.t_bieu1_kieunai (
	"KHIEUNAI_ID" NUMBER(12,0) NOT NULL ENABLE,
	"THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
	"NGAY_GQ" DATE,
	"NOIDUNG_KN" VARCHAR2(4000),
	"KETQUAKN_ID" NUMBER(5,0),
	"NHANVIEN_GQ_ID" NUMBER(12,0),
	"RN_KN" NUMBER,
	"KQXL_KN" VARCHAR2(50),
	"MA_KN" VARCHAR2(50),
	"MANV_XLKN" VARCHAR2(30),
	"TEN_NV_XLKN" VARCHAR2(250)
) on commit delete rows;
--create index report.idx_t_bieu1_kieunai_KHIEUNAI_ID on report.t_bieu1_kieunai(KHIEUNAI_ID);
create index report.idx_t_bieu1_kieunai_THUEBAO_ID on report.t_bieu1_kieunai(THUEBAO_ID);
--create index report.idx_t_bieu1_kieunai_NGAY_GQ on report.t_bieu1_kieunai(NGAY_GQ);
--create index report.idx_t_bieu1_kieunai_KETQUAKN_ID on report.t_bieu1_kieunai(KETQUAKN_ID);
--create index report.idx_t_bieu1_kieunai_NHANVIEN_GQ_ID on report.t_bieu1_kieunai(NHANVIEN_GQ_ID);
--create index report.idx_t_bieu1_kieunai_MA_KN on report.t_bieu1_kieunai(MA_KN);

-- Tạo bảng ls_ob:
drop table report.t_bieu1_ls_ob purge;
create global temporary table report.t_bieu1_ls_ob (
	"TT_OB" NUMBER,
	"TT_BH" NUMBER,
	"TT_LS" NUMBER,
	"OB_ID" NUMBER,
	"LSOB_ID_SAUCUNG" NUMBER,
	"LSOB_ID_SAUCUNG_NVKT" NUMBER,
	"TT_KETNOI_LS_SAUCUNG" NUMBER,
	"TT_KETNOI_LS_SAUCUNG_NVKT" NUMBER,
	"BAOHONG_ID" NUMBER,
	"TINHTRANG_ID" NUMBER(12,0),
	"NHANVIEN_ID_LSOB" NUMBER,
	"NHANVIEN_ID_OB" NUMBER,
	"MANVKT_CNLSOB" VARCHAR2(30),
	"TEN_NVKT_CNLSOB" VARCHAR2(250),
	"NGAY_CN_LS_SAUCUNG_NVKT" DATE,
	"KQ_OB_SAUCUNG_NVKTCN" NUMBER,
	"TEN_TO_NVCNLSOB_NVKTCN" VARCHAR2(500),
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"KQ_OB" NUMBER,
	"NGAY_OB" DATE,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"PBH_ID" NUMBER(7,0),
	"DONVI_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"KHUVUC_ID" NUMBER(12,0),
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"HIEULUC" NUMBER(1,0),
	"TIEN_DC" NUMBER(12,0),
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"CHUQUAN_ID" NUMBER(12,0),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"NGAY_KTDC_TT" DATE,
	"KETQUA_GH" VARCHAR2(25),
	"GH_TC" NUMBER,
	"KIEULD_ID" NUMBER,
	"LOAIHD_ID" NUMBER,
	"HDTB_ID" NUMBER,
	"HDKH_ID" NUMBER,
	"MA_GD" VARCHAR2(99),
	"TTHD_ID" NUMBER,
	"CTV_ID" NUMBER,
	"DONVI_ID_TAODH" NUMBER,
	"NHANVIEN_ID_TAODH" NUMBER,
	"NGAY_TAO_DH" DATE,
	"NGAY_TT" DATE,
	"MAGD_CHUAHT" VARCHAR2(99),
	"NGAY_HT" DATE,
	"GIAO_TTVT_QUAOB" NUMBER,
	"NGAY_BH" DATE,
	"NGAYGIAO" DATE,
	"NGUOI_BH" VARCHAR2(300),
	"TRANGTHAI_BH" VARCHAR2(100),
	"TRANGTHAI_PH" VARCHAR2(50),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"GHICHU_HONG" VARCHAR2(2000),
	"KQXL_BH" VARCHAR2(100),
	"GHICHU_XL" VARCHAR2(1000),
	"NHANVIEN_TH_ID" NUMBER(12,0),
	"TTPH_ID" NUMBER(12,0),
	"KIEU" NUMBER(5,0),
	"DONVI_NHAN_ID" NUMBER(12,0),
	"DONVI_GIAO_ID" NUMBER(12,0),
	"CHITIEU_TG" NUMBER(14,2),
	"GIO_CONLAI" NUMBER,
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"GHICHU_OB_SAUCUNG" VARCHAR2(4000),
	"DONVI_GIAO" VARCHAR2(500),
	"MANV_TH_PCT" VARCHAR2(30),
	"TENNV_TH_PCT" VARCHAR2(250),
	"MANV_OB" VARCHAR2(30),
	"TENNV_OB" VARCHAR2(250),
	"DVQL_NVOB" VARCHAR2(500),
	"NGAY_TH" DATE,
	"NHANVIEN_NHANPCT_ID" NUMBER(12,0),
	"KQ_LS_OB_DAUTIEN" NUMBER,
	"KQ_LS_OB_DAUTIEN_NVKT" NUMBER,
	"KQ_LS_OB_SAUCUNG" NUMBER,
	"KQ_LS_OB_SAUCUNG_NVKT" NUMBER,
	"MA_KH" VARCHAR2(100),
	"TEN_KH" VARCHAR2(500),
	"SDT_KH" VARCHAR2(200),
	"DIACHI_KH" VARCHAR2(500),
	"PHANLOAIKH_ID" NUMBER(10,0)
) on commit delete rows;
create index report.idx_t_bieu1_ls_ob_OB_ID on report.t_bieu1_ls_ob(OB_ID);
create index report.idx_t_bieu1_ls_ob_BAOHONG_ID on report.t_bieu1_ls_ob(BAOHONG_ID);
--create index report.idx_t_bieu1_ls_ob_TINHTRANG_ID on report.t_bieu1_ls_ob(TINHTRANG_ID);
--create index report.idx_t_bieu1_ls_ob_NGAY_CN_LS_SAUCUNG_NVKT on report.t_bieu1_ls_ob(NGAY_CN_LS_SAUCUNG_NVKT);
--create index report.idx_t_bieu1_ls_ob_NGAY_OB on report.t_bieu1_ls_ob(NGAY_OB);
create index report.idx_t_bieu1_ls_ob_THUEBAO_ID on report.t_bieu1_ls_ob(THUEBAO_ID);
create index report.idx_t_bieu1_ls_ob_KHACHHANG_ID on report.t_bieu1_ls_ob(KHACHHANG_ID);
--create index report.idx_t_bieu1_ls_ob_THANHTOAN_ID on report.t_bieu1_ls_ob(THANHTOAN_ID);
--create index report.idx_t_bieu1_ls_ob_MA_TB on report.t_bieu1_ls_ob(MA_TB);
--create index report.idx_t_bieu1_ls_ob_NGAY_KTDC on report.t_bieu1_ls_ob(NGAY_KTDC);
--create index report.idx_t_bieu1_ls_ob_NGAY_INSERT on report.t_bieu1_ls_ob(NGAY_INSERT);
--create index report.idx_t_bieu1_ls_ob_PBH_ID on report.t_bieu1_ls_ob(PBH_ID);
--create index report.idx_t_bieu1_ls_ob_DONVI_ID on report.t_bieu1_ls_ob(DONVI_ID);
--create index report.idx_t_bieu1_ls_ob_MA_TT on report.t_bieu1_ls_ob(MA_TT);
--create index report.idx_t_bieu1_ls_ob_DOIVT_ID on report.t_bieu1_ls_ob(DOIVT_ID);
--create index report.idx_t_bieu1_ls_ob_KHUVUC_ID on report.t_bieu1_ls_ob(KHUVUC_ID);
--create index report.idx_t_bieu1_ls_ob_NGAY_DK_SAU on report.t_bieu1_ls_ob(NGAY_DK_SAU);
--create index report.idx_t_bieu1_ls_ob_NGAY_BDDC_SAU on report.t_bieu1_ls_ob(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_ls_ob_NGAY_KTDC_SAU on report.t_bieu1_ls_ob(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_ls_ob_NGAY_HUY_SAU on report.t_bieu1_ls_ob(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_ls_ob_NGAY_THOAI_SAU on report.t_bieu1_ls_ob(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_ls_ob_TRANGTHAITB_ID on report.t_bieu1_ls_ob(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_ls_ob_NGAY_TD on report.t_bieu1_ls_ob(NGAY_TD);
--create index report.idx_t_bieu1_ls_ob_CHUQUAN_ID on report.t_bieu1_ls_ob(CHUQUAN_ID);
--create index report.idx_t_bieu1_ls_ob_DICHVUVT_ID on report.t_bieu1_ls_ob(DICHVUVT_ID);
--create index report.idx_t_bieu1_ls_ob_LOAITB_ID on report.t_bieu1_ls_ob(LOAITB_ID);
--create index report.idx_t_bieu1_ls_ob_NGAY_KTDC_TT on report.t_bieu1_ls_ob(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_ls_ob_KIEULD_ID on report.t_bieu1_ls_ob(KIEULD_ID);
--create index report.idx_t_bieu1_ls_ob_LOAIHD_ID on report.t_bieu1_ls_ob(LOAIHD_ID);
create index report.idx_t_bieu1_ls_ob_HDTB_ID on report.t_bieu1_ls_ob(HDTB_ID);
create index report.idx_t_bieu1_ls_ob_HDKH_ID on report.t_bieu1_ls_ob(HDKH_ID);
--create index report.idx_t_bieu1_ls_ob_MA_GD on report.t_bieu1_ls_ob(MA_GD);
--create index report.idx_t_bieu1_ls_ob_TTHD_ID on report.t_bieu1_ls_ob(TTHD_ID);
--create index report.idx_t_bieu1_ls_ob_CTV_ID on report.t_bieu1_ls_ob(CTV_ID);
--create index report.idx_t_bieu1_ls_ob_NGAY_TAO_DH on report.t_bieu1_ls_ob(NGAY_TAO_DH);
--create index report.idx_t_bieu1_ls_ob_NGAY_TT on report.t_bieu1_ls_ob(NGAY_TT);
--create index report.idx_t_bieu1_ls_ob_NGAY_HT on report.t_bieu1_ls_ob(NGAY_HT);
--create index report.idx_t_bieu1_ls_ob_NGAY_BH on report.t_bieu1_ls_ob(NGAY_BH);
--create index report.idx_t_bieu1_ls_ob_NHANVIEN_TH_ID on report.t_bieu1_ls_ob(NHANVIEN_TH_ID);
--create index report.idx_t_bieu1_ls_ob_TTPH_ID on report.t_bieu1_ls_ob(TTPH_ID);
--create index report.idx_t_bieu1_ls_ob_DONVI_NHAN_ID on report.t_bieu1_ls_ob(DONVI_NHAN_ID);
--create index report.idx_t_bieu1_ls_ob_DONVI_GIAO_ID on report.t_bieu1_ls_ob(DONVI_GIAO_ID);
--create index report.idx_t_bieu1_ls_ob_NGAY_HEN_TU on report.t_bieu1_ls_ob(NGAY_HEN_TU);
--create index report.idx_t_bieu1_ls_ob_NGAY_HEN_DEN on report.t_bieu1_ls_ob(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_ls_ob_NGAY_TH on report.t_bieu1_ls_ob(NGAY_TH);
--create index report.idx_t_bieu1_ls_ob_NHANVIEN_NHANPCT_ID on report.t_bieu1_ls_ob(NHANVIEN_NHANPCT_ID);
--create index report.idx_t_bieu1_ls_ob_MA_KH on report.t_bieu1_ls_ob(MA_KH);
--create index report.idx_t_bieu1_ls_ob_PHANLOAIKH_ID on report.t_bieu1_ls_ob(PHANLOAIKH_ID);

-- Tạo bảng ds_bl:
drop table report.t_bieu1_ds_bl purge;
create global temporary table report.t_bieu1_ds_bl (
	"PHANVUNG_ID" NUMBER(3,0),
	"UPLOAD_ID" NUMBER(15,0),
	"MA" VARCHAR2(150 CHAR),
	"LOAI" NUMBER(2,0),
	"SUDUNG" NUMBER(1,0),
	"FILE_NAME" VARCHAR2(250 CHAR),
	"NGAY_CN" DATE,
	"NGUOI_CN" VARCHAR2(250 CHAR),
	"TEN_ND" VARCHAR2(300) NOT NULL ENABLE,
	"RN" NUMBER
) on commit delete rows;
--create index report.idx_t_bieu1_ds_bl_PHANVUNG_ID on report.t_bieu1_ds_bl(PHANVUNG_ID);
create index report.idx_t_bieu1_ds_bl_UPLOAD_ID on report.t_bieu1_ds_bl(UPLOAD_ID);
--create index report.idx_t_bieu1_ds_bl_NGAY_CN on report.t_bieu1_ds_bl(NGAY_CN);

-- Tạo bảng ds_den:
drop table report.t_bieu1_ds_den purge;
create global temporary table report.t_bieu1_ds_den (
	"THUEBAO_ID" NUMBER,
	"NGAY_CN" DATE,
	"NGUOI_CN" VARCHAR2(250 CHAR),
	"TEN_ND" VARCHAR2(300),
	"RN" NUMBER
) on commit delete rows;
create index report.idx_t_bieu1_ds_den_THUEBAO_ID on report.t_bieu1_ds_den(THUEBAO_ID);
--create index report.idx_t_bieu1_ds_den_NGAY_CN on report.t_bieu1_ds_den(NGAY_CN);

-- Tạo bảng ct_bieu1:
drop table report.t_bieu1_ct_bieu1 purge;
create global temporary table report.t_bieu1_ct_bieu1 (
	"PBH_ID" NUMBER,
	"TEN_PBH" VARCHAR2(500),
	"DONVI_ID" NUMBER(7,0),
	"TEN_DV" VARCHAR2(500),
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"TB_CAN_GHTT" NUMBER,
	"TB_THANHCONG_TTVT" NUMBER,
	"TB_THANHCONG" NUMBER,
	"TB_THANHCONG_HTKH" NUMBER,
	"TB_THANHCONG_TRUOCKY" NUMBER,
	"TB_SMS" NUMBER,
	"TB_TRASAU_TTVT" NUMBER,
	"TB_TRASAU" NUMBER,
	"TB_TRASAU_HTKH" NUMBER,
	"TB_TRASAU_TRUDAN_TTVT" NUMBER,
	"TB_TRASAU_TRUDAN" NUMBER,
	"TB_TRASAU_TRUDAN_HTKH" NUMBER,
	"TB_TLY_TTVT" NUMBER,
	"TB_TLY" NUMBER,
	"TB_TLY_HTKH" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY_TTVT" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY_HTKH" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY_TTVT" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY_HTKH" NUMBER,
	"TONG" NUMBER,
	"BAOHONG_ID" NUMBER,
	"TRANGTHAI_BH" VARCHAR2(100),
	"TRANGTHAI_PH" VARCHAR2(50),
	"NHANVIEN_ID_LSOB" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"KQ_LS_OB_DAUTIEN" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"KQ_LS_OB_SAUCUNG" NUMBER,
	"KQ_LS_OB_SAUCUNG_NVKT" NUMBER,
	"KQ_LS_OB_DAUTIEN_NVKT" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"GIAO_TTVT_QUAOB" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"TTVT_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"NGAY_HT" DATE,
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"TIEN_DC" NUMBER(12,0),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TRANGTHAI_TB" VARCHAR2(50),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"HDTB_ID" NUMBER,
	"HDKH_ID" NUMBER,
	"MA_GD" VARCHAR2(99),
	"TTHD_ID" NUMBER,
	"KETQUA_GH" VARCHAR2(25),
	"GH_TC" NUMBER,
	"CTV_ID" NUMBER,
	"MANV_TIEPTHI" VARCHAR2(30),
	"TEN_NV_TIEPTHI" VARCHAR2(250),
	"TEN_PB_TIEPTHI" VARCHAR2(500),
	"TEN_TO_TIEPTHI" VARCHAR2(500),
	"KHOI" NUMBER,
	"DONVI_ID_TAODH" NUMBER,
	"TEN_DV_TAODH" VARCHAR2(500),
	"NHANVIEN_ID_TAODH" NUMBER,
	"MANV_TAODH" VARCHAR2(30),
	"TEN_NV_TAODH" VARCHAR2(250),
	"ND_IPCC" NUMBER,
	"MAGD_CHUAHT" VARCHAR2(99),
	"NGAY_TAO_DH" DATE,
	"NGAY_TT" DATE,
	"KHOI_DVDH" NUMBER,
	"NGAY_OB" DATE,
	"NHANVIEN_ID_OB" NUMBER,
	"NGAY_BH" DATE,
	"NGUOI_BH" VARCHAR2(300),
	"CHITIEU_TG" NUMBER(14,2),
	"GIO_CONLAI" NUMBER,
	"NHANVIEN_TH_ID" NUMBER(12,0),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"LUONGGIAO_TTVT" VARCHAR2(31),
	"GHICHU_HONG" VARCHAR2(2000),
	"GHICHU_XL" VARCHAR2(1000),
	"KQXL_BH" VARCHAR2(100),
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"NGAY_KTDC_TT" DATE,
	"NGAY_CN_BLACKLIST" DATE,
	"MA_ND_CN_BLACKLIST" VARCHAR2(250 CHAR),
	"NGUOI_CN_BLACKLIST" VARCHAR2(300),
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"TTPH_ID" NUMBER(12,0),
	"DONVI_CN_OB_CUOI" VARCHAR2(7),
	"DONVI_NHAN_ID" NUMBER(12,0),
	"DONVI_GIAO_ID" NUMBER(12,0),
	"NGAYGIAO" DATE,
	"GHICHU_OB_SAUCUNG" VARCHAR2(4000),
	"TT_KETNOI_LS_SAUCUNG" NUMBER,
	"LOAIHD_ID" NUMBER,
	"KIEULD_ID" NUMBER,
	"DONVI_GIAO" VARCHAR2(500),
	"MANV_TH_PCT" VARCHAR2(30),
	"TENNV_TH_PCT" VARCHAR2(250),
	"MANV_OB" VARCHAR2(30),
	"TENNV_OB" VARCHAR2(250),
	"DVQL_NVOB" VARCHAR2(500),
	"NGAY_CN_LS_SAUCUNG_NVKT" DATE,
	"TEN_TO_NVCNLSOB_NVKTCN" VARCHAR2(500),
	"MANVKT_CNLSOB" VARCHAR2(30),
	"TEN_NVKT_CNLSOB" VARCHAR2(250),
	"KQ_OB_SAUCUNG_NVKTCN" NUMBER,
	"KHUVUC_ID" NUMBER(12,0),
	"NGAY_TH" DATE,
	"MANV_NHANPHIEU" VARCHAR2(30),
	"TENNV_NHANPHIEU" VARCHAR2(250),
	"MA_KH" VARCHAR2(100),
	"TEN_KH" VARCHAR2(500),
	"SDT_KH" VARCHAR2(200),
	"DIACHI_KH" VARCHAR2(500),
	"NGAYHEN_TT" DATE,
	"KQ_DUYET_HEN_TT" NUMBER(5,0),
	"LD_DUYET" VARCHAR2(30),
	"TEN_LD_DUYET" VARCHAR2(250),
	"TIEN_TAMTHU" NUMBER,
	"PHI_TTN" NUMBER,
	"TIEN_DATCOC" NUMBER,
	"HT_TRA" VARCHAR2(500),
	"KENH_THU" VARCHAR2(300),
	"TT_THANHTOAN" VARCHAR2(13),
	"HT_TRA_ID" NUMBER(3,0),
	"NGAY_TT_THUTIEN" DATE,
	"MANV_THUNGAN" VARCHAR2(30),
	"TENNV_THUNGAN" VARCHAR2(250),
	"NGAYHEN_TT_CN" DATE,
	"PHANLOAIKH_ID" NUMBER(10,0)
) on commit delete rows;
--create index report.idx_t_bieu1_ct_bieu1_PBH_ID on report.t_bieu1_ct_bieu1(PBH_ID);
--create index report.idx_t_bieu1_ct_bieu1_DONVI_ID on report.t_bieu1_ct_bieu1(DONVI_ID);
--create index report.idx_t_bieu1_ct_bieu1_MA_TT on report.t_bieu1_ct_bieu1(MA_TT);
--create index report.idx_t_bieu1_ct_bieu1_DOIVT_ID on report.t_bieu1_ct_bieu1(DOIVT_ID);
create index report.idx_t_bieu1_ct_bieu1_BAOHONG_ID on report.t_bieu1_ct_bieu1(BAOHONG_ID);
--create index report.idx_t_bieu1_ct_bieu1_THANHTOAN_ID on report.t_bieu1_ct_bieu1(THANHTOAN_ID);
create index report.idx_t_bieu1_ct_bieu1_THUEBAO_ID on report.t_bieu1_ct_bieu1(THUEBAO_ID);
create index report.idx_t_bieu1_ct_bieu1_KHACHHANG_ID on report.t_bieu1_ct_bieu1(KHACHHANG_ID);
--create index report.idx_t_bieu1_ct_bieu1_MA_TB on report.t_bieu1_ct_bieu1(MA_TB);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_KTDC on report.t_bieu1_ct_bieu1(NGAY_KTDC);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_INSERT on report.t_bieu1_ct_bieu1(NGAY_INSERT);
--create index report.idx_t_bieu1_ct_bieu1_TTVT_ID on report.t_bieu1_ct_bieu1(TTVT_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_DK_SAU on report.t_bieu1_ct_bieu1(NGAY_DK_SAU);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_BDDC_SAU on report.t_bieu1_ct_bieu1(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_KTDC_SAU on report.t_bieu1_ct_bieu1(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_HUY_SAU on report.t_bieu1_ct_bieu1(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_THOAI_SAU on report.t_bieu1_ct_bieu1(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_HT on report.t_bieu1_ct_bieu1(NGAY_HT);
--create index report.idx_t_bieu1_ct_bieu1_TRANGTHAITB_ID on report.t_bieu1_ct_bieu1(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_TD on report.t_bieu1_ct_bieu1(NGAY_TD);
create index report.idx_t_bieu1_ct_bieu1_HDTB_ID on report.t_bieu1_ct_bieu1(HDTB_ID);
create index report.idx_t_bieu1_ct_bieu1_HDKH_ID on report.t_bieu1_ct_bieu1(HDKH_ID);
--create index report.idx_t_bieu1_ct_bieu1_MA_GD on report.t_bieu1_ct_bieu1(MA_GD);
--create index report.idx_t_bieu1_ct_bieu1_TTHD_ID on report.t_bieu1_ct_bieu1(TTHD_ID);
--create index report.idx_t_bieu1_ct_bieu1_CTV_ID on report.t_bieu1_ct_bieu1(CTV_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_TAO_DH on report.t_bieu1_ct_bieu1(NGAY_TAO_DH);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_TT on report.t_bieu1_ct_bieu1(NGAY_TT);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_OB on report.t_bieu1_ct_bieu1(NGAY_OB);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_BH on report.t_bieu1_ct_bieu1(NGAY_BH);
--create index report.idx_t_bieu1_ct_bieu1_NHANVIEN_TH_ID on report.t_bieu1_ct_bieu1(NHANVIEN_TH_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_HEN_TU on report.t_bieu1_ct_bieu1(NGAY_HEN_TU);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_HEN_DEN on report.t_bieu1_ct_bieu1(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_KTDC_TT on report.t_bieu1_ct_bieu1(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_CN_BLACKLIST on report.t_bieu1_ct_bieu1(NGAY_CN_BLACKLIST);
--create index report.idx_t_bieu1_ct_bieu1_MA_ND_CN_BLACKLIST on report.t_bieu1_ct_bieu1(MA_ND_CN_BLACKLIST);
--create index report.idx_t_bieu1_ct_bieu1_DICHVUVT_ID on report.t_bieu1_ct_bieu1(DICHVUVT_ID);
--create index report.idx_t_bieu1_ct_bieu1_LOAITB_ID on report.t_bieu1_ct_bieu1(LOAITB_ID);
--create index report.idx_t_bieu1_ct_bieu1_TTPH_ID on report.t_bieu1_ct_bieu1(TTPH_ID);
--create index report.idx_t_bieu1_ct_bieu1_DONVI_NHAN_ID on report.t_bieu1_ct_bieu1(DONVI_NHAN_ID);
--create index report.idx_t_bieu1_ct_bieu1_DONVI_GIAO_ID on report.t_bieu1_ct_bieu1(DONVI_GIAO_ID);
--create index report.idx_t_bieu1_ct_bieu1_LOAIHD_ID on report.t_bieu1_ct_bieu1(LOAIHD_ID);
--create index report.idx_t_bieu1_ct_bieu1_KIEULD_ID on report.t_bieu1_ct_bieu1(KIEULD_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_CN_LS_SAUCUNG_NVKT on report.t_bieu1_ct_bieu1(NGAY_CN_LS_SAUCUNG_NVKT);
--create index report.idx_t_bieu1_ct_bieu1_KHUVUC_ID on report.t_bieu1_ct_bieu1(KHUVUC_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_TH on report.t_bieu1_ct_bieu1(NGAY_TH);
--create index report.idx_t_bieu1_ct_bieu1_MA_KH on report.t_bieu1_ct_bieu1(MA_KH);
--create index report.idx_t_bieu1_ct_bieu1_HT_TRA_ID on report.t_bieu1_ct_bieu1(HT_TRA_ID);
--create index report.idx_t_bieu1_ct_bieu1_NGAY_TT_THUTIEN on report.t_bieu1_ct_bieu1(NGAY_TT_THUTIEN);
--create index report.idx_t_bieu1_ct_bieu1_PHANLOAIKH_ID on report.t_bieu1_ct_bieu1(PHANLOAIKH_ID);

-- Tạo bảng ct_bieu1_rp:
drop table report.t_bieu1_ct_bieu1_rp purge;
create global temporary table report.t_bieu1_ct_bieu1_rp (
	"PBH_ID" NUMBER,
	"TEN_PBH" VARCHAR2(500),
	"DONVI_ID" NUMBER(7,0),
	"TEN_DV" VARCHAR2(500),
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"TB_CAN_GHTT" NUMBER,
	"TB_THANHCONG_TTVT" NUMBER,
	"TB_THANHCONG" NUMBER,
	"TB_THANHCONG_HTKH" NUMBER,
	"TB_THANHCONG_TRUOCKY" NUMBER,
	"TB_SMS" NUMBER,
	"TB_TRASAU_TTVT" NUMBER,
	"TB_TRASAU" NUMBER,
	"TB_TRASAU_HTKH" NUMBER,
	"TB_TRASAU_TRUDAN_TTVT" NUMBER,
	"TB_TRASAU_TRUDAN" NUMBER,
	"TB_TRASAU_TRUDAN_HTKH" NUMBER,
	"TB_TLY_TTVT" NUMBER,
	"TB_TLY" NUMBER,
	"TB_TLY_HTKH" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY_TTVT" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY_HTKH" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY_TTVT" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY_HTKH" NUMBER,
	"TONG" NUMBER,
	"BAOHONG_ID" NUMBER,
	"TRANGTHAI_BH" VARCHAR2(100),
	"TRANGTHAI_PH" VARCHAR2(50),
	"NHANVIEN_ID_LSOB" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"KQ_LS_OB_DAUTIEN" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"KQ_LS_OB_SAUCUNG" NUMBER,
	"KQ_LS_OB_SAUCUNG_NVKT" NUMBER,
	"KQ_LS_OB_DAUTIEN_NVKT" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"GIAO_TTVT_QUAOB" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"TTVT_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"NGAY_HT" DATE,
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"TIEN_DC" NUMBER(12,0),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TRANGTHAI_TB" VARCHAR2(50),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"HDTB_ID" NUMBER,
	"HDKH_ID" NUMBER,
	"MA_GD" VARCHAR2(99),
	"TTHD_ID" NUMBER,
	"KETQUA_GH" VARCHAR2(25),
	"GH_TC" NUMBER,
	"CTV_ID" NUMBER,
	"MANV_TIEPTHI" VARCHAR2(30),
	"TEN_NV_TIEPTHI" VARCHAR2(250),
	"TEN_PB_TIEPTHI" VARCHAR2(500),
	"TEN_TO_TIEPTHI" VARCHAR2(500),
	"KHOI" NUMBER,
	"DONVI_ID_TAODH" NUMBER,
	"TEN_DV_TAODH" VARCHAR2(500),
	"NHANVIEN_ID_TAODH" NUMBER,
	"MANV_TAODH" VARCHAR2(30),
	"TEN_NV_TAODH" VARCHAR2(250),
	"ND_IPCC" NUMBER,
	"MAGD_CHUAHT" VARCHAR2(99),
	"NGAY_TAO_DH" DATE,
	"NGAY_TT" DATE,
	"KHOI_DVDH" NUMBER,
	"NGAY_OB" DATE,
	"NHANVIEN_ID_OB" NUMBER,
	"NGAY_BH" DATE,
	"NGUOI_BH" VARCHAR2(300),
	"CHITIEU_TG" NUMBER(14,2),
	"GIO_CONLAI" NUMBER,
	"NHANVIEN_TH_ID" NUMBER(12,0),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"LUONGGIAO_TTVT" VARCHAR2(31),
	"GHICHU_HONG" VARCHAR2(2000),
	"GHICHU_XL" VARCHAR2(1000),
	"KQXL_BH" VARCHAR2(100),
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"NGAY_KTDC_TT" DATE,
	"NGAY_CN_BLACKLIST" DATE,
	"MA_ND_CN_BLACKLIST" VARCHAR2(250 CHAR),
	"NGUOI_CN_BLACKLIST" VARCHAR2(300),
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"TTPH_ID" NUMBER(12,0),
	"DONVI_CN_OB_CUOI" VARCHAR2(7),
	"DONVI_NHAN_ID" NUMBER(12,0),
	"DONVI_GIAO_ID" NUMBER(12,0),
	"NGAYGIAO" DATE,
	"GHICHU_OB_SAUCUNG" VARCHAR2(4000),
	"TT_KETNOI_LS_SAUCUNG" NUMBER,
	"LOAIHD_ID" NUMBER,
	"KIEULD_ID" NUMBER,
	"DONVI_GIAO" VARCHAR2(500),
	"MANV_TH_PCT" VARCHAR2(30),
	"TENNV_TH_PCT" VARCHAR2(250),
	"MANV_OB" VARCHAR2(30),
	"TENNV_OB" VARCHAR2(250),
	"DVQL_NVOB" VARCHAR2(500),
	"NGAY_CN_LS_SAUCUNG_NVKT" DATE,
	"TEN_TO_NVCNLSOB_NVKTCN" VARCHAR2(500),
	"MANVKT_CNLSOB" VARCHAR2(30),
	"TEN_NVKT_CNLSOB" VARCHAR2(250),
	"KQ_OB_SAUCUNG_NVKTCN" NUMBER,
	"KHUVUC_ID" NUMBER(12,0),
	"NGAY_TH" DATE,
	"MANV_NHANPHIEU" VARCHAR2(30),
	"TENNV_NHANPHIEU" VARCHAR2(250),
	"MA_KH" VARCHAR2(100),
	"TEN_KH" VARCHAR2(500),
	"SDT_KH" VARCHAR2(200),
	"DIACHI_KH" VARCHAR2(500),
	"NGAYHEN_TT" DATE,
	"KQ_DUYET_HEN_TT" NUMBER(5,0),
	"LD_DUYET" VARCHAR2(30),
	"TEN_LD_DUYET" VARCHAR2(250),
	"TIEN_TAMTHU" NUMBER,
	"PHI_TTN" NUMBER,
	"TIEN_DATCOC" NUMBER,
	"HT_TRA" VARCHAR2(500),
	"KENH_THU" VARCHAR2(300),
	"TT_THANHTOAN" VARCHAR2(13),
	"HT_TRA_ID" NUMBER(3,0),
	"NGAY_TT_THUTIEN" DATE,
	"MANV_THUNGAN" VARCHAR2(30),
	"TENNV_THUNGAN" VARCHAR2(250),
	"NGAYHEN_TT_CN" DATE,
	"PHANLOAIKH_ID" NUMBER(10,0),
	"TT_KETNOI_LS_SAUCUNG_" VARCHAR2(40),
	"DICHVU_VT" VARCHAR2(40),
	"LOAIHINH_TB" VARCHAR2(17),
	"LOAI_KH" CHAR(2),
	"KHIEUNAI_ID" NUMBER(12,0),
	"MA_KN" VARCHAR2(50),
	"NOIDUNG_KN" VARCHAR2(4000),
	"KQXL_KN" VARCHAR2(50),
	"MANV_XLKN" VARCHAR2(30),
	"TEN_NV_XLKN" VARCHAR2(250)
) on commit delete rows;
--create index report.idx_t_bieu1_ct_bieu1_rp_PBH_ID on report.t_bieu1_ct_bieu1_rp(PBH_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_DONVI_ID on report.t_bieu1_ct_bieu1_rp(DONVI_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_MA_TT on report.t_bieu1_ct_bieu1_rp(MA_TT);
--create index report.idx_t_bieu1_ct_bieu1_rp_DOIVT_ID on report.t_bieu1_ct_bieu1_rp(DOIVT_ID);
create index report.idx_t_bieu1_ct_bieu1_rp_BAOHONG_ID on report.t_bieu1_ct_bieu1_rp(BAOHONG_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_THANHTOAN_ID on report.t_bieu1_ct_bieu1_rp(THANHTOAN_ID);
create index report.idx_t_bieu1_ct_bieu1_rp_THUEBAO_ID on report.t_bieu1_ct_bieu1_rp(THUEBAO_ID);
create index report.idx_t_bieu1_ct_bieu1_rp_KHACHHANG_ID on report.t_bieu1_ct_bieu1_rp(KHACHHANG_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_MA_TB on report.t_bieu1_ct_bieu1_rp(MA_TB);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_KTDC on report.t_bieu1_ct_bieu1_rp(NGAY_KTDC);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_INSERT on report.t_bieu1_ct_bieu1_rp(NGAY_INSERT);
--create index report.idx_t_bieu1_ct_bieu1_rp_TTVT_ID on report.t_bieu1_ct_bieu1_rp(TTVT_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_DK_SAU on report.t_bieu1_ct_bieu1_rp(NGAY_DK_SAU);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_BDDC_SAU on report.t_bieu1_ct_bieu1_rp(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_KTDC_SAU on report.t_bieu1_ct_bieu1_rp(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_HUY_SAU on report.t_bieu1_ct_bieu1_rp(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_THOAI_SAU on report.t_bieu1_ct_bieu1_rp(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_HT on report.t_bieu1_ct_bieu1_rp(NGAY_HT);
--create index report.idx_t_bieu1_ct_bieu1_rp_TRANGTHAITB_ID on report.t_bieu1_ct_bieu1_rp(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_TD on report.t_bieu1_ct_bieu1_rp(NGAY_TD);
create index report.idx_t_bieu1_ct_bieu1_rp_HDTB_ID on report.t_bieu1_ct_bieu1_rp(HDTB_ID);
create index report.idx_t_bieu1_ct_bieu1_rp_HDKH_ID on report.t_bieu1_ct_bieu1_rp(HDKH_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_MA_GD on report.t_bieu1_ct_bieu1_rp(MA_GD);
--create index report.idx_t_bieu1_ct_bieu1_rp_TTHD_ID on report.t_bieu1_ct_bieu1_rp(TTHD_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_CTV_ID on report.t_bieu1_ct_bieu1_rp(CTV_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_TAO_DH on report.t_bieu1_ct_bieu1_rp(NGAY_TAO_DH);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_TT on report.t_bieu1_ct_bieu1_rp(NGAY_TT);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_OB on report.t_bieu1_ct_bieu1_rp(NGAY_OB);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_BH on report.t_bieu1_ct_bieu1_rp(NGAY_BH);
--create index report.idx_t_bieu1_ct_bieu1_rp_NHANVIEN_TH_ID on report.t_bieu1_ct_bieu1_rp(NHANVIEN_TH_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_HEN_TU on report.t_bieu1_ct_bieu1_rp(NGAY_HEN_TU);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_HEN_DEN on report.t_bieu1_ct_bieu1_rp(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_KTDC_TT on report.t_bieu1_ct_bieu1_rp(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_CN_BLACKLIST on report.t_bieu1_ct_bieu1_rp(NGAY_CN_BLACKLIST);
--create index report.idx_t_bieu1_ct_bieu1_rp_MA_ND_CN_BLACKLIST on report.t_bieu1_ct_bieu1_rp(MA_ND_CN_BLACKLIST);
--create index report.idx_t_bieu1_ct_bieu1_rp_DICHVUVT_ID on report.t_bieu1_ct_bieu1_rp(DICHVUVT_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_LOAITB_ID on report.t_bieu1_ct_bieu1_rp(LOAITB_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_TTPH_ID on report.t_bieu1_ct_bieu1_rp(TTPH_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_DONVI_NHAN_ID on report.t_bieu1_ct_bieu1_rp(DONVI_NHAN_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_DONVI_GIAO_ID on report.t_bieu1_ct_bieu1_rp(DONVI_GIAO_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_LOAIHD_ID on report.t_bieu1_ct_bieu1_rp(LOAIHD_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_KIEULD_ID on report.t_bieu1_ct_bieu1_rp(KIEULD_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_CN_LS_SAUCUNG_NVKT on report.t_bieu1_ct_bieu1_rp(NGAY_CN_LS_SAUCUNG_NVKT);
--create index report.idx_t_bieu1_ct_bieu1_rp_KHUVUC_ID on report.t_bieu1_ct_bieu1_rp(KHUVUC_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_TH on report.t_bieu1_ct_bieu1_rp(NGAY_TH);
--create index report.idx_t_bieu1_ct_bieu1_rp_MA_KH on report.t_bieu1_ct_bieu1_rp(MA_KH);
--create index report.idx_t_bieu1_ct_bieu1_rp_HT_TRA_ID on report.t_bieu1_ct_bieu1_rp(HT_TRA_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_NGAY_TT_THUTIEN on report.t_bieu1_ct_bieu1_rp(NGAY_TT_THUTIEN);
--create index report.idx_t_bieu1_ct_bieu1_rp_PHANLOAIKH_ID on report.t_bieu1_ct_bieu1_rp(PHANLOAIKH_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_KHIEUNAI_ID on report.t_bieu1_ct_bieu1_rp(KHIEUNAI_ID);
--create index report.idx_t_bieu1_ct_bieu1_rp_MA_KN on report.t_bieu1_ct_bieu1_rp(MA_KN);

-- Tạo bảng ipcc:
drop table report.t_bieu1_ipcc purge;
create global temporary table report.t_bieu1_ipcc (
	"KHACHHANG_ID" NUMBER(15,0),
	"KQTG_CHAM" NUMBER,
	"TG_DT" NUMBER
) on commit delete rows;
create index report.idx_t_bieu1_ipcc_KHACHHANG_ID on report.t_bieu1_ipcc(KHACHHANG_ID);

-- Tạo bảng ct_bieu1_ab:
drop table report.t_bieu1_ct_bieu1_ab purge;
create global temporary table report.t_bieu1_ct_bieu1_ab (
	"PBH_ID" NUMBER,
	"TEN_PBH" VARCHAR2(500),
	"DONVI_ID" NUMBER(7,0),
	"TEN_DV" VARCHAR2(500),
	"SO_DT" VARCHAR2(100),
	"SDT_LH" VARCHAR2(100),
	"MA_TT" VARCHAR2(50),
	"DOIVT_ID" NUMBER(12,0),
	"TB_CAN_GHTT" NUMBER,
	"TB_THANHCONG_TTVT" NUMBER,
	"TB_THANHCONG" NUMBER,
	"TB_THANHCONG_HTKH" NUMBER,
	"TB_THANHCONG_TRUOCKY" NUMBER,
	"TB_SMS" NUMBER,
	"TB_TRASAU_TTVT" NUMBER,
	"TB_TRASAU" NUMBER,
	"TB_TRASAU_HTKH" NUMBER,
	"TB_TRASAU_TRUDAN_TTVT" NUMBER,
	"TB_TRASAU_TRUDAN" NUMBER,
	"TB_TRASAU_TRUDAN_HTKH" NUMBER,
	"TB_TLY_TTVT" NUMBER,
	"TB_TLY" NUMBER,
	"TB_TLY_HTKH" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY_TTVT" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY" NUMBER,
	"TB_DANG_THUCHIEN_TRONGKY_HTKH" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY_TTVT" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY" NUMBER,
	"TB_DANG_THUCHIEN_QUAKY_HTKH" NUMBER,
	"TONG" NUMBER,
	"BAOHONG_ID" NUMBER,
	"TRANGTHAI_BH" VARCHAR2(100),
	"TRANGTHAI_PH" VARCHAR2(50),
	"NHANVIEN_ID_LSOB" NUMBER,
	"THUEBAO_ID_DAIDIEN" NUMBER(20,0),
	"KQ_LS_OB_DAUTIEN" NUMBER,
	"THANHTOAN_ID" NUMBER,
	"KQ_LS_OB_SAUCUNG" NUMBER,
	"KQ_LS_OB_SAUCUNG_NVKT" NUMBER,
	"KQ_LS_OB_DAUTIEN_NVKT" NUMBER,
	"THUEBAO_ID" NUMBER NOT NULL ENABLE,
	"KHACHHANG_ID" NUMBER,
	"GIAO_TTVT_QUAOB" NUMBER,
	"MA_TB" VARCHAR2(100) NOT NULL ENABLE,
	"NGAY_KTDC" DATE,
	"NGAY_INSERT" DATE,
	"TTVT_ID" NUMBER(7,0),
	"THANG_KT" DATE,
	"CONGVAN_ID_SAU" NUMBER(15,0),
	"NGAY_DK_SAU" DATE,
	"RKM_ID_SAU" NUMBER,
	"NGAY_BDDC_SAU" DATE,
	"NGAY_KTDC_SAU" DATE,
	"NGAY_HUY_SAU" DATE,
	"NGAY_THOAI_SAU" DATE,
	"NGAY_HT" DATE,
	"SOTHANG" NUMBER(4,0),
	"TEN_KM" VARCHAR2(500),
	"TEN_CTKM" VARCHAR2(500),
	"TIEN_DC" NUMBER(12,0),
	"GHTT_THANHCONG" NUMBER,
	"TRANGTHAITB_ID" NUMBER(5,0),
	"TRANGTHAI_TB" VARCHAR2(50),
	"TEN_TB" VARCHAR2(500),
	"DIACHI_LD" VARCHAR2(1000),
	"NGAY_TD" DATE,
	"HDTB_ID" NUMBER,
	"HDKH_ID" NUMBER,
	"MA_GD" VARCHAR2(99),
	"TTHD_ID" NUMBER,
	"KETQUA_GH" VARCHAR2(25),
	"GH_TC" NUMBER,
	"CTV_ID" NUMBER,
	"MANV_TIEPTHI" VARCHAR2(30),
	"TEN_NV_TIEPTHI" VARCHAR2(250),
	"TEN_PB_TIEPTHI" VARCHAR2(500),
	"TEN_TO_TIEPTHI" VARCHAR2(500),
	"KHOI" NUMBER,
	"DONVI_ID_TAODH" NUMBER,
	"TEN_DV_TAODH" VARCHAR2(500),
	"NHANVIEN_ID_TAODH" NUMBER,
	"MANV_TAODH" VARCHAR2(30),
	"TEN_NV_TAODH" VARCHAR2(250),
	"ND_IPCC" NUMBER,
	"MAGD_CHUAHT" VARCHAR2(99),
	"NGAY_TAO_DH" DATE,
	"NGAY_TT" DATE,
	"KHOI_DVDH" NUMBER,
	"NGAY_OB" DATE,
	"NHANVIEN_ID_OB" NUMBER,
	"NGAY_BH" DATE,
	"NGUOI_BH" VARCHAR2(300),
	"CHITIEU_TG" NUMBER(14,2),
	"GIO_CONLAI" NUMBER,
	"NHANVIEN_TH_ID" NUMBER(12,0),
	"NGAYHEN_BH_TU" DATE,
	"NGAYHEN_BH_DEN" DATE,
	"LUONGGIAO_TTVT" VARCHAR2(31),
	"GHICHU_HONG" VARCHAR2(2000),
	"GHICHU_XL" VARCHAR2(1000),
	"KQXL_BH" VARCHAR2(100),
	"NGAY_HEN_TU" DATE,
	"NGAY_HEN_DEN" DATE,
	"NGAY_KTDC_TT" DATE,
	"NGAY_CN_BLACKLIST" DATE,
	"MA_ND_CN_BLACKLIST" VARCHAR2(250 CHAR),
	"NGUOI_CN_BLACKLIST" VARCHAR2(300),
	"THANG_HUY_SAU" NUMBER(8,0),
	"NGUONDB_SAU" VARCHAR2(14),
	"DICHVUVT_ID" NUMBER(5,0),
	"LOAITB_ID" NUMBER(10,0),
	"TTPH_ID" NUMBER(12,0),
	"DONVI_CN_OB_CUOI" VARCHAR2(7),
	"DONVI_NHAN_ID" NUMBER(12,0),
	"DONVI_GIAO_ID" NUMBER(12,0),
	"NGAYGIAO" DATE,
	"GHICHU_OB_SAUCUNG" VARCHAR2(4000),
	"TT_KETNOI_LS_SAUCUNG" NUMBER,
	"LOAIHD_ID" NUMBER,
	"KIEULD_ID" NUMBER,
	"DONVI_GIAO" VARCHAR2(500),
	"MANV_TH_PCT" VARCHAR2(30),
	"TENNV_TH_PCT" VARCHAR2(250),
	"MANV_OB" VARCHAR2(30),
	"TENNV_OB" VARCHAR2(250),
	"DVQL_NVOB" VARCHAR2(500),
	"NGAY_CN_LS_SAUCUNG_NVKT" DATE,
	"TEN_TO_NVCNLSOB_NVKTCN" VARCHAR2(500),
	"MANVKT_CNLSOB" VARCHAR2(30),
	"TEN_NVKT_CNLSOB" VARCHAR2(250),
	"KQ_OB_SAUCUNG_NVKTCN" NUMBER,
	"KHUVUC_ID" NUMBER(12,0),
	"NGAY_TH" DATE,
	"MANV_NHANPHIEU" VARCHAR2(30),
	"TENNV_NHANPHIEU" VARCHAR2(250),
	"MA_KH" VARCHAR2(100),
	"TEN_KH" VARCHAR2(500),
	"SDT_KH" VARCHAR2(200),
	"DIACHI_KH" VARCHAR2(500),
	"NGAYHEN_TT" DATE,
	"KQ_DUYET_HEN_TT" NUMBER(5,0),
	"LD_DUYET" VARCHAR2(30),
	"TEN_LD_DUYET" VARCHAR2(250),
	"TIEN_TAMTHU" NUMBER,
	"PHI_TTN" NUMBER,
	"TIEN_DATCOC" NUMBER,
	"HT_TRA" VARCHAR2(500),
	"KENH_THU" VARCHAR2(300),
	"TT_THANHTOAN" VARCHAR2(13),
	"HT_TRA_ID" NUMBER(3,0),
	"NGAY_TT_THUTIEN" DATE,
	"MANV_THUNGAN" VARCHAR2(30),
	"TENNV_THUNGAN" VARCHAR2(250),
	"NGAYHEN_TT_CN" DATE,
	"PHANLOAIKH_ID" NUMBER(10,0),
	"TT_KETNOI_LS_SAUCUNG_" VARCHAR2(40),
	"DICHVU_VT" VARCHAR2(40),
	"LOAIHINH_TB" VARCHAR2(17),
	"LOAI_KH" CHAR(2),
	"KHIEUNAI_ID" NUMBER(12,0),
	"MA_KN" VARCHAR2(50),
	"NOIDUNG_KN" VARCHAR2(4000),
	"KQXL_KN" VARCHAR2(50),
	"MANV_XLKN" VARCHAR2(30),
	"TEN_NV_XLKN" VARCHAR2(250),
	"TG_DT" NUMBER,
	"KQTG_CHAM" NUMBER,
	"MAGD_DC" VARCHAR2(99),
	"CO_KQOB" NUMBER
) on commit delete rows;
--create index report.idx_t_bieu1_ct_bieu1_ab_PBH_ID on report.t_bieu1_ct_bieu1_ab(PBH_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_DONVI_ID on report.t_bieu1_ct_bieu1_ab(DONVI_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_MA_TT on report.t_bieu1_ct_bieu1_ab(MA_TT);
--create index report.idx_t_bieu1_ct_bieu1_ab_DOIVT_ID on report.t_bieu1_ct_bieu1_ab(DOIVT_ID);
create index report.idx_t_bieu1_ct_bieu1_ab_BAOHONG_ID on report.t_bieu1_ct_bieu1_ab(BAOHONG_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_THANHTOAN_ID on report.t_bieu1_ct_bieu1_ab(THANHTOAN_ID);
create index report.idx_t_bieu1_ct_bieu1_ab_THUEBAO_ID on report.t_bieu1_ct_bieu1_ab(THUEBAO_ID);
create index report.idx_t_bieu1_ct_bieu1_ab_KHACHHANG_ID on report.t_bieu1_ct_bieu1_ab(KHACHHANG_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_MA_TB on report.t_bieu1_ct_bieu1_ab(MA_TB);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_KTDC on report.t_bieu1_ct_bieu1_ab(NGAY_KTDC);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_INSERT on report.t_bieu1_ct_bieu1_ab(NGAY_INSERT);
--create index report.idx_t_bieu1_ct_bieu1_ab_TTVT_ID on report.t_bieu1_ct_bieu1_ab(TTVT_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_DK_SAU on report.t_bieu1_ct_bieu1_ab(NGAY_DK_SAU);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_BDDC_SAU on report.t_bieu1_ct_bieu1_ab(NGAY_BDDC_SAU);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_KTDC_SAU on report.t_bieu1_ct_bieu1_ab(NGAY_KTDC_SAU);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_HUY_SAU on report.t_bieu1_ct_bieu1_ab(NGAY_HUY_SAU);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_THOAI_SAU on report.t_bieu1_ct_bieu1_ab(NGAY_THOAI_SAU);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_HT on report.t_bieu1_ct_bieu1_ab(NGAY_HT);
--create index report.idx_t_bieu1_ct_bieu1_ab_TRANGTHAITB_ID on report.t_bieu1_ct_bieu1_ab(TRANGTHAITB_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_TD on report.t_bieu1_ct_bieu1_ab(NGAY_TD);
--create index report.idx_t_bieu1_ct_bieu1_ab_HDTB_ID on report.t_bieu1_ct_bieu1_ab(HDTB_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_HDKH_ID on report.t_bieu1_ct_bieu1_ab(HDKH_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_MA_GD on report.t_bieu1_ct_bieu1_ab(MA_GD);
--create index report.idx_t_bieu1_ct_bieu1_ab_TTHD_ID on report.t_bieu1_ct_bieu1_ab(TTHD_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_CTV_ID on report.t_bieu1_ct_bieu1_ab(CTV_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_TAO_DH on report.t_bieu1_ct_bieu1_ab(NGAY_TAO_DH);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_TT on report.t_bieu1_ct_bieu1_ab(NGAY_TT);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_OB on report.t_bieu1_ct_bieu1_ab(NGAY_OB);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_BH on report.t_bieu1_ct_bieu1_ab(NGAY_BH);
--create index report.idx_t_bieu1_ct_bieu1_ab_NHANVIEN_TH_ID on report.t_bieu1_ct_bieu1_ab(NHANVIEN_TH_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_HEN_TU on report.t_bieu1_ct_bieu1_ab(NGAY_HEN_TU);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_HEN_DEN on report.t_bieu1_ct_bieu1_ab(NGAY_HEN_DEN);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_KTDC_TT on report.t_bieu1_ct_bieu1_ab(NGAY_KTDC_TT);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_CN_BLACKLIST on report.t_bieu1_ct_bieu1_ab(NGAY_CN_BLACKLIST);
--create index report.idx_t_bieu1_ct_bieu1_ab_MA_ND_CN_BLACKLIST on report.t_bieu1_ct_bieu1_ab(MA_ND_CN_BLACKLIST);
--create index report.idx_t_bieu1_ct_bieu1_ab_DICHVUVT_ID on report.t_bieu1_ct_bieu1_ab(DICHVUVT_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_LOAITB_ID on report.t_bieu1_ct_bieu1_ab(LOAITB_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_TTPH_ID on report.t_bieu1_ct_bieu1_ab(TTPH_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_DONVI_NHAN_ID on report.t_bieu1_ct_bieu1_ab(DONVI_NHAN_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_DONVI_GIAO_ID on report.t_bieu1_ct_bieu1_ab(DONVI_GIAO_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_LOAIHD_ID on report.t_bieu1_ct_bieu1_ab(LOAIHD_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_KIEULD_ID on report.t_bieu1_ct_bieu1_ab(KIEULD_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_CN_LS_SAUCUNG_NVKT on report.t_bieu1_ct_bieu1_ab(NGAY_CN_LS_SAUCUNG_NVKT);
--create index report.idx_t_bieu1_ct_bieu1_ab_KHUVUC_ID on report.t_bieu1_ct_bieu1_ab(KHUVUC_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_TH on report.t_bieu1_ct_bieu1_ab(NGAY_TH);
--create index report.idx_t_bieu1_ct_bieu1_ab_MA_KH on report.t_bieu1_ct_bieu1_ab(MA_KH);
--create index report.idx_t_bieu1_ct_bieu1_ab_HT_TRA_ID on report.t_bieu1_ct_bieu1_ab(HT_TRA_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_NGAY_TT_THUTIEN on report.t_bieu1_ct_bieu1_ab(NGAY_TT_THUTIEN);
--create index report.idx_t_bieu1_ct_bieu1_ab_PHANLOAIKH_ID on report.t_bieu1_ct_bieu1_ab(PHANLOAIKH_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_KHIEUNAI_ID on report.t_bieu1_ct_bieu1_ab(KHIEUNAI_ID);
--create index report.idx_t_bieu1_ct_bieu1_ab_MA_KN on report.t_bieu1_ct_bieu1_ab(MA_KN);

-- Đẩy dữ liệu vào bảng can_gh:
insert into report.t_bieu1_can_gh
select  thuebao_id, khachhang_id, thanhtoan_id, ma_tb, ngay_ktdc, ngay_insert, pbh_id, donvi_id,thang_kt
                             , so_dt, sdt_lh, ma_tt, doivt_id, khuvuc_id 
                     from report.ghtt_ds_thuebao partition for (28) a 
                     where ngay_ktdc >= to_date('20241001','yyyymmdd') and ngay_ktdc < add_months(to_date('20241001','yyyymmdd'),1) and ko_theodoi = 0;

-- Đẩy dữ liệu vào bảng gh_tcdc:
insert into report.t_bieu1_gh_tcdc
select a.thuebao_id, a.dichvuvt_id, a.loaitb_id, a.congvan_id, a.ngay_dk, a.rkm_id, a.ngay_bddc, a.ngay_ktdc
                            , a.ngay_huy, a.ngay_thoai, nvl(nvl(a.ngay_huy,a.Ngay_Thoai),ngay_ktdc) ngay_ktdc_tt
                            , row_number() over (partition by thuebao_id order by a.hieuluc desc, a.rkm_id asc) tt_tcdc
                            , 'db_datcoc' nguondb, a.hieuluc, a.ttdc_id, a.cuoc_dc --, a.nhom_datcoc_id
                            , a.thang_huy, a.thang_bd, a.thang_kt, a.thang_bd_mg, a.thang_kt_mg
                            , a.chitietkm_id, ctkm.huong_dc sothang, km.ten_Km, ctkm.ten_ctkm
                    from  css.db_datcoc partition for (28) a
                    join css.ct_khuyenmai partition for (28) ctkm on ctkm.chitietkm_id = a.chitietkm_id
                    join css.khuyenmai km on km.phanvung_id = 28  and km.khuyenmai_id = ctkm.khuyenmai_id
                    where ( (a.ngay_thoai is null and to_char(add_months(to_date('20241001','yyyymmdd'),1),'yyyymm') between thang_bd and thang_kt )
                            or (a.ngay_thoai is not null and to_char(add_months(to_date('20241001','yyyymmdd'),1),'yyyymm') between thang_bd and to_char(ngay_thoai-1,'yyyymm') )
                           ) 
                        and a.cuoc_dc>0 and km.loai_km = 1 -- đặt cọc
                        and exists (select 1 from report.t_bieu1_can_gh where thuebao_id=a.thuebao_id)-- and ngay_ktdc < a.ngay_ktdc)
                        and a.ngay_bddc is not null;

-- Đẩy dữ liệu vào bảng gh_tckm:
insert into report.t_bieu1_gh_tckm
select a.thuebao_id, e.dichvuvt_id dichvuvt_id, e.loaitb_id loaitb_id, km.congvan_id, e.ngay_tt ngay_dk, rkm_id, ngay_bddc, ngay_ktdc, ngay_huy, NGAY_THOAI, nvl(nvl(ngay_huy,NGAY_THOAI),ngay_ktdc) ngay_ktdc_tt
                            , row_number() over (partition by a.thuebao_id order by a.hieuluc desc, a.rkm_id asc) tt_tckm
                            , 'khuyenmai_dbtb' nguondb, a.hieuluc, a.ttdc_id, a.datcoc_csd --, a.nhom_datcoc_id
                            , a.thang_huy, a.thang_bd, a.thang_kt, a.thang_bddc, a.thang_ktdc   
                            , a.chitietkm_id, ctkm.huong_dc sothang, km.ten_Km, ctkm.ten_ctkm
                    from  css.khuyenmai_dbtb partition for (28) a
                    join css.khuyenmai km on km.phanvung_id = 28  and km.khuyenmai_id = a.khuyenmai_id  
                    join css.ct_khuyenmai partition for (28) ctkm on ctkm.chitietkm_id = a.chitietkm_id  
                    left join css.hd_thuebao partition for (28) e on e.hdtb_id = a.hdtb_id and e.phanvung_id =  a.phanvung_id 
                    where ( (a.ngay_thoai is null and to_char(add_months(to_date('20241001','yyyymmdd'),1),'yyyymm') between a.thang_bddc and a.thang_ktdc)
                             or (a.ngay_thoai is not null and to_char(add_months(to_date('20241001','yyyymmdd'),1),'yyyymm') between a.thang_bddc and to_char(ngay_thoai-1,'yyyymm') )
                           )   
                          and a.ngay_bddc is not null and a.datcoc_csd>0
                          and km.loai_km = 1 -- đặt cọc
                          and exists (select 1 from report.t_bieu1_can_gh where thuebao_id=a.thuebao_id)
                          and not exists (select 1 from report.t_bieu1_gh_tcdc where thuebao_id=a.thuebao_id )
                          and e.tthd_id=6;

-- Đẩy dữ liệu vào bảng gh_thanhcong:
insert into report.t_bieu1_gh_thanhcong
select * from report.t_bieu1_gh_tcdc where tt_tcdc=1
                  union all
                  select * from report.t_bieu1_gh_tckm where tt_tckm=1;

-- Đẩy dữ liệu vào bảng ghtt:
insert into report.t_bieu1_ghtt
SELECT a.thuebao_id, a.khachhang_id, a.thanhtoan_id, db.ma_tb, a.ngay_ktdc, a.ngay_insert, a.pbh_id, a.donvi_id,a.thang_kt,
                            a.so_dt, a.sdt_lh, a.ma_tt, a.doivt_id, a.khuvuc_id,
                            b.congvan_id congvan_id_sau,
                            b.ngay_dk ngay_dk_sau, 
                            b.rkm_id rkm_id_sau, 
                            b.ngay_bddc ngay_bddc_sau, 
                            b.ngay_ktdc ngay_ktdc_sau, 
                            b.ngay_huy ngay_huy_sau, 
                            b.ngay_thoai ngay_thoai_sau, b.thang_huy thang_huy_sau, b.nguondb nguondb_sau,b.hieuluc,
                            b.cuoc_dc tien_dc, b.sothang, b.ten_Km, b.ten_ctkm,
                            decode(b.ngay_bddc,null,0,1) ghtt_thanhcong ,
                            db.trangthaitb_id, db.ten_tb, db.diachi_ld, db.ngay_td , cq.chuquan_id, 
                            db.dichvuvt_id, db.loaitb_id, b.ngay_ktdc_tt
                    FROM report.t_bieu1_can_gh a
                    join css.db_thuebao partition for (28) db on db.thuebao_id=a.thuebao_id and db.loaitb_id in (58,61,171,210,274,222,224)
                    join css.db_adsl partition for (28) cq on cq.thuebao_id = a.thuebao_id 
                         and cq.phanvung_id = 28  
                                       and cq.chuquan_id in (145, 264, 266)
                    left join report.t_bieu1_gh_thanhcong b on a.thuebao_id=b.thuebao_id and b.ngay_ktdc>=last_day(to_date('20241001','yyyymmdd'))+1;

-- Đẩy dữ liệu vào bảng dv_ttkd:
insert into report.t_bieu1_dv_ttkd
select donvi_id, 1 khoi, ten_dv, ma_dv, donvi_cha_id--, null dv_thuengoai --donvi_id, 283425 khoi, ten_dv
                        from admin.donvi d
                        start with donvi_id = ( select donvi_id FROM admin.donvi where  ma_dv like 'VNP%0000' and length(ma_dv) = 10 and phanvung_id = 28)
                        connect by prior donvi_id = donvi_cha_id and phanvung_id = 28;

-- Đẩy dữ liệu vào bảng dv_vttp:
insert into report.t_bieu1_dv_vttp
select donvi_id, 2 khoi, ten_dv, ma_dv, donvi_cha_id --donvi_id, 284342 khoi, ten_dv
                            
                        from (select *  from admin.donvi a where a.phanvung_id= 28 and not exists (select 1 from report.t_bieu1_dv_ttkd where donvi_id=a.donvi_id)) d
                        start with donvi_id =  ( select donvi_id FROM admin.donvi where  phanvung_id= 28 and ma_dv like '%000000' and length(ma_dv) = 9 and phanvung_id = 28)
                        connect by prior donvi_id = donvi_cha_id and phanvung_id = 28;

-- Đẩy dữ liệu vào bảng dv_tthtkh:
insert into report.t_bieu1_dv_tthtkh
select donvi_id, 4 khoi, ten_dv, ma_dv, donvi_cha_id--, null dv_thuengoai
                        from admin.donvi d
                        start with donvi_id in (9991,9992,9997) --TTHTKH 18001166
                        connect by prior donvi_id = donvi_cha_id  and phanvung_id = 28;

-- Đẩy dữ liệu vào bảng dvth:
insert into report.t_bieu1_dvth
select * from report.t_bieu1_dv_ttkd
                union all
                select * from report.t_bieu1_dv_vttp
                union all
                select * from report.t_bieu1_dv_tthtkh;

-- Đẩy dữ liệu vào bảng nvdv:
insert into report.t_bieu1_nvdv
select nv.nhanvien_id, dvc.donvi_id pbh_id, dvc.ma_dv madv_pbh, dvc.ten_dv ten_pbh 
                        , dv.donvi_id tobh_id , dv.ma_dv madv_tobh
                        , dv.ten_dv ten_tobh
                        , case when kd.donvi_id is not null then 1  
                               when vt.donvi_id is not null then 2 else 3 end khoi
                        , nvl((select decode(a.user_ipcc,null,0,1)
                               from admin.nguoidung_ipcc a, admin.nguoidung b 
                               where a.nguoidung_id=b.nguoidung_id and b.phanvung_id=28 and b.nhanvien_id=nv.nhanvien_id and rownum=1),0) nd_ipcc
                        , nv.ma_nv, nv.ten_nv, dv.donvi_id, nv.donvi_id donvi_id_nv                      
                    from admin.nhanvien nv
                    left join admin.donvi dv on nv.donvi_id=dv.donvi_id and nv.phanvung_id = 28  and dv.phanvung_id = 28 
                    left join admin.donvi dvc on dvc.donvi_id=dv.donvi_cha_id and dvc.phanvung_id = 28  and dv.phanvung_id = 28 
                    left join report.t_bieu1_dv_ttkd kd on kd.donvi_id=nv.donvi_id
                    left join report.t_bieu1_dv_vttp vt on vt.donvi_id=nv.donvi_id
                    where nv.phanvung_id = 28
                    union all
                    select nv.nhanvien_id, dv.donvi_cha_id pbh_id, dvc.ma_dv madv_pbh, dvc.ten_dv ten_pbh 
                        , dv.donvi_id tobh_id , dv.ma_dv madv_tobh
                        , dv.ten_dv ten_tobh, 4 khoi
                        , nvl((select decode(a.user_ipcc,null,0,1)
                               from admin.nguoidung_ipcc a, admin.nguoidung b 
                               where a.nguoidung_id=b.nguoidung_id and b.phanvung_id=28 and b.nhanvien_id=nv.nhanvien_id and rownum=1),0) nd_ipcc
                        , nv.ma_nv, nv.ten_nv , dv.donvi_id, nv.donvi_id donvi_id_nv                               
                    from admin.nhanvien nv 
                    join report.t_bieu1_dv_tthtkh dv on dv.donvi_id=nv.donvi_id and phanvung_id = 28
                    left join report.t_bieu1_dv_tthtkh dvc on dvc.donvi_id=dv.donvi_cha_id;

-- Đẩy dữ liệu vào bảng hdtb:
insert into report.t_bieu1_hdtb
select 
                             hd.tthd_id, hd.hdtb_id, hd.hdkh_id, hd.kieuld_id
                           , kh.ma_gd, kh.loaihd_id, hd.ngay_tt, hd.ngay_ht
                           , kh.ngay_yc ngay_tao_dh, kh.ctv_id, hd.ngay_ins
                           , kh.nhanvien_id nhanvien_id_taodh, nv.donvi_id donvi_id_taodh -- kh.donvi_id donvi_id_taodh --don vi tao don hang
                           , ds.congvan_id_sau, ds.ghtt_thanhcong, ds.rkm_id_sau
                           , ds.thuebao_id, ds.ma_tb, ds.khachhang_id, ds.trangthaitb_id
                           , ds.ngay_ktdc_tt --bs ngay 03/07/2024
                           , ds.loaitb_id --bs ngay 30/07/2024
--                           , kh.diachi_kh
                       from report.t_bieu1_ghtt ds
                       join css.hd_thuebao partition for (28) hd on hd.thuebao_id=ds.thuebao_id and hd.tthd_id <>7 
                       join css.hd_khachhang partition for (28) kh on  kh.hdkh_id=hd.hdkh_id and kh.phanvung_id = 28 
--                                    and ( (kh.ngay_yc >= add_months(to_date('20241001','yyyymmdd'),-2) --and kh.loaihd_id in (17,38,31,32)
--                                           and kh.ngay_yc < add_months(to_date('20241001','yyyymmdd'),2) )
--                                          or (kh.loaihd_id in (31,32) and kh.ngay_yc >= trunc(ds.ngay_dk_sau))
--                                         )  
                                    and ( (kh.ngay_yc >= ds.ngay_ktdc-45 and kh.ngay_yc < add_months(to_date('20241001','yyyymmdd'),2))
                                          or (kh.loaihd_id in (31,32) and kh.ngay_yc >= trunc(ds.ngay_dk_sau))
                                         )                                          
                                   
                       left join admin.nhanvien nv on kh.nhanvien_id = nv.nhanvien_id and nv.phanvung_id = 28;

-- Đẩy dữ liệu vào bảng tt_donhang:
insert into report.t_bieu1_tt_donhang
select hd.hdtb_id, p.phieutt_id, p.ht_tra_id, p.kenhthu_id, tn.ma_nv manv_thungan, tn.ten_nv tennv_thungan, p.ngay_tt ngay_tt_thutien
						, sum(case when ct.khoanmuctt_id=3130 then (ct.tien+ct.vat) end ) tien_tamthu
						, sum(case when ct.khoanmuctt_id=3421 then (ct.tien+ct.vat) end ) phi_ttn 
                        , sum(case when ct.khoanmuctt_id=11 then (ct.tien+ct.vat) end ) tien_datcoc 
						, decode(p.trangthai,1,'Da thu tien',0,'Chua thu tien') tt_thanhtoan
				   from report.t_bieu1_hdtb hd
				   join css.ct_phieutt partition for (28) ct on ct.hdtb_id= hd.hdtb_id and hd.loaihd_id in (8,17,31,32)
				   join css.phieutt_hd partition for (28) p on p.phieutt_id= ct.phieutt_id 
                   left join report.t_bieu1_nvdv tn on tn.nhanvien_id = p.thungan_tt_id --chinh sua 12/09/2024 16:32 
                   where ht_tra_id <> 6 --Thoai tra 13/09/2024
				   group by hd.hdtb_id, p.phieutt_id, decode(p.trangthai,1,'Da thu tien',0,'Chua thu tien'), p.ht_tra_id, p.kenhthu_id, tn.ma_nv , tn.ten_nv, p.ngay_tt;

-- Đẩy dữ liệu vào bảng hen_tt_donhang:
insert into report.t_bieu1_hen_tt_donhang
select * from (
                         select a.*, h.ngay_hen ,dh.kq_duyet kq_duyet_hen_tt, dh.nguoiduyet_id, httra.ht_tra, kt.kenhthu kenh_thu
                                , ldd.ma_nv, ldd.ten_nv
                                , row_number() over(partition by a.hdtb_id order by dh.ngay_hen desc ) tt_ptt
                         from report.t_bieu1_tt_donhang a
                         left join css.hen_phieutt partition for (28) h  on h.phieutt_id=a.phieutt_id --join 215968
                         left join css.hentt_hdtb partition for (28) dh on dh.hdtb_id = a.hdtb_id and dh.ngay_hen=h.ngay_hen
                         left join css.hinhthuc_tra httra on a.ht_tra_id=httra.ht_tra_id
                         left join css.kenhthu kt on a.kenhthu_id=kt.kenhthu_id
                         left join report.t_bieu1_nvdv ldd on ldd.nhanvien_id = dh.nguoiduyet_id and dh.nguoiduyet_id is not null
                     ) where tt_ptt = 1;

-- Đẩy dữ liệu vào bảng hd_ttgh_thanhcong:
insert into report.t_bieu1_hd_ttgh_thanhcong
select d.*, hdc.thuebao_dc_id, hdc.chitietkm_id --, d.rkm_id, d.thang_bd, d.thang_kt, d.ngay_dk, d.ngay_bddc, d.ngay_ktdc_moi
                            , 1 sms, case when hdc.hdtb_id is null then 'khuyenmai_dbtb' else 'hdtb_datcoc'  end file_coc, hda.tocdo_id 
                            , row_number() over (partition by d.thuebao_id order by d.hdtb_id , tt.ngay_tt_thutien) tt_hdtc
                            , tt.tien_datcoc, tt.ngay_tt_thutien
                     from report.t_bieu1_hdtb d
                     join report.t_bieu1_tt_donhang tt on tt.hdtb_id=d.hdtb_id and tt.tt_thanhtoan='Da thu tien'
                     left join css.hdtb_datcoc partition for (28) hdc on hdc.hdtb_id=d.hdtb_id and hdc.cuoc_dc>0 and hdc.chitietkm_id is not null and d.ghtt_thanhcong=1 and to_char(add_months(to_date('20241001','yyyymmdd'),1),'yyyymm') between hdc.thang_bd and hdc.thang_kt
                     left join css.khuyenmai_hdtb partition for (28) hkm on hkm.hdtb_id=d.hdtb_id and hkm.datcoc_csd>0 and hkm.chitietkm_id is not null and to_char(add_months(to_date('20241001','yyyymmdd'),1),'yyyymm') between hkm.thang_bddc and hkm.thang_ktdc
					 left join css.hdtb_adsl partition for (28) hda on hda.hdtb_id = d.hdtb_id -- chinh alias 01102024
                     where d.ghtt_thanhcong=1  and d.tthd_id=6 and (hdc.hdtb_id is not null or hkm.hdtb_id is not null);

-- Đẩy dữ liệu vào bảng tly:
insert into report.t_bieu1_tly
select h.*, row_number() over (partition by h.thuebao_id order by h.thuebao_id, h.hdkh_id desc) tt_hd
                         from report.t_bieu1_hdtb h
                         where h.tthd_id=6 and h.loaihd_id=4 --and h.ngay_ins>add_months(to_date('20241001','yyyymmdd'),-2)
--                               and h.ghtt_thanhcong=0 
                               and not exists ( select 1 from report.t_bieu1_hd_ttgh_thanhcong b where  b.thuebao_id=h.thuebao_id)
                               and h.trangthaitb_id in (7,9);

-- Đẩy dữ liệu vào bảng phieu_dd:
insert into report.t_bieu1_phieu_dd
select h.*, row_number() over (partition by h.thuebao_id order by h.thuebao_id, h.hdkh_id desc) tt_hd --h.thuebao_id,count(*)
                            , case when h.loaihd_id in (31,32) then 1 else 0 end phieu_tt
                     from report.t_bieu1_hdtb h
                     where 
                            (h.loaihd_id in (17) -- phiếu TP dang dỡ + hoàn thành    -> trả sau
                             or (h.loaihd_id in (31,32) and tthd_id not in (6))      -- Phiếu TT dang dỡ
                             or (h.loaihd_id =8 and tthd_id=6) -- Phiếu TD hoàn thành -> trả sau
                            )  --dc03072024
                           and tthd_id not in (7) --and h.ghtt_thanhcong=0
                           and not exists ( select 1 from report.t_bieu1_hd_ttgh_thanhcong b where  b.thuebao_id=h.thuebao_id)
                           and not exists ( select 1 from report.t_bieu1_tly b where  b.thuebao_id=h.thuebao_id);

-- Đẩy dữ liệu vào bảng tamngung:
insert into report.t_bieu1_tamngung
select h.*, row_number() over (partition by h.thuebao_id order by h.thuebao_id, h.hdkh_id desc) tt_hd --h.thuebao_id,count(*)
                            , case when h.loaihd_id in (31,32) then 1 else 0 end phieu_tt
                     from report.t_bieu1_hdtb h
                     where h.trangthaitb_id=6 and h.loaihd_id in (7) and tthd_id=6 --and h.ghtt_thanhcong=0  
                           and not exists ( select 1 from report.t_bieu1_hd_ttgh_thanhcong b where  b.thuebao_id=h.thuebao_id)
                           and not exists ( select 1 from report.t_bieu1_tly b where  b.thuebao_id=h.thuebao_id)  
                           and not exists ( select 1 from report.t_bieu1_phieu_dd b where b.tt_hd=1 and b.phieu_tt=0 and b.thuebao_id=h.thuebao_id);

-- Đẩy dữ liệu vào bảng phieudd_tn:
insert into report.t_bieu1_phieudd_tn
select * 
                 from report.t_bieu1_phieu_dd a  
                 where tt_hd=1 and phieu_tt=1
                       and not exists ( select 1 from report.t_bieu1_tamngung b where  b.thuebao_id=a.thuebao_id);

-- Đẩy dữ liệu vào bảng dichchuyen_dd:
insert into report.t_bieu1_dichchuyen_dd
select *
                 from report.t_bieu1_hdtb where loaihd_id=3 and tthd_id not in (6,7);

-- Đẩy dữ liệu vào bảng v_baohong:
insert into report.t_bieu1_v_baohong
select bh.baohong_id, bh.thuebao_id, bh.ngay_bh, bh.ngay_ht, t.tinhtrang_id, bh.ttbh_id, bh.khoaphieu
					        , bh.ghichu_hong , bh.chitieu_tg
							, case when bh.thoigian_ck is not null then  round(sysdate-bh.thoigian_ck  ,1) end gio_conlai
                            , bh.ghichu_xl, bh.hensuatu ngayhen_bh_tu, bh.hensuaden ngayhen_bh_den, bh.nguoi_bh
                     from baohong.baohong partition for (28) bh  
                     join baohong.tinhtrang_bh partition for (28) t on t.phanvung_id = bh.phanvung_id and t.baohong_id = bh.baohong_id 
                            and ( (t.tinhtrang_id = 1999 and bh.khoaphieu=2) or (t.tinhtrang_id =2999 and bh.khoaphieu=0) )
--                            and nvl(bh.ngay_ht,to_date('20241001','yyyymmdd')) >=add_months(to_date('20241001','yyyymmdd'),-2) and nvl(bh.ngay_ht,to_date('20241001','yyyymmdd')) <add_months(to_date('20241001','yyyymmdd'),+2) 
                            and bh.ngay_bh>=add_months(to_date('20241001','yyyymmdd'),-2) and bh.ngay_bh <add_months(to_date('20241001','yyyymmdd'),+2);

-- Đẩy dữ liệu vào bảng v_outbound:
insert into report.t_bieu1_v_outbound
select 
                        row_number() over (partition by ds.thuebao_id order by ds.thuebao_id, ob.ob_id desc ) tt_ob  
                        , row_number() over (partition by ds.thuebao_id order by ds.thuebao_id, nvl(ob.baohong_id,0) desc, ob.ob_id desc ) tt_bh  
                        , ds.khachhang_id, ds.thuebao_id, ob.ob_id , ob.baohong_id
                        , ob.thuebao_id thuebao_id_daidien, ob.nhanvien_id nhanvien_id_ob
                        , ob.ngay_hen ngay_hen_tu, ob.ngayhen_den ngay_hen_den, ob.ngay_cn ngay_ob, ob.ghi_chu ghichu_ob
                        , nvob.ma_nv manv_ob, nvob.ten_nv tennv_ob, nvob.ten_pbh dvql_nvob
                     from report.t_bieu1_ghtt ds
                     join css.ghtt_ob partition for (28) ob 
                          on ob.thuebao_id= ds.thuebao_id 
                             and ( (ob.thang_kt is not null and ob.thang_kt=substr(20241001,1,6))
                                   or (ob.thang_kt is null and ob.ngay_cn >= ds.ngay_ktdc-45 
                                        and ob.ngay_cn < add_months(to_date('20241001','yyyymmdd'),2))
                                  )
                     left join report.t_bieu1_nvdv nvob on nvob.nhanvien_id = ob.nhanvien_id;

-- Đẩy dữ liệu vào bảng csgh_ob:
insert into report.t_bieu1_csgh_ob
select --ds.*
                            ob.tt_ob , ob.tt_bh  
--                            , row_number() over (partition by ds.khachhang_id order by ds.khachhang_id, bh.baohong_id desc ) tt_bh  
                            , ds.*, ob.ob_id, ob.baohong_id, ob.nhanvien_id_ob
                            , ob.thuebao_id_daidien, ob.ngay_ob
                            , 1 giao_ttvt_quaob
                            , ob.baohong_id baohong_id_ob
                            , bh.ngay_bh, bh.ngay_ht, bh.ttbh_id, bh.khoaphieu, bh.tinhtrang_id
					        , bh.ghichu_hong , bh.chitieu_tg, bh.nguoi_bh
                            , bh.gio_conlai, bh.ghichu_xl, bh.ngayhen_bh_tu, bh.ngayhen_bh_den
                            , ob.ngay_hen_tu, ob.ngay_hen_den
                     from report.t_bieu1_ghtt ds
                     join report.t_bieu1_v_outbound ob on ob.thuebao_id= ds.thuebao_id and ob.tt_bh=1 and ob.baohong_id is not null
                     join report.t_bieu1_v_baohong bh on bh.baohong_id=ob.baohong_id and ob.thuebao_id= bh.thuebao_id and bh.ngay_bh>=ds.ngay_ktdc-45;

-- Đẩy dữ liệu vào bảng csgh_koob:
insert into report.t_bieu1_csgh_koob
select 0 tt_ob,
                            row_number() over (partition by ds.thuebao_id order by ds.thuebao_id, nvl(bh.baohong_id,0) desc ) tt_bh  
                            , ds.*, 0 ob_id, bh.baohong_id, 0 nhanvien_id_ob
                            , 0 thuebao_id_daidien, cast(null as date) ngay_ob
                            , 0 giao_ttvt_quaob
                            , 0 baohong_id_ob
                            , bh.ngay_bh, bh.ngay_ht, bh.ttbh_id, bh.khoaphieu, bh.tinhtrang_id
					        , bh.ghichu_hong , bh.chitieu_tg, bh.nguoi_bh
							, bh.gio_conlai, bh.ghichu_xl, bh.ngayhen_bh_tu, bh.ngayhen_bh_den
                            , cast(null as date) ngay_hen_tu, cast(null as date) ngay_hen_den
                     from report.t_bieu1_ghtt ds
                     join report.t_bieu1_v_baohong bh on bh.thuebao_id=ds.thuebao_id and bh.ngay_bh>=ds.ngay_ktdc-45
                     where not exists (select 1 from report.t_bieu1_csgh_ob where thuebao_id=ds.thuebao_id);

-- Đẩy dữ liệu vào bảng giao_ttvt:
insert into report.t_bieu1_giao_ttvt
select o.*
                    , row_number() over (partition by o.thuebao_id order by o.thuebao_id, nvl(g.phieu_id,0) desc, pnv.ngaygiao desc) tt_gp  
--                        , g.nhanvien_th_id nhanvien_th_id_gp, pnv.nhanvien_th_id nhanvien_th_id_gpnv
                    , nvl(g.nhanvien_th_id, pnv.nhanvien_th_id) nhanvien_th_id_kt, g.ttph_id, g.ttbh_id ttbh_id_gp, g.phieu_id
                    , t.trangthai_bh, tp.trangthai_ph, g.ngaygiao, g.ngay_th, g.donvi_nhan_id, g.donvi_giao_id
                    , g.nhanvien_th_id, pnv.nhanvien_th_id nhanvien_nhanpct_id, t.trangthai_bh kqxl_bh
                    , dvg.ten_dv donvi_giao --, dvn.ten_dv doivt_nhanphieu, dvn.donvi_cha_id ttvt_id_nhanphieu
                    , nvth_pct.ma_nv manv_th_pct, nvth_pct.ten_nv tennv_th_pct
                 from 
                 (
                     select *
                     from report.t_bieu1_csgh_ob  bh where bh.tt_bh=1 
                     union all
                     select *
                     from report.t_bieu1_csgh_koob a where a.tt_bh=1) o    
                 left join baohong.giaophieu partition for (28) g on g.baohong_id=o.baohong_id 
                 left join baohong.giaophieu_nv partition for (28) pnv on  pnv.phieu_id=g.phieu_id and pnv.nhiemvu is not null   
                 left join baohong.trangthai_bh t on t.ttbh_id=o.ttbh_id
                 left join css.trangthai_ph tp on tp.ttph_id=g.ttph_id  
                 left join report.t_bieu1_dvth dvg on dvg.donvi_id = g.donvi_giao_id 
--                 join dv_vttp dvn on dvn.donvi_id = g.donvi_nhan_id
                 left join report.t_bieu1_nvdv nvth_pct on nvth_pct.nhanvien_id = g.nhanvien_th_id
                 where exists  ( select 1
                                       from css.huonggiao_ldv  partition for (28) ldv, css.huonggiao  partition for (28)  hg
                                       where ldv.huonggiao_id = hg.huonggiao_id and ldv.loaidv_dich_id = 5  and hg.huonggiao_id=g.huonggiao_id
                                      );

-- Đẩy dữ liệu vào bảng lsob:
insert into report.t_bieu1_lsob
select  row_number() over (partition by o.ob_id, o.thuebao_id order by o.thuebao_id,o.ob_id desc, ls.lsob_id desc ) tt_ls
                            , row_number() over (partition by o.ob_id, o.thuebao_id order by o.thuebao_id,o.ob_id desc, ls.lsob_id  ) tt_ls_dautien
                            , ls.lsob_id, ls.tt_ketnoi tt_ketnoi_ls, ls.nhanvien_id nhanvien_id_lsob
                            , ls.kq_ob kq_ob_ls, ls.kieu, ls.ngay_cn ngay_cn_ls, o.*
--                            , row_number() over (partition by o.ob_id order by o.ob_id desc, decode(nvob.khoi,2,2,0) desc, ls.lsob_id desc ) tt_nvkt_cnlsob_cuoi
                            , nvob.khoi khoi_nvcnlsob, nvob.ma_nv manv_cnlsob, nvob.ten_nv ten_nv_cnlsob, nvob.ten_tobh ten_to_nvcnlsob, nvob.ten_pbh ten_ph_nvcnlsob
                     from report.t_bieu1_v_outbound o
                     left join css.ls_ghtt_ob partition for (28) ls on ls.ob_id= o.ob_id and ls.thuebao_id=o.thuebao_id -- dc 14102024
                     left join report.t_bieu1_nvdv nvob on nvob.nhanvien_id = ls.nhanvien_id and ls.nhanvien_id is not null    --dc 14102024
                     where o.tt_ob=1 --and not exists (select 1 from giao_ttvt a where a.thuebao_id=o.thuebao_id)   
                           and nvl(ls.ngay_cn,to_date('20241001','yyyymmdd')) >=add_months(to_date('20241001','yyyymmdd'),-2) and nvl(ls.ngay_cn,to_date('20241001','yyyymmdd')) <add_months(to_date('20241001','yyyymmdd'),+2);

-- Đẩy dữ liệu vào bảng lsob_ttvt:
insert into report.t_bieu1_lsob_ttvt
select row_number() over (partition by a.baohong_id order by a.baohong_id desc, ls.lsob_id desc, ls.ngay_cn desc ) tt_ls 
                        , row_number() over (partition by a.baohong_id order by a.baohong_id desc, ls.lsob_id, ls.ngay_cn ) tt_ls_dautien 
                        , ls.lsob_id, ls.tt_ketnoi tt_ketnoi_ls, ls.nhanvien_id nhanvien_id_lsob
                        , ls.kq_ob kq_ob_ls, ls.kieu --, a.*, ls.*
                        , 0 tt_ob  
                        , a.tt_bh  
                        , a.khachhang_id, a.thuebao_id, a.ob_id , a.baohong_id
                        , a.thuebao_id_daidien, a.nhanvien_id_ob
                        , ls.ngay_hen ngay_hen_tu, ls.ngayhen_den ngay_hen_den, ls.ngay_cn ngay_cn_ls --bs 29082024
                        , ls.thang_kt, a.ngay_bh, a.ngay_ht, a.ma_tb
                        , nvob.khoi khoi_nvcnlsob, nvob.ma_nv manv_cnlsob, nvob.ten_nv ten_nv_cnlsob, nvob.ten_tobh ten_to_nvcnlsob, nvob.ten_pbh ten_ph_nvcnlsob --bs 29082024
                from report.t_bieu1_giao_ttvt a
                join css.ls_ghtt_ob partition for (28) ls on ls.phanvung_id = 28 and ls.baohong_id=a.baohong_id and ls.thuebao_id=a.thuebao_id and a.tt_bh=1  and a.tt_gp=1
                left join report.t_bieu1_nvdv nvob on nvob.nhanvien_id = ls.nhanvien_id and ls.nhanvien_id is not null    --dc 14102024
                where nvl(ls.ngay_cn,to_date('20241001','yyyymmdd')) >=add_months(to_date('20241001','yyyymmdd'),-2) and nvl(ls.ngay_cn,to_date('20241001','yyyymmdd')) <add_months(to_date('20241001','yyyymmdd'),+2);

-- Đẩy dữ liệu vào bảng trasau_kotamthu_cn:
insert into report.t_bieu1_trasau_kotamthu_cn
select g.khachhang_id,g.ma_tb,h.*, row_number() over (partition by h.thuebao_id order by h.thuebao_id, h.ngay_cn desc) tt_tb, 1 tb_trasau_kotamthu, report.t_bieu1_hdtb.hdtb_id
                     from report.t_bieu1_ghtt g
                     join css.ghtt_chuyendoi partition for (28) h on h.thuebao_id=g.thuebao_id and h.ngay_cn >= g.ngay_ktdc-45 and h.ngay_cn<add_months(to_date('20241001','yyyymmdd'),+2) and h.kieutra_id = 2
                     left join report.t_bieu1_hdtb on g.thuebao_id = report.t_bieu1_hdtb.hdtb_id
                     where g.trangthaitb_id not in (6,7,9) and not exists ( select 1 from report.t_bieu1_hd_ttgh_thanhcong b where  b.thuebao_id=h.thuebao_id)
                           and not exists ( select 1 from report.t_bieu1_phieu_dd b where tt_hd=1 and phieu_tt=0 and b.thuebao_id=h.thuebao_id);

-- Đẩy dữ liệu vào bảng xd_kq:
insert into report.t_bieu1_xd_kq
select thuebao_id,ma_tb, khachhang_id,ma_gd, 'thanh cong' ketqua_gh
                        , case when d.congvan_id_sau not in (190,343,483,49,545,8922) and ctv_id is not null  then 11 --GHTT thành công
                               when d.congvan_id_sau not in (190,343,483,49,545,8922) and ctv_id is null  then 12  --GHTT thành công thiếu thông tin ctv => sms
                               when d.congvan_id_sau in (190,343,483,49,545,8922) then 13 --tr? tr??c <3thang => tb trả sau trừ dần          
                          else 0 end gh_tc, loaihd_id, kieuld_id
                        , ctv_id, tthd_id, donvi_id_taodh, nhanvien_id_taodh, hdtb_id, hdkh_id , ngay_tt, ngay_tao_dh, ngay_ht, ngay_ktdc_tt
                 from report.t_bieu1_hd_ttgh_thanhcong d where d.tt_hdtc=1 
                 union all
                 select thuebao_id,ma_tb, khachhang_id,ma_gd, 'that bai: thanh ly' ketqua_gh, 2 gh_tc, loaihd_id, kieuld_id, ctv_id, tthd_id, donvi_id_taodh, nhanvien_id_taodh, hdtb_id, hdkh_id, ngay_tt, ngay_tao_dh, ngay_ht, ngay_ktdc_tt
                 from report.t_bieu1_tly b where tt_hd=1 
                 union all
                 select thuebao_id,ma_tb, khachhang_id,ma_gd, 'that bai: tam ngung' ketqua_gh, 2 gh_tc, loaihd_id, kieuld_id, ctv_id, tthd_id, donvi_id_taodh, nhanvien_id_taodh, hdtb_id, hdkh_id, ngay_tt, ngay_tao_dh, ngay_ht, ngay_ktdc_tt
                 from report.t_bieu1_tamngung b where tt_hd=1                 
                 union all
                 select thuebao_id,ma_tb, khachhang_id,ma_gd, 'that bai: phieu TP' ketqua_gh, 3 gh_tc, loaihd_id, kieuld_id, ctv_id, tthd_id, donvi_id_taodh, nhanvien_id_taodh, hdtb_id, hdkh_id, ngay_tt, ngay_tao_dh, ngay_ht, ngay_ktdc_tt
                 from report.t_bieu1_phieu_dd b where tt_hd=1 and phieu_tt=0
                 union all
                 select thuebao_id,ma_tb, khachhang_id,'ghtt_chuyendoi', 'that bai: TS ko tạm thu' ketqua_gh, 3 gh_tc, 0 loaihd_id, 0 kieuld_id, 0 ctv_id, 0 tthd_id, 0 donvi_id_taodh, 0 nhanvien_id_taodh, hdtb_id, 0 hdkh_id, null ngay_tt, null ngay_tao_dh, ngay_cn ngay_ht, null ngay_ktdc_tt
                 from report.t_bieu1_trasau_kotamthu_cn b where tt_tb=1;

-- Đẩy dữ liệu vào bảng kieunai:
insert into report.t_bieu1_kieunai
select b.khieunai_id,b.thuebao_id,b.ngay_gq, b.nd_khieunai noidung_kn, b.ketquakn_id, b.nhanvien_gq_id --, a.nv_xlkn, a.kqxl_kn
                         , row_number() over (partition by b.thuebao_id order by b.ngay_gq desc ) rn_kn 
                         , kqkn.noidung kqxl_kn, b.ma_kn
                         , nvk.ma_nv manv_xlkn, nvk.ten_nv ten_nv_xlkn 
                    from report.t_bieu1_can_gh a --ghtt a  dc 14102024
                    join qltn.khieunai partition for (28) b on b.thuebao_id=a.thuebao_id  and b.phanvung_id = 28
                    join qltn.giaophieu_kn partition for (28) c on c.khieunai_id = b.khieunai_id and c.ttph_id <>4 
                    left join qltn.ketqua_kn kqkn on kqkn.ketquakn_id = b.ketquakn_id --and kn.ketquakn_id is not null
                    left join report.t_bieu1_nvdv nvk on nvk.nhanvien_id = b.nhanvien_gq_id --and kn.nhanvien_gq_id is not null                    
                    join qltn.chude_kn dmkn on dmkn.chudekn_id = b.chudekn_id 
                    join qltn.loai_kn lkn on lkn.loai_id = dmkn.loai_id and lkn.loai_id in (2)
                    where   b.ngay_gq >= a.ngay_ktdc-45 --and kh.loaihd_id in (17,38,31,32)
                            and b.ngay_gq<add_months(to_date('20241001','yyyymmdd'),2)
                            and b.ttkn_id not in (5,6)
--                                        and exists (select 1 from can_gh where thuebao_id = b.thuebao_id)
                            and b.chudekn_id not in (35,79);

-- Đẩy dữ liệu vào bảng ls_ob:
insert into report.t_bieu1_ls_ob
select --ds.thuebao_id
                            ob.tt_ob  
                            , bh.tt_bh  
                            , ls.tt_ls  
--                            , row_number() over (partition by ds.khachhang_id,ds.thuebao_id order by ds.khachhang_id,ds.thuebao_id desc,ob.ob_id desc ) lap  
                            , ob.ob_id
                            , ls.ob_id lsob_id_saucung
                            , lsnc.lsob_id  lsob_id_saucung_nvkt
                            , ls.tt_ketnoi_ls tt_ketnoi_ls_saucung
                            , lsnc.tt_ketnoi_ls tt_ketnoi_ls_saucung_nvkt                            
--                            , ls.tt_ketnoi_ls
                            , bh.baohong_id, bh.tinhtrang_id
                            , ls.nhanvien_id_lsob, ob.nhanvien_id_ob
                            , case when bh.baohong_id is not null and lsnc.khoi_nvcnlsob=2 and lsnc.tt_ls=1 then lsnc.manv_cnlsob end manvkt_cnlsob  
                            , case when bh.baohong_id is not null and lsnc.khoi_nvcnlsob=2 and lsnc.tt_ls=1 then lsnc.ten_nv_cnlsob end ten_nvkt_cnlsob  
                            , case when bh.baohong_id is not null and lsnc.khoi_nvcnlsob=2 and lsnc.tt_ls=1 then lsnc.ngay_cn_ls end ngay_cn_ls_saucung_nvkt
                            , case when bh.baohong_id is not null and lsnc.khoi_nvcnlsob=2 and lsnc.tt_ls=1 then lsnc.kq_ob_ls end kq_ob_saucung_nvktcn
                            , case when bh.baohong_id is not null and lsnc.khoi_nvcnlsob=2 and lsnc.tt_ls=1 then lsnc.ten_to_nvcnlsob end ten_to_nvcnlsob_nvktcn
                            
--                            , ls.khoi_nvcnlsob, ls.manv_cnlsob, ls.ten_nv_cnlsob, ls.ten_to_nvcnlsob, ls.ten_ph_nvcnlsob
                            , ob.thuebao_id_daidien
                            , case when ls.ob_id is not null then ls.kq_ob_ls
                                   when ls.ob_id is null and bh.giao_ttvt_quaob=0 then lsnc.kq_ob_ls end kq_ob
--                            , dm.ketqua_ob
                            , ob.ngay_ob
                            , ds.*
                            , kq.ketqua_gh, kq.gh_tc
                            -- dc 20240613
                            , nvl(kq.kieuld_id, dd.kieuld_id)  kieuld_id, nvl(kq.loaihd_id, dd.loaihd_id) loaihd_id
                            , nvl(kq.hdtb_id, dd.hdtb_id) hdtb_id, nvl(kq.hdkh_id, dd.hdkh_id) hdkh_id
                            , nvl(kq.ma_gd, dd.ma_gd) ma_gd, nvl(kq.tthd_id, dd.tthd_id) tthd_id
                            , nvl(kq.ctv_id, dd.ctv_id) ctv_id
                            , nvl(kq.donvi_id_taodh, dd.donvi_id_taodh) donvi_id_taodh
                            , nvl(kq.nhanvien_id_taodh,dd.nhanvien_id_taodh) nhanvien_id_taodh, nvl(kq.ngay_tao_dh, dd.ngay_tao_dh) ngay_tao_dh
                            , nvl(kq.ngay_tt, dd.ngay_tt) ngay_tt, dd.ma_gd magd_chuaht
                            , nvl(kq.ngay_ht, dd.ngay_ht) ngay_ht
                            , bh.giao_ttvt_quaob, bh.ngay_bh, bh.ngaygiao, bh.nguoi_bh
                            , bh.trangthai_bh, bh.trangthai_ph, bh.ngayhen_bh_tu, bh.ngayhen_bh_den
                            , bh.ghichu_hong, bh.kqxl_bh, bh.ghichu_xl, bh.nhanvien_th_id
--                            , bh.hensuatu, bh.hensuaden
                            , bh.ttph_id, ls.kieu, bh.donvi_nhan_id, bh.donvi_giao_id, bh.chitieu_tg, bh.gio_conlai
--                            , bh.doivt_nhanphieu, bh.ttvt_id_nhanphieu
                            , ob.ngay_hen_tu, ob.ngay_hen_den, ob.ghichu_ob ghichu_ob_saucung
                            , bh.donvi_giao, bh.manv_th_pct, bh.tennv_th_pct --, bh.doivt_nhan_pct
                            , ob.manv_ob, ob.tennv_ob, ob.dvql_nvob
                            , bh.ngay_th, bh.nhanvien_nhanpct_id
                            , lsd.kq_ob_ls kq_ls_ob_dautien
                            , lsdttvt.kq_ob_ls kq_ls_ob_dautien_nvkt
                            , ls.kq_ob_ls kq_ls_ob_saucung
                            , lsnc.kq_ob_ls kq_ls_ob_saucung_nvkt --, decode(bh.baohong_id, null, lsd.kq_ob_ls, lsdttvt.kq_ob_ls) kq_ob_ls
                            , kh.ma_kh, kh.ten_kh, kh.so_dt sdt_kh , kh.diachi_kh  --dieu chinh 13102024
                            , kh.phanloaikh_id --Phuc bo sung 28102024
                     from report.t_bieu1_ghtt ds
                     left join report.t_bieu1_v_outbound ob on ob.thuebao_id= ds.thuebao_id and ob.tt_ob=1 --ob sau cung
--                     left join ob  bh on bh.khachhang_id= ds.khachhang_id and bh.tt_bh=1 and bh.baohong_id is not null
                     left join report.t_bieu1_giao_ttvt bh on bh.thuebao_id=ds.thuebao_id and bh.tt_gp=1
                     left join report.t_bieu1_lsob ls on ls.ob_id=ob.ob_id and ls.thuebao_id=ds.thuebao_id and ls.tt_ls=1  -- ls ob sau cung
                     left join report.t_bieu1_lsob_ttvt lsnc on lsnc.baohong_id=bh.baohong_id and lsnc.tt_ls=1 and bh.tt_gp=1   -- ls ob sau cung
----                     left join css.ghtt_ketqua dm on dm.kqob_id = ls.kq_ob_ls
                     left join report.t_bieu1_xd_kq  kq on kq.thuebao_id = ds.thuebao_id
                     left join report.t_bieu1_phieudd_tn dd on dd.thuebao_id = ds.thuebao_id --and dd.tt_hd=1 and dd.phieu_tt=1
                     left join report.t_bieu1_lsob lsd on lsd.ob_id=ob.ob_id and lsd.thuebao_id=ds.thuebao_id and lsd.tt_ls_dautien=1  -- ls ob dau tien
                     left join report.t_bieu1_lsob_ttvt lsdttvt on lsdttvt.baohong_id=bh.baohong_id and lsdttvt.tt_ls_dautien=1 and bh.tt_gp=1  -- ls ob dau tien
                     left join css.db_khachhang partition for (28) kh on kh.khachhang_id = ds.khachhang_id and kh.phanvung_id = 28;

-- Đẩy dữ liệu vào bảng ds_bl:
insert into report.t_bieu1_ds_bl
select * from (
                        select a.*,b.file_name, b.ngay_cn, b.nguoi_cn, nd.ten_nd 
                               , row_number() over(partition by a.loai,a.ma order by b.id desc ) rn 
                        from css.ghtt_blacklist partition for (28) a , css.ghtt_blacklist_file partition for (28) b, admin.nguoidung nd
                        where a.upload_id=b.id and b.nguoi_cn = nd.ma_nd and nd.phanvung_id=28
                    ) aa 
                    where  aa.rn=1 and aa.sudung=1;

-- Đẩy dữ liệu vào bảng ds_den:
insert into report.t_bieu1_ds_den
select  ds.thuebao_id, bl.ngay_cn, bl.nguoi_cn, bl.ten_nd, bl.rn 
                    from  report.t_bieu1_ls_ob ds, report.t_bieu1_ds_bl bl where bl.rn=1 and  (bl.loai=1 and bl.ma=ds.ma_kh)
                    union 
                    select  ds.thuebao_id, bl.ngay_cn, bl.nguoi_cn, bl.ten_nd, bl.rn 
                    from  report.t_bieu1_ls_ob ds, report.t_bieu1_ds_bl bl where bl.rn=1 and  (bl.loai=2 and bl.ma=ds.ma_tt)
                    union
                    select  ds.thuebao_id, bl.ngay_cn, bl.nguoi_cn, bl.ten_nd, bl.rn 
                    from  report.t_bieu1_ls_ob ds, report.t_bieu1_ds_bl bl where bl.rn=1 and  (bl.loai=3 and bl.ma=ds.ma_tb);

-- Đẩy dữ liệu vào bảng ct_bieu1:
insert into report.t_bieu1_ct_bieu1
select  
--                        t.*
                        decode(b.thuebao_id,null, decode(t.chuquan_id,264, 264, 266,266,t.pbh_id),999) pbh_id, decode(b.thuebao_id, null, decode(t.chuquan_id,264, 'Ðvcq Newlife', 266,'Ðvcq Viễn Thông Hệ 1',pb.ten_dv),'Ðvcq blacklist') ten_pbh
                        , t.donvi_id, ttvt.ten_dv
                        , t.so_dt, t.sdt_lh, t.ma_tt, t.doivt_id --bo sung 22/08
                        , 1 tb_can_ghtt
                        , case when ctv.khoi=2 and nvl(t.gh_tc,0)=11  then 1 else 0 end tb_thanhcong_ttvt
                        , case when ctv.khoi=1 and nvl(t.gh_tc,0)=11  then 1 else 0 end tb_thanhcong
                        , case when ctv.khoi=4 and nvl(t.gh_tc,0)=11  then 1 else 0 end tb_thanhcong_htkh
                        , case when (gh_tc=12 or (ctv.khoi is null and nvl(t.gh_tc,0)=11) ) 
                                    and t.ngay_dk_sau < t.ngay_ktdc-45 then 1 else 0 end tb_thanhcong_truocky
                        , case when (gh_tc=12 or (ctv.khoi is null and nvl(t.gh_tc,0)=11) ) 
                                    and t.ngay_dk_sau >= t.ngay_ktdc-45 then 1 else 0 end tb_sms

                        , case when t.baohong_id is not null and (t.gh_tc=3  or (gh_tc is null and ( kq_ls_ob_saucung in (4,12) or kq_ls_ob_saucung_nvkt in (4,12)) )) 
                                    and t.trangthaitb_id not in (6,7,9) 
                                    and nvl(t.gh_tc,0) not in (11,12,13) then 1 else 0 end tb_trasau_ttvt
                        , case when t.baohong_id is null and (t.gh_tc=3  or (gh_tc is null and ( kq_ls_ob_saucung in (4,12) or kq_ls_ob_saucung_nvkt in (4,12)) )) 
                                    and t.trangthaitb_id not in (6,7,9)
                                    and nvl(t.gh_tc,0) not in (11,12,13) and nvl(dvdh.khoi,0) != 4 then 1 else 0 end tb_trasau
                        , case when t.baohong_id is null and (t.gh_tc=3  or (gh_tc is null and ( kq_ls_ob_saucung in (4,12) or kq_ls_ob_saucung_nvkt in (4,12)) )) 
                                    and t.trangthaitb_id not in (6,7,9)
                                    and nvl(t.gh_tc,0) not in (11,12,13) and nvl(dvdh.khoi,0) = 4  then 1 else 0 end tb_trasau_htkh
                                    
                        , case when t.baohong_id is not null and gh_tc=13  then 1 else 0 end tb_trasau_trudan_ttvt
                        , case when t.baohong_id is null and gh_tc=13  and nvl(dvdh.khoi,0) != 4 then 1 else 0 end tb_trasau_trudan
                        , case when t.baohong_id is null and gh_tc=13 and nvl(dvdh.khoi,0) = 4 then 1 else 0 end tb_trasau_trudan_htkh

                        , case when (t.baohong_id is not null and ( gh_tc=2 or t.trangthaitb_id in (6,7,9))  and nvl(t.kq_ls_ob_dautien_nvkt,0)<>8 and nvl(t.gh_tc,0) not in (11,12,13) ) then 1 else 0 end tb_tly_ttvt
                        , case when ( (t.baohong_id is null and ( gh_tc=2 or t.trangthaitb_id in (6,7,9)))
                                       or (t.baohong_id is not null and ( gh_tc=2 or t.trangthaitb_id in (6,7,9))  and nvl(t.kq_ls_ob_dautien_nvkt,0)=8 ))
                                     and nvl(t.gh_tc,0) not in (11,12,13) and nvl(dvdh.khoi,0) != 4 then 1 else 0 end tb_tly
                        , case when ( (t.baohong_id is null and ( gh_tc=2 or t.trangthaitb_id in (6,7,9)))
                                       or (t.baohong_id is not null and ( gh_tc=2 or t.trangthaitb_id in (6,7,9))  and nvl(t.kq_ls_ob_dautien_nvkt,0)=8 ))
                                     and nvl(t.gh_tc,0) not in (11,12,13) and nvl(dvdh.khoi,0) = 4 then 1 else 0 end tb_tly_htkh

                        , case when (t.baohong_id is not null and t.ngay_ktdc >= trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9)) 
                                or (t.baohong_id is null and t.ngay_ktdc >= trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9) and nvl(dvdh.khoi,0)=2 and loaihd_id in (32,31))  
                                then 1 else 0 end tb_dang_thuchien_trongky_ttvt
                        , case when t.baohong_id is null and t.ngay_ktdc >= trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9) and nvl(dvdh.khoi,0) != 4 
                                and not (nvl(dvdh.khoi,0)=2 and loaihd_id in (32,31)) then 1 else 0 end tb_dang_thuchien_trongky
                        , case when t.baohong_id is null and t.ngay_ktdc >= trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9) and nvl(dvdh.khoi,0) = 4 then 1 else 0 end tb_dang_thuchien_trongky_htkh
                        , case when (t.baohong_id is not null and t.ngay_ktdc < trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9))
                                or (t.baohong_id is null and t.ngay_ktdc < trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9) and nvl(dvdh.khoi,0)=2 and loaihd_id in (32,31)) 
                                then 1 else 0 end tb_dang_thuchien_quaky_ttvt
                        , case when t.baohong_id is null and t.ngay_ktdc < trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9) and nvl(dvdh.khoi,0) != 4 
                                and not (nvl(dvdh.khoi,0)=2 and loaihd_id in (32,31)) then 1 else 0 end tb_dang_thuchien_quaky
                        , case when t.baohong_id is null and t.ngay_ktdc < trunc(sysdate) and gh_tc is null and nvl(kq_ls_ob_saucung,0) not in (4,12) and nvl(kq_ls_ob_saucung_nvkt,0) not in (4,12) and t.trangthaitb_id not in (6,7,9) and nvl(dvdh.khoi,0) = 4 then 1 else 0 end tb_dang_thuchien_quaky_htkh
                        , 0 tong
--                        , t.tt_ketnoi_ls
                        , t.baohong_id, t.trangthai_bh, t.trangthai_ph, t.nhanvien_id_lsob, t.thuebao_id_daidien--, t.kq_ob kq_ob_saucung
                        , t.kq_ls_ob_dautien 
                        , t.thanhtoan_id, t.kq_ls_ob_saucung, t.kq_ls_ob_saucung_nvkt, t.kq_ls_ob_dautien_nvkt --, lsd.kq_ob_ls
--                        , t.ketqua_ob
                        , t.thuebao_id, t.khachhang_id, t.giao_ttvt_quaob
                        , t.ma_tb, t.ngay_ktdc, t.ngay_insert, t.donvi_id ttvt_id, t.thang_kt, t.congvan_id_sau, t.ngay_dk_sau, t.rkm_id_sau
                        , t.ngay_bddc_sau, t.ngay_ktdc_sau, t.ngay_huy_sau, t.ngay_thoai_sau, t.ngay_ht
                        , t.sothang, t.ten_Km, t.ten_ctkm, t.tien_dc
                        , t.ghtt_thanhcong, t.trangthaitb_id, ttr.trangthai_tb, t.ten_tb, t.diachi_ld, t.ngay_td
                        , t.hdtb_id, nvl(t.hdkh_id,0) hdkh_id, t.ma_gd, t.tthd_id  --** dc
                        , t.ketqua_gh, t.gh_tc, t.ctv_id
                        , ctv.ma_nv manv_tiepthi, ctv.ten_nv ten_nv_tiepthi, ctv.ten_pbh ten_pb_tiepthi, ctv.ten_tobh ten_to_tiepthi
                        , ctv.khoi, t.donvi_id_taodh, dvdh.ten_dv ten_dv_taodh
                         , t.nhanvien_id_taodh, nvdh.ma_nv manv_taodh, nvdh.ten_nv ten_nv_taodh, nvdh.nd_ipcc, t.magd_chuaht --**dc
                        , t.ngay_tao_dh, t.ngay_tt, nvl(dvdh.khoi,0) khoi_dvdh
                        , t.ngay_ob, t.nhanvien_id_ob
--                        , nvob.ma_nv manv_ob, nvob.ten_nv ten_nv_ob, nvob.ten_tobh ten_to_ob, nvob.ten_pbh ten_ph_ob --**dc
                        , t.ngay_bh, t.nguoi_bh, t.chitieu_tg, t.gio_conlai, t.nhanvien_th_id, t.ngayhen_bh_tu, t.ngayhen_bh_den
                        , case when t.tinhtrang_id =1999 then 'CSKH luồng GHTT'
                               when t.tinhtrang_id=2999 then 'Báo hỏng CSKH trả trước' end luonggiao_ttvt
                        , t.ghichu_hong, t.ghichu_xl, t.kqxl_bh
                        , t.ngay_hen_tu, t.ngay_hen_den
--                        , t.hensuatu, t.hensuaden                        
                        , t.ngay_ktdc_tt, b.ngay_cn ngay_cn_blacklist, b.nguoi_cn ma_nd_cn_blacklist, b.ten_nd nguoi_cn_blacklist
                        , t.thang_huy_sau, t.nguondb_sau, t.dichvuvt_id
                        , t.loaitb_id, t.ttph_id, case when t.kieu=2 then 'TTVT'
                                                        when t.kieu=1 then 'TTKD'
                                                        else 'Tu dong'
                                                        end Donvi_cn_ob_cuoi
                        , t.donvi_nhan_id, t.donvi_giao_id, t.ngaygiao
                        , t.ghichu_ob_saucung, t.tt_ketnoi_ls_saucung, t.loaihd_id, t.kieuld_id
                        , t.donvi_giao --, t.doivt_nhan_pct
--                        , t.doivt_nhanphieu, t.ttvt_id_nhanphieu
                        , t.manv_th_pct, t.tennv_th_pct
                        , t.manv_ob, t.tennv_ob, t.dvql_nvob
--                        , lsnvkt.ngay_cn_ls ngay_cn_ls_saucung_nvkt
--                        , lsnvkt.manv_cnlsob manvkt_cnlsob, lsnvkt.ten_nv_cnlsob ten_nvkt_cnlsob, lsnvkt.kq_ob_ls kq_ob_saucung_nvktcn 
                        , t.ngay_cn_ls_saucung_nvkt, t.ten_to_nvcnlsob_nvktcn
                        , t.manvkt_cnlsob, t.ten_nvkt_cnlsob, t.kq_ob_saucung_nvktcn   -- nvkt cập nhật cuối bs ngay 20082024                      
                        , t.khuvuc_id
--                        ,thkh.sltb_theokh
                        , t.ngay_th
                        , nvnpct.ma_nv manv_nhanphieu, nvnpct.ten_nv tennv_nhanphieu
                        , t.ma_kh, t.ten_kh, t.sdt_kh , t.diachi_kh --dieu chinh 13102024
                        , hentt.ngay_hen ngayhen_tt, hentt.kq_duyet_hen_tt
                        , hentt.ma_nv ld_duyet, hentt.ten_nv ten_ld_duyet -- a.tocdo_moi
                        , hentt.tien_tamthu, hentt.phi_ttn, hentt.tien_datcoc
                        , hentt.ht_tra, hentt.kenh_thu--, t.tt_hd
                        , hentt.tt_thanhtoan, hentt.ht_tra_id, hentt.ngay_tt_thutien
                        , hentt.manv_thungan, hentt.tennv_thungan    
                        , case when hentt.hdtb_id is not null and ((trunc(sysdate)-trunc(t.ngay_tao_dh) > 5 and nvl(kq_duyet_hen_tt,2) = 2 ) or kq_duyet_hen_tt = 0 ) then ngay_ktdc else hentt.ngay_hen end ngayhen_tt_cn
                        , t.phanloaikh_Id
                    from report.t_bieu1_ls_ob t
                    left join report.t_bieu1_dv_ttkd pb on pb.donvi_id = t.pbh_id
                    left join report.t_bieu1_dv_vttp ttvt on ttvt.donvi_id = t.donvi_id
                    left join report.t_bieu1_nvdv ctv on ctv.nhanvien_id = t.ctv_id --and t.ctv_id is not null
                    left join report.t_bieu1_nvdv nvdh on nvdh.nhanvien_id = t.nhanvien_id_taodh --and t.nhanvien_id_taodh is not null
                    left join report.t_bieu1_nvdv nvnpct on nvnpct.nhanvien_id = t.nhanvien_nhanpct_id
--                    left join nvdv nvob on nvob.nhanvien_id = t.nhanvien_id_ob
                    left join report.t_bieu1_dvth dvdh on dvdh.donvi_id = t.donvi_id_taodh --and t.ctv_id is not null
                    left join report.t_bieu1_ds_den b on b.thuebao_id=t.thuebao_id and b.rn=1
                    left join css.trangthai_tb ttr on ttr.trangthaitb_id=t.trangthaitb_id
                    left join report.t_bieu1_hen_tt_donhang hentt on hentt.hdtb_id=t.hdtb_id and t.hdtb_id is not null and hentt.tt_ptt = 1;

-- Đẩy dữ liệu vào bảng ct_bieu1_rp:
insert into report.t_bieu1_ct_bieu1_rp
select t.*
                    , decode(t.tt_ketnoi_ls_saucung, 1, 'Gặp được khách hàng', 2, 'KH không nghe máy', 3, 'Tín hiệu không liên lạc được',t.tt_ketnoi_ls_saucung) tt_ketnoi_ls_saucung_
                    , decode(t.dichvuvt_id, 4, 'Băng rộng cố định',t.dichvuvt_id) dichvu_vt
                    , decode(t.loaitb_id,58,'Fiber',61,'MyTV',171,'MyTV B2B',210,'Wifi Mesh',222,'Indoor Camera PT',224,'Outdoor Camera PT',274,'Wifi Mesh TM') loaihinh_tb
                    , case when t.phanloaikh_id in (1,2,3,4,6,7,8,17) then 'DN' else 'CN' end loai_kh
--                    , hentt.ngay_hen ngayhen_tt, hentt.kq_duyet_hen_tt
--                    , hentt.ma_nv ld_duyet, hentt.ten_nv ten_ld_duyet -- a.tocdo_moi
--                    , hentt.tien_tamthu, hentt.phi_ttn, hentt.tien_datcoc
--                    , hentt.ht_tra, hentt.kenh_thu--, t.tt_hd
--                    , hentt.tt_thanhtoan, hentt.ht_tra_id, hentt.ngay_tt_thutien
--                    , hentt.manv_thungan, hentt.tennv_thungan
--                    , a.kq_ob_bd
--                    , a.kq_ob_ghtt
--                    , a.ghichu_obbd
----                    , a.nv_hen --nv hen loai hen nao???
                    , kn.khieunai_id, kn.ma_kn, kn.noidung_kn, kn.kqxl_kn
                    , kn.manv_xlkn, kn.ten_nv_xlkn --, kn.nv_xlkn --, a.ngay_hethan_tamdung
--                    , kh.ma_kh, kh.ten_kh, kh.so_dt sdt_kh , kh.diachi_kh
--                    , tb_can_ghtt, tb_thanhcong_ttvt, tb_thanhcong, tb_thanhcong_htkh, tb_thanhcong_truocky, tb_sms, tb_trasau_ttvt, tb_trasau, tb_trasau_htkh, tb_trasau_trudan_ttvt, tb_trasau_trudan, tb_trasau_trudan_htkh, tb_tly_ttvt, tb_tly, tb_tly_htkh 
--                    , tb_dang_thuchien_trongky_ttvt, tb_dang_thuchien_trongky, tb_dang_thuchien_trongky_htkh, tb_dang_thuchien_quaky_ttvt, tb_dang_thuchien_quaky, tb_dang_thuchien_quaky_htkh
--                    , case when hentt.hdtb_id is not null and ((trunc(sysdate)-trunc(t.ngay_tao_dh) > 5 and nvl(kq_duyet_hen_tt,2) = 2 /*chua duyet*/) or kq_duyet_hen_tt = 0 /*khong dong y*/) then ngay_ktdc else hentt.ngay_hen end ngayhen_tt_cn
                 from report.t_bieu1_ct_bieu1 t
--                 left join css.db_khachhang partition for (28) kh on kh.khachhang_id = t.khachhang_id and kh.phanvung_id = 28
--                 left join css.db_thanhtoan partition for (28) dbtt on dbtt.thanhtoan_id = t.thanhtoan_id and kh.phanvung_id = 28
                 left join css.kieu_ld k on k.kieuld_id=t.kieuld_id and t.kieuld_id is not null
--                 left join hen_tt_donhang hentt on hentt.hdtb_id=t.hdtb_id and t.hdtb_id is not null and hentt.tt_ptt = 1
                 left join report.t_bieu1_kieunai kn on kn.thuebao_id = t.thuebao_id and kn.rn_kn=1;

-- Đẩy dữ liệu vào bảng ipcc:
insert into report.t_bieu1_ipcc
select khachhang_id, max( cham ) kqtg_cham, max(tg_dt) tg_dt
                          from (                  
                                  select  
                                        ip.* , case when tg_dt is null then -1
                                                      when tg_dt>=0 and tg_dt<10 then 0 else 1 end cham 
                                  from dhsx.ghtt_ipcc partition for (28) ip 
                                  where ip.ngay_ktdc >= to_date('20241001','yyyymmdd') and ip.ngay_ktdc < last_day(to_date('20241001','yyyymmdd'))+1
                          )
                          group by khachhang_id;

-- Đẩy dữ liệu vào bảng ct_bieu1_ab:
insert into report.t_bieu1_ct_bieu1_ab
select  t.*, ip.tg_dt, nvl(ip.kqtg_cham,-1) kqtg_cham, dc.ma_gd magd_dc, ob.co_kqob
                    from report.t_bieu1_ct_bieu1_rp t 
                    left join report.t_bieu1_ipcc ip on ip.khachhang_id = t.khachhang_id
                    left join report.t_bieu1_dichchuyen_dd dc on dc.thuebao_id = t.thuebao_id
                    left join (SELECT ob.khachhang_id, max(nvl2(ls.kq_ob,1,0)) co_kqob
                                 FROM report.t_bieu1_v_outbound ob left join css.ls_ghtt_ob partition for(28) ls on ob.ob_id=ls.ob_id and ob.thuebao_id=ls.thuebao_id
                                 group by ob.khachhang_id
                                 )ob on t.khachhang_id=ob.khachhang_id 
                    where (t.tb_dang_thuchien_trongky_ttvt + t.tb_dang_thuchien_trongky + t.tb_dang_thuchien_trongky_htkh + t.tb_dang_thuchien_quaky_ttvt + t.tb_dang_thuchien_quaky + t.tb_dang_thuchien_quaky_htkh)>0;

--Câu lệnh báo cáo:
select * from report.t_bieu1_ct_bieu1_rp