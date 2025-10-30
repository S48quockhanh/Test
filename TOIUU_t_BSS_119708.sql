-- T?o b?ng v_taphopthuebao:
drop table report.t_bss_119708_v_taphopthuebao purge;
create global temporary table report.t_bss_119708_v_taphopthuebao (
  "THUEBAO_ID" NUMBER(12,0),
  "HDTB_ID" NUMBER(10,0) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bss_119708_v_taphopthuebao_THUEBAO_ID on report.t_bss_119708_v_taphopthuebao(THUEBAO_ID);
create index report.idx_t_bss_119708_v_taphopthuebao_HDTB_ID on report.t_bss_119708_v_taphopthuebao(HDTB_ID);

-- T?o b?ng v_donvi_thuchien:
drop table report.t_bss_119708_v_donvi_thuchien purge;
create global temporary table report.t_bss_119708_v_donvi_thuchien (
  "HDTB_ID" NUMBER(10,0),
  "TTPH_ID" NUMBER,
  "DONVI_ID_TTDHTT" NUMBER,
  "NGAY_TTDHTT_NHAN" DATE,
  "NHANVIEN_ID_TTDHTT" NUMBER,
  "NGAYTRA_TTDHTT" DATE,
  "ND_TRA_TTDHTT" VARCHAR2(1000),
  "LYDOTRA_ID_TTDHTT" NUMBER,
  "DONVI_ID_TTVT" NUMBER,
  "NGAY_TTVT_NHAN" DATE,
  "NHANVIEN_ID_TTVT" NUMBER,
  "NHANVIEN_ID_TTVT_TH" NUMBER,
  "NGAYTRA_TTVT" DATE,
  "ND_TRA_TTVT" VARCHAR2(1000),
  "LYDOTRA_ID_TTVT" NUMBER
) on commit delete rows;
create index report.idx_t_bss_119708_v_donvi_thuchien_HDTB_ID on report.t_bss_119708_v_donvi_thuchien(HDTB_ID);
create index report.idx_t_bss_119708_v_donvi_thuchien_TTPH_ID on report.t_bss_119708_v_donvi_thuchien(TTPH_ID);
create index report.idx_t_bss_119708_v_donvi_thuchien_NGAY_TTDHTT_NHAN on report.t_bss_119708_v_donvi_thuchien(NGAY_TTDHTT_NHAN);
create index report.idx_t_bss_119708_v_donvi_thuchien_NGAY_TTVT_NHAN on report.t_bss_119708_v_donvi_thuchien(NGAY_TTVT_NHAN);

-- T?o b?ng go:
drop table report.t_bss_119708_go purge;
create global temporary table report.t_bss_119708_go (
  "HDTB_ID" NUMBER(10,0),
  "NGAY_TTVT_NHAN_GO" VARCHAR2(19),
  "NGAY_CN_GO" VARCHAR2(19),
  "DONVI_NHAN_ID" NUMBER(10,0),
  "DOIVT_GO" VARCHAR2(500) NOT NULL ENABLE,
  "TTVT_GO" NUMBER(8,0) NOT NULL ENABLE,
  "TENTTVT_GO" VARCHAR2(500) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bss_119708_go_HDTB_ID on report.t_bss_119708_go(HDTB_ID);
create index report.idx_t_bss_119708_go_NGAY_TTVT_NHAN_GO on report.t_bss_119708_go(NGAY_TTVT_NHAN_GO);
create index report.idx_t_bss_119708_go_NGAY_CN_GO on report.t_bss_119708_go(NGAY_CN_GO);
create index report.idx_t_bss_119708_go_DONVI_NHAN_ID on report.t_bss_119708_go(DONVI_NHAN_ID);

-- T?o b?ng v_taphopthuebao_dv:
drop table report.t_bss_119708_v_taphopthuebao_dv purge;
create global temporary table report.t_bss_119708_v_taphopthuebao_dv (
  "THUEBAO_ID" NUMBER(12,0),
  "HDTB_ID" NUMBER(10,0) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bss_119708_v_taphopthuebao_dv_THUEBAO_ID on report.t_bss_119708_v_taphopthuebao_dv(THUEBAO_ID);
create index report.idx_t_bss_119708_v_taphopthuebao_dv_HDTB_ID on report.t_bss_119708_v_taphopthuebao_dv(HDTB_ID);

-- T?o b?ng v_giaophieu_tbi:
drop table report.t_bss_119708_v_giaophieu_tbi purge;
create global temporary table report.t_bss_119708_v_giaophieu_tbi (
  "HDTB_ID" NUMBER(10,0),
  "LOAI_TBI" VARCHAR2(150) NOT NULL ENABLE,
  "TINHTRANG_TBI" VARCHAR2(70),
  "KIEU_TBI" VARCHAR2(70) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bss_119708_v_giaophieu_tbi_HDTB_ID on report.t_bss_119708_v_giaophieu_tbi(HDTB_ID);

-- T?o b?ng v_goicuoc_tocdo:
drop table report.t_bss_119708_v_goicuoc_tocdo purge;
create global temporary table report.t_bss_119708_v_goicuoc_tocdo (
  "THUEBAO_ID" NUMBER(12,0),
  "TOCDO_ID" NUMBER(10,0),
  "TOCDO" VARCHAR2(150),
  "MA_TD" VARCHAR2(100),
  "MUCCUOC" VARCHAR2(100),
  "THUONGHIEU" VARCHAR2(200)
) on commit delete rows;
create index report.idx_t_bss_119708_v_goicuoc_tocdo_THUEBAO_ID on report.t_bss_119708_v_goicuoc_tocdo(THUEBAO_ID);
create index report.idx_t_bss_119708_v_goicuoc_tocdo_TOCDO_ID on report.t_bss_119708_v_goicuoc_tocdo(TOCDO_ID);
create index report.idx_t_bss_119708_v_goicuoc_tocdo_MA_TD on report.t_bss_119708_v_goicuoc_tocdo(MA_TD);

-- T?o b?ng v_baoton_pct:
drop table report.t_bss_119708_v_baoton_pct purge;
create global temporary table report.t_bss_119708_v_baoton_pct (
  "HDTB_ID" NUMBER(10,0),
  "NHANVIEN_BT_ID" NUMBER(12,0) NOT NULL ENABLE,
  "DONVI_BT_ID" NUMBER(12,0) NOT NULL ENABLE,
  "LYDOTONTC_ID" NUMBER(5,0) NOT NULL ENABLE,
  "NGAY_BT" DATE NOT NULL ENABLE,
  "LYDOTON_TC" VARCHAR2(2000),
  "NHOMTON_ID" NUMBER(5,0) NOT NULL ENABLE,
  "NHOM_TON" VARCHAR2(100)
) on commit delete rows;
create index report.idx_t_bss_119708_v_baoton_pct_HDTB_ID on report.t_bss_119708_v_baoton_pct(HDTB_ID);
create index report.idx_t_bss_119708_v_baoton_pct_NHANVIEN_BT_ID on report.t_bss_119708_v_baoton_pct(NHANVIEN_BT_ID);
create index report.idx_t_bss_119708_v_baoton_pct_DONVI_BT_ID on report.t_bss_119708_v_baoton_pct(DONVI_BT_ID);
create index report.idx_t_bss_119708_v_baoton_pct_LYDOTONTC_ID on report.t_bss_119708_v_baoton_pct(LYDOTONTC_ID);
create index report.idx_t_bss_119708_v_baoton_pct_NGAY_BT on report.t_bss_119708_v_baoton_pct(NGAY_BT);
create index report.idx_t_bss_119708_v_baoton_pct_NHOMTON_ID on report.t_bss_119708_v_baoton_pct(NHOMTON_ID);

-- T?o b?ng v_hen:
drop table report.t_bss_119708_v_hen purge;
create global temporary table report.t_bss_119708_v_hen (
  "HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
  "GIOHEN_TU" DATE,
  "GIOHEN_DEN" DATE,
  "NGAY_CN" DATE NOT NULL ENABLE,
  "NVDAU" VARCHAR2(50) NOT NULL ENABLE,
  "DVDAU" NUMBER(10,0),
  "NVCUOI" VARCHAR2(50),
  "DVCUOI" NUMBER(10,0),
  "TEN_DVDAU" VARCHAR2(500),
  "TEN_DVCUOI" VARCHAR2(500),
  "GIOHEN_TU1" DATE,
  "GIOHEN_DEN1" DATE,
  "NGAY_CN1" DATE,
  "DVPHONGHENDAU" VARCHAR2(500),
  "DVPHONGHENCUOI" VARCHAR2(500),
  "DVCTYHENDAU" VARCHAR2(500),
  "DVCTYHENCUOI" VARCHAR2(500)
) on commit delete rows;
create index report.idx_t_bss_119708_v_hen_HDTB_ID on report.t_bss_119708_v_hen(HDTB_ID);
create index report.idx_t_bss_119708_v_hen_NGAY_CN on report.t_bss_119708_v_hen(NGAY_CN);
create index report.idx_t_bss_119708_v_hen_NGAY_CN1 on report.t_bss_119708_v_hen(NGAY_CN1);

-- T?o b?ng v_phanra_diachild:
drop table report.t_bss_119708_v_phanra_diachild purge;
create global temporary table report.t_bss_119708_v_phanra_diachild (
  "THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
  "SONHA" VARCHAR2(500),
  "KHU" VARCHAR2(150),
  "DUONG" VARCHAR2(150),
  "AP" VARCHAR2(150),
  "PHUONG" VARCHAR2(100),
  "QUAN" VARCHAR2(200),
  "TINH" VARCHAR2(100)
) on commit delete rows;
create index report.idx_t_bss_119708_v_phanra_diachild_THUEBAO_ID on report.t_bss_119708_v_phanra_diachild(THUEBAO_ID);

-- T?o b?ng v_thuebao_site:
drop table report.t_bss_119708_v_thuebao_site purge;
create global temporary table report.t_bss_119708_v_thuebao_site (
  "THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
  "SITE_ID" VARCHAR2(100)
) on commit delete rows;
create index report.idx_t_bss_119708_v_thuebao_site_THUEBAO_ID on report.t_bss_119708_v_thuebao_site(THUEBAO_ID);
create index report.idx_t_bss_119708_v_thuebao_site_SITE_ID on report.t_bss_119708_v_thuebao_site(SITE_ID);

-- T?o b?ng v_bdtb_1:
drop table report.t_bss_119708_v_bdtb_1 purge;
create global temporary table report.t_bss_119708_v_bdtb_1 (
  "BDTB_ID" NUMBER(10,0) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bss_119708_v_bdtb_1_BDTB_ID on report.t_bss_119708_v_bdtb_1(BDTB_ID);

-- T?o b?ng v_bdtb_detail:
drop table report.t_bss_119708_v_bdtb_detail purge;
create global temporary table report.t_bss_119708_v_bdtb_detail (
  "HDTB_ID" NUMBER(10,0),
  "BDTB_ID" NUMBER,
  "MA_LT" VARCHAR2(55),
  "HOPCAP_P" VARCHAR2(400),
  "DOICAP_P" NUMBER,
  "TUCAP_P" VARCHAR2(236),
  "CAP_P" VARCHAR2(400),
  "DOICAP_GOC" NUMBER,
  "TUCAP_GOC" VARCHAR2(400),
  "CAP_GOC" VARCHAR2(400),
  "TUYENCAP" VARCHAR2(100),
  "LIENTU" VARCHAR2(50),
  "BRAS_ID" NUMBER,
  "DSLAM_ID" NUMBER,
  "PORT_ID" NUMBER,
  "VCI_VPI_ID" NUMBER,
  "PORT_PE" VARCHAR2(100),
  "SLOT_PE" VARCHAR2(100),
  "WAN_IP" VARCHAR2(100),
  "LAN_IP" VARCHAR2(300),
  "VRF" VARCHAR2(400),
  "LINK" VARCHAR2(400),
  "SERIAL" VARCHAR2(400),
  "ROUTE" VARCHAR2(400),
  "ADSL_PORT" VARCHAR2(100),
  "CULY" NUMBER
) on commit delete rows;
create index report.idx_t_bss_119708_v_bdtb_detail_HDTB_ID on report.t_bss_119708_v_bdtb_detail(HDTB_ID);
create index report.idx_t_bss_119708_v_bdtb_detail_BDTB_ID on report.t_bss_119708_v_bdtb_detail(BDTB_ID);
create index report.idx_t_bss_119708_v_bdtb_detail_MA_LT on report.t_bss_119708_v_bdtb_detail(MA_LT);
create index report.idx_t_bss_119708_v_bdtb_detail_BRAS_ID on report.t_bss_119708_v_bdtb_detail(BRAS_ID);
create index report.idx_t_bss_119708_v_bdtb_detail_DSLAM_ID on report.t_bss_119708_v_bdtb_detail(DSLAM_ID);
create index report.idx_t_bss_119708_v_bdtb_detail_PORT_ID on report.t_bss_119708_v_bdtb_detail(PORT_ID);
create index report.idx_t_bss_119708_v_bdtb_detail_VCI_VPI_ID on report.t_bss_119708_v_bdtb_detail(VCI_VPI_ID);

-- T?o b?ng v_tskt_nas:
drop table report.t_bss_119708_v_tskt_nas purge;
create global temporary table report.t_bss_119708_v_tskt_nas (
  "HDTB_ID" NUMBER(10,0),
  "NASPORTID" VARCHAR2(348)
) on commit delete rows;
create index report.idx_t_bss_119708_v_tskt_nas_HDTB_ID on report.t_bss_119708_v_tskt_nas(HDTB_ID);

-- T?o b?ng v_hdtb_detail:
drop table report.t_bss_119708_v_hdtb_detail purge;
create global temporary table report.t_bss_119708_v_hdtb_detail (
  "HDTB_ID" NUMBER,
  "NE" VARCHAR2(50),
  "MA_LT" VARCHAR2(50),
  "HOPCAP_P" VARCHAR2(200),
  "DOICAP_P" NUMBER,
  "TUCAP_P" VARCHAR2(200),
  "CAP_P" VARCHAR2(200),
  "DOICAP_GOC" NUMBER,
  "TUCAP_GOC" VARCHAR2(200),
  "CAP_GOC" VARCHAR2(200),
  "TUYENCAP" VARCHAR2(50),
  "LIENTU" VARCHAR2(50),
  "BRAS_ID" NUMBER,
  "DSLAM_ID" NUMBER,
  "PORT_ID" NUMBER,
  "VCI_VPI_ID" NUMBER,
  "PORT_PE" VARCHAR2(70),
  "SLOT_PE" VARCHAR2(70),
  "WAN_IP" VARCHAR2(100),
  "LAN_IP" VARCHAR2(300),
  "VRF" VARCHAR2(200),
  "LINK" VARCHAR2(200),
  "SERIAL" VARCHAR2(100),
  "ROUTE" VARCHAR2(100),
  "ADSL_PORT" VARCHAR2(100),
  "CULY" NUMBER,
  "TRANGBI_ID" NUMBER,
  "NASPORTID" VARCHAR2(348)
) on commit delete rows;
create index report.idx_t_bss_119708_v_hdtb_detail_HDTB_ID on report.t_bss_119708_v_hdtb_detail(HDTB_ID);
create index report.idx_t_bss_119708_v_hdtb_detail_MA_LT on report.t_bss_119708_v_hdtb_detail(MA_LT);
create index report.idx_t_bss_119708_v_hdtb_detail_BRAS_ID on report.t_bss_119708_v_hdtb_detail(BRAS_ID);
create index report.idx_t_bss_119708_v_hdtb_detail_DSLAM_ID on report.t_bss_119708_v_hdtb_detail(DSLAM_ID);
create index report.idx_t_bss_119708_v_hdtb_detail_PORT_ID on report.t_bss_119708_v_hdtb_detail(PORT_ID);
create index report.idx_t_bss_119708_v_hdtb_detail_VCI_VPI_ID on report.t_bss_119708_v_hdtb_detail(VCI_VPI_ID);
create index report.idx_t_bss_119708_v_hdtb_detail_TRANGBI_ID on report.t_bss_119708_v_hdtb_detail(TRANGBI_ID);

-- T?o b?ng v_nvdb:
drop table report.t_bss_119708_v_nvdb purge;
create global temporary table report.t_bss_119708_v_nvdb (
  "THUEBAO_ID" NUMBER(12,0) NOT NULL ENABLE,
  "MANV_DB" VARCHAR2(30) NOT NULL ENABLE,
  "FULLNAME" VARCHAR2(250) NOT NULL ENABLE
) on commit delete rows;
create index report.idx_t_bss_119708_v_nvdb_THUEBAO_ID on report.t_bss_119708_v_nvdb(THUEBAO_ID);

-- T?o b?ng tk:
drop table report.t_bss_119708_tk purge;
create global temporary table report.t_bss_119708_tk (
  "THUEBAO_ID" NUMBER(12,0),
  "DONVI_ID_NHAN" NUMBER(15,0) NOT NULL ENABLE,
  "MA_GD" VARCHAR2(99) NOT NULL ENABLE,
  "CUA_HANG" VARCHAR2(500),
  "PHONGBH" VARCHAR2(500),
  "NHANVIEN_ID" NUMBER(10,0) NOT NULL ENABLE,
  "NGUOI_NHAN" VARCHAR2(100),
  "MA_NV" VARCHAR2(30),
  "TEN_NGUOI_NHAN" VARCHAR2(250),
  "LOAIHD_ID" NUMBER(10,0) NOT NULL ENABLE,
  "TEN_DV" VARCHAR2(200) NOT NULL ENABLE,
  "KIEULD_ID" NUMBER(10,0),
  "TENKIEU_LD" VARCHAR2(100),
  "NGAYLAP_HD" DATE NOT NULL ENABLE,
  "LOAITB_ID" NUMBER(10,0) NOT NULL ENABLE,
  "DICH_VU" VARCHAR2(70),
  "TTHD_ID" NUMBER(5,0) NOT NULL ENABLE,
  "TRANGTHAI_HD" VARCHAR2(50),
  "TRANGTHAITB_ID" NUMBER(5,0),
  "MA_TB" VARCHAR2(100),
  "TEN_TB" VARCHAR2(500) NOT NULL ENABLE,
  "DIACHI_LD" VARCHAR2(1000),
  "NGAY_YC" VARCHAR2(19),
  "NGAYCN_BBBG" VARCHAR2(19),
  "NGAY_BBBG" VARCHAR2(19),
  "MA_TIEPTHI" VARCHAR2(30),
  "TEN_TIEPTHI" VARCHAR2(250),
  "TO_TT" VARCHAR2(500),
  "DONVI_TT" VARCHAR2(500),
  "MA_KH" VARCHAR2(30),
  "HDKH_ID" NUMBER(12,0) NOT NULL ENABLE,
  "HDTB_ID" NUMBER(10,0) NOT NULL ENABLE,
  "TOCDO" VARCHAR2(150),
  "MUCCUOC" VARCHAR2(100),
  "THUONGHIEU" VARCHAR2(200),
  "HOADON" VARCHAR2(28),
  "NGAY_HD" VARCHAR2(19),
  "TIENTHU_TN" NUMBER,
  "HUONG_DC" NUMBER(4,0),
  "THANG_BDDC" NUMBER(12,0),
  "THANG_KTDC" NUMBER(12,0),
  "DATCOC_CSD" NUMBER(12,0),
  "DOITUONG" VARCHAR2(100),
  "DOIVT" NUMBER,
  "TEN_DOI" VARCHAR2(500),
  "TTVT" NUMBER(8,0),
  "TEN_TTVT" VARCHAR2(500),
  "DA_GIAO" NUMBER,
  "CHUA_GIAO" NUMBER,
  "LAP_DAT" NUMBER,
  "PHO_ID" NUMBER(12,0),
  "PHUONG_ID" NUMBER(10,0),
  "QUAN_ID" NUMBER(12,0),
  "GIOHEN_DEN" VARCHAR2(19),
  "NE" VARCHAR2(50),
  "NGAY_TTDHTT_NHAN" VARCHAR2(19),
  "NGAY_TTVT_NHAN" VARCHAR2(19),
  "KENHBH" VARCHAR2(200),
  "NGAY_TTVT_NHAN_GO" VARCHAR2(19),
  "NGAY_CN_GO" VARCHAR2(19),
  "DONVI_NHAN_ID" NUMBER(10,0),
  "DOIVT_GO" VARCHAR2(500),
  "TTVT_GO" NUMBER(8,0),
  "TENTTVT_GO" VARCHAR2(500),
  "THUTUC_TN" VARCHAR2(13),
  "TEN_KENHTHU" VARCHAR2(300),
  "LYDOTON_TC" VARCHAR2(2000),
  "NHOM_TON" VARCHAR2(100),
  "NGAYCNHENCUOI" VARCHAR2(19),
  "DVDAU" NUMBER(10,0),
  "TEN_DVDAU" VARCHAR2(500),
  "DVCUOI" NUMBER(10,0),
  "TEN_DVCUOI" VARCHAR2(500),
  "DVPHONGHENDAU" VARCHAR2(500),
  "DVPHONGHENCUOI" VARCHAR2(500),
  "DVCTYHENDAU" VARCHAR2(500),
  "DVCTYHENCUOI" VARCHAR2(500),
  "SONHA" VARCHAR2(500),
  "KHU" VARCHAR2(150),
  "DUONG" VARCHAR2(150),
  "PHUONG" VARCHAR2(100),
  "AP" VARCHAR2(150),
  "QUAN" VARCHAR2(200),
  "TINH" VARCHAR2(100),
  "GHICHU" VARCHAR2(1500),
  "LOAI_TBI" VARCHAR2(150),
  "TINHTRANG_TBI" VARCHAR2(70),
  "KIEU_TBI" VARCHAR2(70),
  "MA_TRAM" VARCHAR2(100)
) on commit delete rows;
create index report.idx_t_bss_119708_tk_THUEBAO_ID on report.t_bss_119708_tk(THUEBAO_ID);
create index report.idx_t_bss_119708_tk_MA_GD on report.t_bss_119708_tk(MA_GD);
create index report.idx_t_bss_119708_tk_NHANVIEN_ID on report.t_bss_119708_tk(NHANVIEN_ID);
create index report.idx_t_bss_119708_tk_MA_NV on report.t_bss_119708_tk(MA_NV);
create index report.idx_t_bss_119708_tk_LOAIHD_ID on report.t_bss_119708_tk(LOAIHD_ID);
create index report.idx_t_bss_119708_tk_KIEULD_ID on report.t_bss_119708_tk(KIEULD_ID);
create index report.idx_t_bss_119708_tk_LOAITB_ID on report.t_bss_119708_tk(LOAITB_ID);
create index report.idx_t_bss_119708_tk_TTHD_ID on report.t_bss_119708_tk(TTHD_ID);
create index report.idx_t_bss_119708_tk_TRANGTHAITB_ID on report.t_bss_119708_tk(TRANGTHAITB_ID);
create index report.idx_t_bss_119708_tk_MA_TB on report.t_bss_119708_tk(MA_TB);
create index report.idx_t_bss_119708_tk_NGAY_YC on report.t_bss_119708_tk(NGAY_YC);
create index report.idx_t_bss_119708_tk_NGAY_BBBG on report.t_bss_119708_tk(NGAY_BBBG);
create index report.idx_t_bss_119708_tk_MA_TIEPTHI on report.t_bss_119708_tk(MA_TIEPTHI);
create index report.idx_t_bss_119708_tk_MA_KH on report.t_bss_119708_tk(MA_KH);
create index report.idx_t_bss_119708_tk_HDKH_ID on report.t_bss_119708_tk(HDKH_ID);
create index report.idx_t_bss_119708_tk_HDTB_ID on report.t_bss_119708_tk(HDTB_ID);
create index report.idx_t_bss_119708_tk_NGAY_HD on report.t_bss_119708_tk(NGAY_HD);
create index report.idx_t_bss_119708_tk_PHO_ID on report.t_bss_119708_tk(PHO_ID);
create index report.idx_t_bss_119708_tk_PHUONG_ID on report.t_bss_119708_tk(PHUONG_ID);
create index report.idx_t_bss_119708_tk_QUAN_ID on report.t_bss_119708_tk(QUAN_ID);
create index report.idx_t_bss_119708_tk_NGAY_TTDHTT_NHAN on report.t_bss_119708_tk(NGAY_TTDHTT_NHAN);
create index report.idx_t_bss_119708_tk_NGAY_TTVT_NHAN on report.t_bss_119708_tk(NGAY_TTVT_NHAN);
create index report.idx_t_bss_119708_tk_NGAY_TTVT_NHAN_GO on report.t_bss_119708_tk(NGAY_TTVT_NHAN_GO);
create index report.idx_t_bss_119708_tk_NGAY_CN_GO on report.t_bss_119708_tk(NGAY_CN_GO);
create index report.idx_t_bss_119708_tk_DONVI_NHAN_ID on report.t_bss_119708_tk(DONVI_NHAN_ID);
create index report.idx_t_bss_119708_tk_MA_TRAM on report.t_bss_119708_tk(MA_TRAM);


-- ??y d? li?u vào b?ng v_taphopthuebao:
insert into report.t_bss_119708_v_taphopthuebao
select  thuebao_id, b.hdtb_id 
    from css.hd_khachhang partition for (28) a, css.hd_thuebao partition for (28)  b
    where a.loaihd_id  not in (1,6,26,30,2,7)       ---------- bo not in ben ngoai
          and b.ngay_ins between  to_date('10/01/2023 00:00:00','dd/MM/yyyy HH24:MI:SS') and  to_date('10/02/2023 23:59:59','dd/MM/yyyy HH24:MI:SS')
          and not(b.kieuld_id = 24 and b.loaitb_id=11)
          and a.hdkh_id = b.hdkh_id 
          and b.tthd_id = 6;
          
-- ??y d? li?u vào b?ng v_donvi_thuchien:

insert into report.t_bss_119708_v_donvi_thuchien
 select * from 
          (SELECT a.hdtb_id, MAX(DECODE(1, 1, a.ttph_id, 0)) AS ttph_id, MAX(DECODE(b.bophan_id, 4, a.donvi_nhan_id, 0)) AS donvi_id_ttdhtt, MAX(DECODE(b.bophan_id, 4, a.ngaygiao, NULL)) AS ngay_ttdhtt_nhan, NULL AS nhanvien_id_ttdhtt, MAX(DECODE(b.bophan_id, 4, a.ngaytra, NULL)) AS ngaytra_ttdhtt, MAX(DECODE(b.bophan_id, 4, a.nd_tra, NULL)) AS nd_tra_ttdhtt, MAX(DECODE(b.bophan_id, 4, a.lydotra_id, NULL)) AS lydotra_id_ttdhtt, MAX(c.donvi_id) AS donvi_id_ttvt, MAX(DECODE(b.bophan_id, 6, a.ngaygiao, NULL)) AS ngay_ttvt_nhan,
          MAX(DECODE(b.bophan_id, 6, a.nhanvien_th_id, NULL)) AS nhanvien_id_ttvt, MAX(DECODE(b.bophan_id, 6, a.nhanvien_th_id, NULL)) AS nhanvien_id_ttvt_th, MAX(DECODE(b.bophan_id, 6, a.ngaytra, NULL)) AS ngaytra_ttvt, MAX(DECODE(b.bophan_id, 6, a.nd_tra, NULL)) AS nd_tra_ttvt, MAX(DECODE(b.bophan_id, 6, a.lydotra_id, NULL)) AS lydotra_id_ttvt
            FROM css.giaophieu partition for (28) a,
                 css.huonggiao partition for (28) b,
                 css.hdtb_dv partition for (28) c
            WHERE a.huonggiao_id = b.huonggiao_id
              AND a.hdtb_id = c.hdtb_id
              AND c.loaidv_id = 5
              AND c.kieudv_id = 2
              AND a.loaipt_id NOT IN (2, 3)
              AND b.tthd_id NOT IN (5, 11)
         and  exists (select 1 from t_bss_119708_v_taphopthuebao where hdtb_id = a.hdtb_id) --- them moi
            GROUP BY a.hdtb_id) vt where donvi_id_ttvt = 283601;


-- ??y d? li?u vào b?ng go:
insert into report.t_bss_119708_go
select a.hdtb_id, to_char(a.ngaygiao,'dd/MM/yyyy HH24:MI:SS') ngay_ttvt_nhan_go , to_char(a.ngay_th,'dd/MM/yyyy HH24:MI:SS') ngay_cn_go ,
                        a.donvi_nhan_id, b.ten_dv doivt_go, c.donvi_id ttvt_go, c.ten_dv tenttvt_go
              from css.giaophieu partition for (28) a, admin.donvi b , admin.donvi c
              where a.huonggiao_id=3000 and a.ttph_id=4 and a.donvi_nhan_id=b.donvi_id  and b.donvi_cha_id = c.donvi_id              
              and  exists (select 1 from report.t_bss_119708_v_taphopthuebao where hdtb_id = a.hdtb_id) --- them moi
              and a.donvi_nhan_id =283601
              and b.phanvung_id = 28 and c.phanvung_id = 28;
         
         

-- ??y d? li?u vào b?ng v_taphopthuebao_dv:
insert into report.t_bss_119708_v_taphopthuebao_dv
select * from report.t_bss_119708_v_taphopthuebao  a
                    where   exists (select 1 from report.t_bss_119708_go where hdtb_id = a.hdtb_id)
                    or  exists (select 1 from report.t_bss_119708_v_donvi_thuchien where hdtb_id = a.hdtb_id);

-- ??y d? li?u vào b?ng v_giaophieu_tbi:
insert into report.t_bss_119708_v_giaophieu_tbi
SELECT b.hdtb_id, d.loai_tbi, e.tinhtrang_tbi, kieu_tbi
          FROM css.giaophieu partition for (28)  b,
               css.giaophieu_tbi partition for (28)  c,
               css.loai_tbi d,
               css.tinhtrang_tbi e,
               css.kieu_tbi f
          WHERE b.phieu_id = c.phieu_id 
            AND c.loaitbi_id = d.loaitbi_id
            AND c.tinhtrangtbi_id = e.tinhtrangtbi_id
            AND c.kieutbi_id = f.kieutbi_id;

-- ??y d? li?u vào b?ng v_goicuoc_tocdo:
insert into report.t_bss_119708_v_goicuoc_tocdo
SELECT a.thuebao_id, a.tocdo_id, b.tocdo, b.ma_td, c.tenmuc muccuoc, b.thuonghieu
            FROM css.db_adsl partition for (28) a,
                 css.tocdo_adsl b,
                 css.muccuoc c
            WHERE a.tocdo_id = b.tocdo_id
              AND a.muccuoc_id = c.muccuoc_id
            and exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where thuebao_id = a.thuebao_id)  --- them moi
            UNION all
          SELECT a.thuebao_id, a.tocdo_id, TO_CHAR(b.tocdo) tocdo, NULL AS ma_td, '' muccuoc, TO_CHAR(b.tocdo) || '' || b.donvi AS thuonghieu
            FROM css.db_tsl partition for (28) a,
                 css.tocdo_kenh b,
                 css.loai_kenh c
            WHERE a.tocdo_id = b.tocdo_id
              AND a.loaikenh_id = c.loaikenh_id
            and exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where thuebao_id = a.thuebao_id) --- them moi
            UNION all
          SELECT a.thuebao_id, a.tocdo_id, TO_CHAR(b.tocdo) tocdo, NULL AS ma_td, '' muccuoc, TO_CHAR(b.tocdo) || '' || b.donvi AS thuonghieu
            FROM css.db_mgwan partition for (28) a,
                 css.tocdo_kenh b,
                 css.loai_kenh c
            WHERE a.tocdo_id = b.tocdo_id
            and exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where thuebao_id = a.thuebao_id) --- them moi
              AND a.loaikenh_id = c.loaikenh_id;

-- ??y d? li?u vào b?ng v_baoton_pct:
insert into report.t_bss_119708_v_baoton_pct
select gp.hdtb_id,gpt.nhanvien_bt_id, gpt.donvi_bt_id,gpt.lydotontc_id, gpt.ngay_bt
          , ld.lydoton_tc, nt.nhomton_id, nt.nhom_ton
          from
          css.giaophieu partition for (28) gp, css.giaophieu_ton partition for (28) gpt, css.lydoton_tc ld, css.nhom_ton nt
          where gp.phieu_id = gpt.phieu_id
          and gpt.lydotontc_id = ld.lydotontc_id
          and ld.nhomton_id = nt.nhomton_id
            and exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = gp.hdtb_id);

-- ??y d? li?u vào b?ng v_hen:
insert into report.t_bss_119708_v_hen
SELECT a."HDTB_ID", a."GIOHEN_TU", a."GIOHEN_DEN", a."NGAY_CN", a."NVDAU", a."DVDAU", a."NVCUOI", a."DVCUOI", dvd.ten_dv AS ten_dvdau, dvc.ten_dv AS ten_dvcuoi, a."GIOHEN_TU1", a."GIOHEN_DEN1", a."NGAY_CN1",
          DECODE(a.dvdau, 11292, 'T?ng C?ng Ty Vinaphone', dvd_f.ten_dv) AS dvphonghendau,
          DECODE(a.dvcuoi, 11292, 'T?ng C?ng Ty Vinaphone', dvc_f.ten_dv) AS dvphonghencuoi,
          DECODE(a.dvdau, 11292, 'T?ng C?ng Ty Vinaphone', dvd_g.ten_dv) AS dvctyhendau,
          DECODE(a.dvcuoi, 11292, 'T?ng C?ng Ty Vinaphone', dvc_g.ten_dv) AS dvctyhencuoi
          FROM (SELECT dau.hdtb_id, dau.giohen_tu, dau.giohen_den, dau.ngay_cn, dau.nguoi_cn nvdau,
           dau.donvi_id dvdau, cuoi.nguoi_cn nvcuoi, cuoi.donvi_id dvcuoi, cuoi.giohen_tu giohen_tu1, cuoi.giohen_den giohen_den1, cuoi.ngay_cn ngay_cn1
            FROM (
                SELECT hdtb_id, giohen_tu, giohen_den, ngay_cn, nguoi_cn, donvi_id
                  FROM (
                      SELECT ROW_NUMBER() OVER (PARTITION BY hdtb_id ORDER BY ngay_cn ASC) rn, h.*
                        FROM css.hdtb_hen partition for (28) h
                     where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = h.hdtb_id)  --- them moi
                  )
                  WHERE rn = 1
            ) dau
              LEFT OUTER JOIN (
                  SELECT hdtb_id, giohen_tu, giohen_den, ngay_cn, nguoi_cn, donvi_id
                    FROM (
                        SELECT ROW_NUMBER() OVER (PARTITION BY hdtb_id ORDER BY ngay_cn DESC) rn, h.*
                          FROM css.hdtb_hen partition for (28) h
                            where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = h.hdtb_id)  --- them moi
                    )
                    WHERE rn = 1
              ) cuoi
                ON dau.hdtb_id = cuoi.hdtb_id) a
          LEFT OUTER JOIN admin.donvi dvd
            ON a.dvdau = dvd.donvi_id and dvd.phanvung_id = 28
          LEFT OUTER JOIN admin.donvi dvd_f
            ON dvd.donvi_cha_id = dvd_f.donvi_id and dvd_f.phanvung_id = 28
          LEFT OUTER JOIN admin.donvi dvd_g
            ON dvd_f.donvi_cha_id = dvd_g.donvi_id and dvd_g.phanvung_id = 28
          LEFT OUTER JOIN admin.donvi dvc
            ON a.dvcuoi = dvc.donvi_id and dvc.phanvung_id = 28
          LEFT OUTER JOIN admin.donvi dvc_f
            ON dvc.donvi_cha_id = dvc_f.donvi_id and dvc_f.phanvung_id = 28
          LEFT OUTER JOIN admin.donvi dvc_g
            ON dvc_f.donvi_cha_id = dvc_g.donvi_id and dvc_g.phanvung_id = 28;

