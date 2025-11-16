--Tablas
---COMUNAS

CREATE TABLE
  public.comunas_v1 (
    gid serial NOT NULL,
    cut_reg character varying(10) NULL,
    cut_prov character varying(10) NULL,
    cut_com character varying(10) NULL,
    region character varying(50) NULL,
    provincia character varying(50) NULL,
    comuna character varying(50) NULL,
    superficie double precision NULL,
    geom geometry (MultiPolygon, 4326) NULL
  );

ALTER TABLE
  public.comunas_v1
ADD
  CONSTRAINT comunas_v1_pkey PRIMARY KEY (gid)

----ESTABLECIMIENTOS EDUCACIONALES 

CREATE TABLE
  public.est_educacionales (
    gid serial NOT NULL,
    agno numeric NULL,
    rbd numeric NULL,
    dgv_rbd numeric NULL,
    nom_rbd character varying(254) NULL,
    tipo_sost numeric NULL,
    cod_reg_rb numeric NULL,
    nom_reg_rb character varying(254) NULL,
    cod_pro_rb numeric NULL,
    cod_com_rb numeric NULL,
    nom_com_rb character varying(254) NULL,
    cod_deprov numeric NULL,
    nom_deprov character varying(254) NULL,
    tipo_depen numeric NULL,
    direccion character varying(254) NULL,
    numero numeric NULL,
    referencia character varying(254) NULL,
    latitud numeric NULL,
    longitud numeric NULL,
    mat_parv numeric NULL,
    mat_bas_re numeric NULL,
    mat_bas_ad numeric NULL,
    mat_esp numeric NULL,
    mat_mhc_re numeric NULL,
    mat_mhc_ad numeric NULL,
    mat_mtp_re numeric NULL,
    mat_mtp_ad numeric NULL,
    mat_total numeric NULL,
    mat_hom_to numeric NULL,
    mat_muj_to numeric NULL,
    mat_si_tot numeric NULL,
    cur_sim_to numeric NULL,
    cur_comb_t numeric NULL,
    ubicacion geometry (Point, 4326) NULL
  );

ALTER TABLE
  public.est_educacionales
ADD
  CONSTRAINT est_educacionales_pkey PRIMARY KEY (gid)

-----REDES HIDOGRAFICAS
CREATE TABLE
  public.redes_hidograficas (
    gid serial NOT NULL,
    cod_cuen character varying(10) NULL,
    cod_subc character varying(10) NULL,
    cod_ssubc character varying(10) NULL,
    nom_cuen character varying(100) NULL,
    nom_subc character varying(100) NULL,
    nom_ssubc character varying(100) NULL,
    strahler_n numeric NULL,
    nombre_bcn character varying(100) NULL,
    tipo_bcn character varying(50) NULL,
    nombre_mop character varying(100) NULL,
    tipo_mop character varying(50) NULL,
    direccion character varying(50) NULL,
    shape_leng numeric NULL,
    ident double precision NULL,
    trazado geometry (MultiLineString, 4326) NULL
  );

ALTER TABLE
  public.redes_hidograficas
ADD
  CONSTRAINT redes_hidograficas_pkey PRIMARY KEY (gid)

------AREAS VERDES
CREATE TABLE
  public.areas_verdes (
    gid serial NOT NULL,
    objectid double precision NULL,
    st_area_sh numeric NULL,
    st_length_ numeric NULL,
    nombre character varying(50) NULL,
    tipo_snasp character varying(50) NULL,
    region character varying(50) NULL,
    cod_region integer NULL,
    area geometry (MultiPolygon, 4326) NULL
  );

ALTER TABLE
  public.areas_verdes
ADD
  CONSTRAINT areas_verdes_pkey PRIMARY KEY (gid)