-- ??y d? li?u vào b?ng v_phanra_diachild:
insert into report.t_bss_119708_v_phanra_diachild
select a.thuebao_id,b.sonha,khu.ten_pho khu
          ,duong.ten_pho duong,ap.ten_pho ap
          ,p.ten_phuong phuong,q.ten_quan  quan
          ,t.tentinh tinh
          from css.diachi_tb partition for (28) a ,css.diachi partition for (28) b ,css.pho  khu
          ,css.pho duong,css.pho ap
          ,css.phuong p,css.quan q
          ,css.tinh t
          where a.diachild_id=b.diachi_id
          and b.khu_id =khu.pho_id(+)
          and b.pho_id = duong.pho_id(+)
          and b.ap_id = ap.pho_id(+)
          and b.phuong_id = p.phuong_id(+)
          and b.quan_id = q.quan_id(+)
          and b.tinh_id = t.tinh_id(+) and t.phanvung_id(+) = 28
           and exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where thuebao_id = a.thuebao_id);

-- ??y d? li?u vào b?ng v_thuebao_site:
insert into report.t_bss_119708_v_thuebao_site
select a.thuebao_id,b.site_id
          from css.db_thuebao partition for (28) a, CSS.db_mgwan partition for (28) b
          where a.thuebao_id = b.thuebao_id and a.doituong_id in (47,48) and b.site_id is not null
          and exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where thuebao_id = a.thuebao_id);

-- ??y d? li?u vào b?ng v_bdtb_1:
insert into report.t_bss_119708_v_bdtb_1
select bdtb_id from css.bd_thuebao partition for (28) a where exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id);

-- ??y d? li?u vào b?ng v_bdtb_detail:
insert into report.t_bss_119708_v_bdtb_detail
SELECT DISTINCT b.hdtb_id, a."BDTB_ID", a."MA_LT", a."HOPCAP_P", a."DOICAP_P", a."TUCAP_P", a."CAP_P", a."DOICAP_GOC", a."TUCAP_GOC", a."CAP_GOC", a."TUYENCAP", a."LIENTU", a."BRAS_ID", a."DSLAM_ID", a."PORT_ID", a."VCI_VPI_ID", a."PORT_PE", a."SLOT_PE", a."WAN_IP", a."LAN_IP", a."VRF", a."LINK", a."SERIAL", a."ROUTE", a."ADSL_PORT", a."CULY"
            FROM (
                     SELECT bdtb_id, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, NULL bras_id, NULL dslam_id, NULL port_id, NULL vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, NULL adsl_port, culy
                       FROM css.bdtb_cd partition for (28) a
                       where exists (select 1 from report.t_bss_119708_v_bdtb_1 where bdtb_id = a.bdtb_id)  ------- them moi
                       UNION all
                     SELECT bdtb_id, NULL ma_lt, NULL hopcap_p, NULL doicap_p, NULL tucap_p, NULL cap_p, NULL doicap_goc, NULL tucap_goc, NULL cap_goc, NULL tuyencap, NULL lientu, NULL bras_id, NULL dslam_id, NULL port_id, NULL vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, NULL adsl_port, NULL culy
                       FROM css.bdtb_gp a where phanvung_id = 28 and
                       exists (select 1 from report.t_bss_119708_v_bdtb_1 where bdtb_id = a.bdtb_id)  ------- them moi
                       UNION all
                     SELECT bdtb_id, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, bras_id, dslam_id, port_id, vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, (SELECT adsl_port FROM css.port_vci_vpi partition for (28) WHERE port_id = a.port_id AND vci_vpi_id = a.vci_vpi_id) adsl_port, culy
                       FROM css.bdtb_adsl partition for (28) a
                       where exists (select 1 from report.t_bss_119708_v_bdtb_1 where bdtb_id = a.bdtb_id)  ------- them moi
                       UNION all
                     SELECT bdtb_id, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, bras_id, dslam_id, port_id, vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, (SELECT adsl_port FROM css.port_vci_vpi partition for (28) WHERE port_id = b.port_id AND vci_vpi_id = b.vci_vpi_id) adsl_port, culy
                       FROM css.bdtb_ims partition for (28) b
                       where exists (select 1 from report.t_bss_119708_v_bdtb_1 where bdtb_id = b.bdtb_id)  ------- them moi
                       UNION all
                     SELECT bdtb_id, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, NULL bras_id, NULL dslam_id, port_id, vci_vpi_id, port_pe, slot_pe, wan_ip, lan_ip, vrf, link, serial, route, (SELECT adsl_port FROM css.port_vci_vpi partition for (28) WHERE port_id = c.port_id AND vci_vpi_id = c.vci_vpi_id) adsl_port, culy
                       FROM css.bdtb_mgwan partition for (28) c
                       where exists (select 1 from report.t_bss_119708_v_bdtb_1 where bdtb_id = c.bdtb_id)  ------- them moi
                       UNION all
                     SELECT bdtb_id, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, NULL bras_id, NULL dslam_id, NULL port_id, NULL vci_vpi_id, port_cn port_pe, slot_cn slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, link, serial, NULL route, NULL adsl_port, culy
                       FROM css.bdtb_tsl partition for (28) d
                       WHERE daucuoi_id = 1
                       AND exists (select 1 from report.t_bss_119708_v_bdtb_1 where bdtb_id = d.bdtb_id)  ------- them moi
                 ) a,
                 css.bd_thuebao partition for (28) b
--                 ,css.hd_thuebao partition for (28) c
            WHERE a.bdtb_id = b.bdtb_id
            and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = b.hdtb_id);
            ------------AND b.thuebao_id = c.thuebao_id c? join sai 
              /*
              AND b.hdtb_id = c.hdtb_id
              AND c.kieuld_id IN (
                  SELECT kieuld_id
                    FROM css.kieu_ld
                    WHERE loaihd_id IN (3, 6)
              )
              AND b.hdtb_id IS NOT NULL
              and not(c.kieuld_id = 24 and c.loaitb_id=11)
              and c.ngay_ins >=   to_date('01/03/2024 00:00:00','dd/MM/yyyy HH24:MI:SS')
              and c.ngay_ins <=  to_date('31/10/2024 23:59:59','dd/MM/yyyy HH24:MI:SS')
*/

-- ??y d? li?u vào b?ng v_tskt_nas:
insert into report.t_bss_119708_v_tskt_nas
SELECT a.hdtb_id, b.nasportid
            FROM css.hdtb_adsl partition for (28) a,
                 css.v_tskt b
            WHERE a.port_id = b.port_id
              AND a.vci_vpi_id = b.vci_vpi_id and b.phanvung_id =  a.phanvung_id -- sua lai join phan vung
              and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id) -- them moi
            UNION all
          SELECT a.hdtb_id, b.nasportid
            FROM css.hdtb_ims partition for (28) a,
                 css.v_tskt b
            WHERE a.port_id = b.port_id
              AND a.vci_vpi_id = b.vci_vpi_id and b.phanvung_id =  a.phanvung_id -- sua lai join phan vung
              and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id) -- them moi
            UNION all
          SELECT a.hdtb_id, b.nasportid
            FROM css.hdtb_mgwan partition for (28) a,
                 css.v_tskt b
            WHERE a.port_id = b.port_id
              AND a.vci_vpi_id = b.vci_vpi_id and  b.phanvung_id =  a.phanvung_id -- sua lai join phan vung
              and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id);

-- ??y d? li?u vào b?ng v_hdtb_detail:
insert into report.t_bss_119708_v_hdtb_detail
SELECT a."HDTB_ID", a."NE", a."MA_LT", a."HOPCAP_P", a."DOICAP_P", a."TUCAP_P", a."CAP_P", a."DOICAP_GOC", a."TUCAP_GOC", a."CAP_GOC", a."TUYENCAP", a."LIENTU", a."BRAS_ID", a."DSLAM_ID", a."PORT_ID", a."VCI_VPI_ID", a."PORT_PE", a."SLOT_PE", a."WAN_IP", a."LAN_IP", a."VRF", a."LINK", a."SERIAL", a."ROUTE", a."ADSL_PORT", a."CULY", a."TRANGBI_ID", b.nasportid
            FROM (
                SELECT hdtb_id, ne, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, NULL bras_id, NULL dslam_id, NULL port_id, NULL vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, NULL adsl_port, culy, trangbi_id
                  FROM css.hdtb_cd partition for (28) a
          where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id) --- them moi
                  UNION ALL
                SELECT hdtb_id, NULL ne, NULL ma_lt, NULL hopcap_p, NULL doicap_p, NULL tucap_p, NULL cap_p, NULL doicap_goc, NULL tucap_goc, NULL cap_goc, NULL tuyencap, NULL lientu, NULL bras_id, NULL dslam_id, NULL port_id, NULL vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, NULL adsl_port, NULL culy, trangbi_id
                  FROM css.hdtb_gp partition for (28) a
          where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id) --- them moi
                  UNION ALL
                SELECT hdtb_id, NULL ne, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, bras_id, dslam_id, port_id, vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, (SELECT adsl_port FROM css.port_vci_vpi partition for (28) WHERE port_id = a.port_id AND vci_vpi_id = a.vci_vpi_id) adsl_port, culy, trangbi_id
                  FROM css.hdtb_adsl partition for (28)  a
          where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id) --- them moi
                  UNION ALL
                SELECT hdtb_id, NULL ne, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, bras_id, dslam_id, port_id, vci_vpi_id, NULL port_pe, NULL slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, NULL link, NULL serial, NULL route, (SELECT adsl_port FROM css.port_vci_vpi partition for (28) WHERE port_id = b.port_id AND vci_vpi_id = b.vci_vpi_id) adsl_port, culy, trangbi_id
                  FROM css.hdtb_ims partition for (28)  b
          where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = b.hdtb_id) --- them moi
                  UNION ALL
                SELECT hdtb_id, NULL ne, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, NULL bras_id, NULL dslam_id, port_id, vci_vpi_id, port_pe, slot_pe, wan_ip, lan_ip, vrf, link, serial, route, (SELECT adsl_port FROM css.port_vci_vpi partition for (28) WHERE port_id = c.port_id AND vci_vpi_id = c.vci_vpi_id) adsl_port, culy, trangbi_id
                  FROM css.hdtb_mgwan partition for (28)  c
          where  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = c.hdtb_id) --- them moi
                  UNION ALL
                SELECT hdtb_id, NULL ne, ma_lt, hopcap_p, doicap_p, tucap_p, cap_p, doicap_goc, tucap_goc, cap_goc, tuyencap, lientu, NULL bras_id, NULL dslam_id, NULL port_id, NULL vci_vpi_id, port_cn port_pe, slot_cn slot_pe, NULL wan_ip, NULL lan_ip, NULL vrf, link, serial, NULL route, NULL adsl_port, culy, trangbi_id
                  FROM css.hdtb_tsl partition for (28)  a
                  WHERE daucuoi_id = 1
                  and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = a.hdtb_id) --- them moi
            ) a
              LEFT JOIN (
                  SELECT p.port_id, v.vci_vpi_id, (CASE d.thamso WHEN 9 THEN TRIM(d.system) || '/' || p.selfid04
                  || '/' || p.selfid03 || '/' || p.selfid02 || '/' || p.selfid01 WHEN 7 THEN TRIM(d.system) ||
                  ' atm ' || r.rack || '/' || r.shelf || '/' || p.slot || '/' || p.port || ':' || v.vpi || '.' || v.vci
                  ELSE NULL END) nasportid
                    FROM css.port partition for (28) p
                    LEFT JOIN css.rack r ON p.rack_id = r.rack_id and r.phanvung_id = 28,
                    css.port_vci_vpi partition for (28) pv, css.vci_vpi partition for (28) v, css.dslam d
                    WHERE p.port_id = pv.port_id
                      AND v.vci_vpi_id = pv.vci_vpi_id
                      AND d.dslam_id = p.dslam_id and d.phanvung_id = 28
                      AND v.dslam_id = p.dslam_id
              ) b
                ON a.port_id = b.port_id
                AND a.vci_vpi_id = b.vci_vpi_id;

-- ??y d? li?u vào b?ng v_nvdb:
insert into report.t_bss_119708_v_nvdb
select dbkv.thuebao_id, nv.ma_nv manv_db, nv.ten_nv fullname
          from css.dbtb_kv partition for (28) dbkv, css.khuvuc_nv  partition for (28) kn, admin.nhanvien nv
          where dbkv.khuvuc_id= kn.khuvuc_id and kn.phanvung_id= dbkv.phanvung_id  ------- them partition va sua lai join
          and kn.loainv_id=52 and kn.nhanvien_id=nv.nhanvien_id and nv.phanvung_id= 28
         and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where thuebao_id = dbkv.thuebao_id) --- them moi
          group by dbkv.thuebao_id, nv.ma_nv, nv.ten_nv;

-- ??y d? li?u vào b?ng tk:
insert into report.t_bss_119708_tk
select distinct b.thuebao_id,a.donvi_id donvi_id_nhan, a.ma_gd, c.ten_dv cua_hang,
                            (select h.ten_dv from ADMIN.donvi k, admin.donvi h where k.phanvung_id = 28 and h.phanvung_id = 28 and k.donvi_id= a.donvi_id and k.donvi_cha_id=h.donvi_id and rownum=1 ) phongbh,
                            a.nhanvien_id, a.nguoi_cn nguoi_nhan, nv.ma_nv, nv.ten_nv ten_nguoi_nhan,
                            a.loaihd_id, lhd.ten_loaihd ten_dv,b.kieuld_id, (select kld.ten_kieuld from css.kieu_ld kld where kld.kieuld_id = b.kieuld_id and rownum=1) tenkieu_ld,
                            a.ngaylap_hd, b.loaitb_id, (select lhtb.loaihinh_tb from css.loaihinh_tb lhtb where lhtb.loaitb_id=b.loaitb_id and rownum=1) dich_vu,
                            b.tthd_id, (select tthd.trangthai_hd from css.trangthai_hd tthd where tthd.tthd_id=b.tthd_id and rownum=1) trangthai_hd,
                            db.trangthaitb_id, b.ma_tb, b.ten_tb, b.diachi_ld, to_char(a.ngay_yc,'dd/MM/yyyy HH24:MI:SS')ngay_yc,
                            to_char(b.ngay_ins,'dd/MM/yyyy HH24:MI:SS') as ngaycn_bbbg, to_char(b.ngay_ht,'dd/MM/yyyy HH24:MI:SS') as ngay_bbbg,
                            (case when a.ctv_id > 0 then (select dm.ma_nv  from admin.nhanvien dm where dm.phanvung_id = 28 and dm.nhanvien_id = a.ctv_id and rownum = 1) else null end) ma_tiepthi,
                            (case when a.ctv_id > 0 then (select dm.ten_nv  from admin.nhanvien dm where dm.phanvung_id = 28 and dm.nhanvien_id = a.ctv_id and rownum = 1) else null end) ten_tiepthi,
                            (case when a.ctv_id > 0 then (select dm1.ten_dv  from admin.nhanvien dm, ADMIN.donvi dm1 where dm.phanvung_id = 28 and dm1.phanvung_id = 28 and dm.nhanvien_id = a.ctv_id and dm.donvi_id=dm1.donvi_id and rownum = 1) else null end) to_tt,
                            (case when a.ctv_id > 0 then (select dm2.ten_dv  from admin.nhanvien dm, ADMIN.donvi dm1, admin.donvi dm2 where dm.phanvung_id = 28 and dm2.phanvung_id = 28 and dm.nhanvien_id = a.ctv_id and dm.donvi_id=dm1.donvi_id and dm1.donvi_cha_id=dm2.donvi_id and rownum = 1) else null end) donvi_tt,
                            a.ma_kh, a.hdkh_id, b.hdtb_id,gc.tocdo, gc.muccuoc, gc.thuonghieu,
                            tt.hoadon, to_char(tt.ngay_hd,'dd/MM/yyyy HH24:MI:SS')ngay_hd,tt.tienthu_tn,
                            kmtb.huong_dc,kmtb.thang_bddc,kmtb.thang_ktdc,kmtb.datcoc_csd,
                            h.ten_dt doituong,
                            dv.donvi_id_ttvt doivt, (select dm3.ten_dv from admin.donvi dm3 where dm3.phanvung_id = 28 and dm3.donvi_id = dv.donvi_id_ttvt and rownum=1) as ten_doi,
                            dvc.donvi_cha_id  ttvt,(select dm3.ten_dv from admin.donvi dm3 where dm3.phanvung_id = 28 and dm3.donvi_id = dvc.donvi_cha_id and rownum=1) as ten_ttvt,
                            decode(b.TTHD_ID,1,0,2,0,1) as da_giao,
                            decode(b.TTHD_ID,1,1,2,1,0) as chua_giao,
                            decode(b.TTHD_ID,5,1,6,1,0) as lap_dat,
                            dc.pho_id, dc.phuong_id, dc.quan_id
                            --them cac field theo yeu cau TTVT
                            ,(select to_char(max(hen.giohen_den),'dd/MM/yyyy HH24:MI:SS') giohen_den from css.hdtb_hen partition for (28) hen where hen.hdtb_id= b.hdtb_id ) giohen_den
                            ,(select cd.NE from css.hdtb_cd partition for (28) cd where cd.hdtb_id = b.hdtb_id and rownum=1) NE
                            ,to_char(dv.ngay_ttdhtt_nhan,'dd/MM/yyyy HH24:MI:SS') ngay_ttdhtt_nhan,
                             to_char(dv.ngay_ttvt_nhan,'dd/MM/yyyy HH24:MI:SS')ngay_ttvt_nhan,kbh.kenhbh,
                            report.t_bss_119708_go.ngay_ttvt_nhan_go, report.t_bss_119708_go.ngay_cn_go,report.t_bss_119708_go.donvi_nhan_id,report.t_bss_119708_go.doivt_go,report.t_bss_119708_go.ttvt_go, report.t_bss_119708_go.tenttvt_go
                            ,decode(a.kieuhd_id,2,'Tai nha',1,'Tai giao dich',3,'App ban hang','') thutuc_tn
                            ,(select kt.kenhthu from css.phieutt_hd partition for (28) tt, css.kenhthu kt where tt.hdkh_id= a.hdkh_id and tt.kenhthu_id = kt.kenhthu_id and tt.ht_tra_id=1 and rownum=1) ten_kenhthu
                            , bt.lydoton_tc, bt.nhom_ton,
                             to_char(hen.ngay_cn1,'dd/MM/yyyy HH24:MI:SS') as ngaycnhencuoi
                            ,hen.dvdau,hen.ten_dvdau,hen.dvcuoi,hen.ten_dvcuoi
                            ,dvphonghendau,dvphonghencuoi,dvctyhendau,dvctyhencuoi  -- duan.ma_duan, duan.ten_duan
                            ,dcld.sonha,dcld.khu,dcld.duong,dcld.phuong,dcld.ap,dcld.quan,dcld.tinh
                            ,b.ghichu,(select loai_tbi from report.t_bss_119708_v_giaophieu_tbi where hdtb_id=b.hdtb_id and rownum=1) loai_tbi
                            ,(select tinhtrang_tbi from report.t_bss_119708_v_giaophieu_tbi where hdtb_id=b.hdtb_id and rownum=1) tinhtrang_tbi
                            ,(select kieu_tbi from report.t_bss_119708_v_giaophieu_tbi where hdtb_id=b.hdtb_id and rownum=1) kieu_tbi
                            , st.site_id ma_tram

    from css.hd_khachhang partition for (28) a, css.hd_thuebao partition for (28) b, admin.donvi c, admin.nhanvien nv, css.loai_hd lhd,
          css.db_thuebao partition for (28) db, report.t_bss_119708_v_goicuoc_tocdo gc,
          (select t.hdtb_id,lpad(p.soseri,7,'0') AS hoadon, p.ngay_hd, sum(t.tien + t.vat) tienthu_tn
           from css.ct_tienhd partition for (28) t, css.phieutt_hd partition for (28) p
           where t.phieutt_id = p.phieutt_id and p.kenhthu_id=2 group by t.hdtb_id,p.soseri,p.ngay_hd) tt,
           (select kmtb.THUEBAO_id,ctkm.huong_dc,kmtb.thang_bddc,kmtb.thang_ktdc,kmtb.datcoc_csd, kmtb.khuyenmai_id
              from css.khuyenmai_dbtb partition for (28) kmtb, css.khuyenmai km, css.ct_khuyenmai partition for (28) ctkm
              where kmtb.chitietkm_id = ctkm.chitietkm_id and km.khuyenmai_id = ctkm.khuyenmai_id and km.loai_km = 1 and km.phanvung_id = 28
                    and kmtb.hieuluc=1 and ctkm.huong_dc > 0) kmtb,
          css.DOITUONG h, report.t_bss_119708_v_donvi_thuchien dv, admin.donvi dvc,
          (SELECT dc.thuebao_ID,ct.pho_id ,ct.phuong_id ,ct.quan_id ,CT.SONHA as sonha1
              FROM css.DIACHI partition for (28) CT,css.DIACHI_TB partition for (28) DC WHERE DC.DIACHILD_ID = CT.DIACHI_ID) dc,
          report.t_bss_119708_v_hen hen,
          (select dv.DONVI_ID,loai.TEN_LOAIDV as kenhbh
              from admin.donvi dv, ADMIN.DONVI_LDV ldv, ADMIN.LOAI_DVI loai
              where dv.phanvung_id = 28 and dv.DONVI_ID=ldv.DONVI_ID and loai.LOAIDV_ID=ldv.LOAIDV_ID and ldv.loaidv_id in(51,52,53,54,55,56,63)) kbh,
           report.t_bss_119708_go,
              report.t_bss_119708_v_baoton_pct bt --, cabman.duan  duan
              , report.t_bss_119708_v_phanra_diachild dcld, report.t_bss_119708_v_thuebao_site st
    where a.hdkh_id =b.hdkh_id
          and a.donvi_id = c.donvi_id(+) and c.phanvung_id(+) = 28
          and a.nhanvien_id = nv.nhanvien_id(+) and nv.phanvung_id(+) = 28
          and a.loaihd_id = lhd.loaihd_id
          and b.thuebao_id = db.thuebao_id(+)
          and db.thuebao_id=gc.thuebao_id(+)
          and b.doituong_id = h.doituong_id(+) and h.phanvung_id(+) = 28
          and b.thuebao_id = kmtb.thuebao_id(+)
          and b.thuebao_id= dc.thuebao_id(+)
          and b.hdtb_id= dv.hdtb_id(+)
          and dv.donvi_id_ttvt= dvc.donvi_id and dvc.phanvung_id = 28
          and b.hdtb_id= tt.hdtb_id(+)
          and a.donvi_id=kbh.donvi_id(+)
          and b.hdtb_id=report.t_bss_119708_go.hdtb_id(+)
          --and b.hdtb_id= bdtb.hdtb_id(+)
          and b.hdtb_id= bt.hdtb_id(+)
          --and b.duan_id= duan.duan_id(+) and duan.phanvung_id(+) = 28
          and db.thuebao_id=dcld.thuebao_id (+)
          and b.hdtb_id= hen.hdtb_id(+)
          and b.thuebao_id= st.thuebao_id(+)           
         and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = b.hdtb_id);


--Câu l?nh báo cáo:
select rownum STT, aa.* from (
    select
          row_number() over (partition BY th.hdtb_id order by th.NGAY_CN_GO,th.LYDOTON_TC,th.THANG_BDDC desc) rn
        , th.THUEBAO_ID,  th.DONVI_ID_NHAN, th.MA_GD, th.CUA_HANG,  th.PHONGBH, th.NHANVIEN_ID, th.NGUOI_NHAN,  th.MA_NV, th.TEN_NGUOI_NHAN,
        th.LOAIHD_ID, th.TEN_DV,  th.KIEULD_ID, th.TENKIEU_LD,  th.NGAYLAP_HD,  th.LOAITB_ID, th.DICH_VU, th.TTHD_ID, th.TRANGTHAI_HD,
        th.TRANGTHAITB_ID,  th.MA_TB, th.TEN_TB,  th.DIACHI_LD, th.NGAY_YC, th.NGAYCN_BBBG, th.NGAY_BBBG, th.MA_TIEPTHI,  th.TEN_TIEPTHI, th.TO_TT, th.DONVI_TT,  th.MA_KH, th.HDKH_ID, th.HDTB_ID, th.TOCDO, th.MUCCUOC, th.THUONGHIEU,  th.HOADON,  th.NGAY_HD, th.TIENTHU_TN,  th.HUONG_DC,  th.THANG_BDDC,  th.THANG_KTDC,  th.DATCOC_CSD,  th.DOITUONG,  th.DOIVT, th.TEN_DOI, th.TTVT,  th.TEN_TTVT,  th.DA_GIAO, th.CHUA_GIAO, th.LAP_DAT, th.PHO_ID,  th.PHUONG_ID, th.QUAN_ID, th.GIOHEN_DEN,  th.NE,  th.CAP_GOC, th.TUCAP_GOC, th.DOICAP_GOC,  th.CAP_P, th.DOICAP_P,  th.MA_LT, th.ADSL_PORT, th.NASPORTID, th.CAP_GOC_CU,  th.TUCAP_GOC_CU,  th.DOICAP_GOC_CU, th.CAP_P_CU,  th.DOICAP_P_CU, th.HOPCAP_P_CU, th.ADSL_PORT_CU,  th.NGAY_TTDHTT_NHAN,  th.NGAY_TTVT_NHAN,  th.KENHBH,  th.NGAY_TTVT_NHAN_GO, th.NGAY_CN_GO,  th.DONVI_NHAN_ID, th.DOIVT_GO,  th.TTVT_GO, th.TENTTVT_GO,  th.THUTUC_TN, th.TEN_KENHTHU, th.LYDOTON_TC,  th.NHOM_TON,  th.NGAYCNHENCUOI, th.DVDAU, th.TEN_DVDAU, th.DVCUOI,  th.TEN_DVCUOI,  th.DVPHONGHENDAU, th.DVPHONGHENCUOI,  th.DVCTYHENDAU, th.DVCTYHENCUOI

        ,'' ma_duan, '' ten_duan
        ,  th.SONHA, th.KHU, th.DUONG, th.PHUONG,  th.AP,  th.QUAN,  th.TINH,  th.GHICHU,  th.LOAI_TBI,  th.TINHTRANG_TBI, th.KIEU_TBI,  th.MA_TRAM, th.MANV_DB, th.FULLNAME,  th.MANV_THSAU,  th.TENNV_THSAU
        , nv.ma_nv manv_thdau, nv.ten_nv tennv_thdau
    from (
          select b.*
              -- ch?m
              ,tskt.CAP_GOC, tskt.TUCAP_GOC, tskt.DOICAP_GOC, tskt.cap_p, tskt.doicap_p
              ,tskt.ma_lt, tskt.adsl_port,nas.nasportid
              ,bdtb.CAP_GOC CAP_GOC_CU, bdtb.TUCAP_GOC TUCAP_GOC_CU, bdtb.DOICAP_GOC DOICAP_GOC_CU, bdtb.cap_p cap_p_cu, bdtb.doicap_p doicap_p_cu, bdtb.hopcap_p hopcap_p_cu
              ,bdtb.adsl_port adsl_port_cu,nvdb.manv_db, nvdb.fullname
              ,nv.ma_nv manv_thsau, nv.ten_nv tennv_thsau
          from report.t_bss_119708_tk b
               , report.t_bss_119708_v_bdtb_detail bdtb  --Ch?m
               , report.t_bss_119708_v_tskt_nas nas  --Ch?m
               , report.t_bss_119708_v_hdtb_detail tskt
               , report.t_bss_119708_v_nvdb nvdb
               , (  select * from ( select row_number() over (partition by v.hdtb_id order by v.ngaygiao desc) rn ,v.hdtb_id, nv.ma_nv , nv.ten_nv
                                        from css.giaophieu partition for (28) v , admin.nhanvien nv
                                       where v.NHANVIEN_TH_ID = nv.nhanvien_id and nv.phanvung_id = 28 and v.TTPH_ID in (4) and v.tthd_id = 9
         and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = v.hdtb_id) --- them moi
                                      )aaa where rn = 1
                    )nv
          where  b.hdtb_id= bdtb.hdtb_id(+)
                 and b.hdtb_id = tskt.hdtb_id(+)
                 and b.hdtb_id= nas.hdtb_id(+) --ch?m
                 and b.thuebao_id = nvdb.thuebao_id(+)
                  and b.hdtb_id = nv.hdtb_id (+)--27024
                          ) TH
      left join (  select * from ( select row_number() over (partition by v.hdtb_id order by v.ngaygiao desc) rn,v.hdtb_id, nv.ma_nv, nv.ten_nv
                                   from css.giaophieu partition for (28) v , admin.nhanvien nv
                                   where v.NHANVIEN_TH_ID = nv.nhanvien_id and nv.phanvung_id = 28 and v.TTPH_ID in (4) and v.tthd_id = 9
                                    and  exists (select 1 from report.t_bss_119708_v_taphopthuebao_dv where hdtb_id = v.hdtb_id) --- them moi
                                    and v.HUONGGIAO_ID in (select HUONGGIAO_ID
                                                     from CSS.huonggiao partition for (28) a,css.quytrinh   b where a.tthd_id=4
                                                     and a.quytrinh_id = b.quytrinh_id and b.loaihd_id=3)
                                  )aaa where rn = 1  )nv on th.hdtb_id=nv.hdtb_id and TH.loaihd_id=3

        where donvi_nhan_id = 283601 or doivt = 283601
    )        aa

