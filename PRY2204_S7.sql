-- =================================================
-- DROPS
-- 'CASCADE CONSTRAINTS' asegura que se eliminen las claves foráneas relacionadas.
-- =================================================
DROP TABLE REGION CASCADE CONSTRAINTS;
DROP TABLE ESTADO_CIVIL CASCADE CONSTRAINTS;
DROP TABLE GENERO CASCADE CONSTRAINTS;
DROP TABLE TITULO CASCADE CONSTRAINTS;
DROP TABLE IDIOMA CASCADE CONSTRAINTS;
DROP TABLE COMUNA CASCADE CONSTRAINTS;
DROP TABLE COMPANIA CASCADE CONSTRAINTS;
DROP TABLE PERSONAL CASCADE CONSTRAINTS;
DROP TABLE TITULACION CASCADE CONSTRAINTS;
DROP TABLE DOMINIO CASCADE CONSTRAINTS; 

-- REGION
CREATE TABLE REGION (
id_region NUMBER GENERATED ALWAYS AS IDENTITY START WITH 7 INCREMENT BY 2, 
nombre_region VARCHAR2(25) NOT NULL,
CONSTRAINT PK_REGION PRIMARY KEY (id_region)
);

-- ESTADO CIVIL
CREATE TABLE ESTADO_CIVIL (
id_estado_civil VARCHAR2(2), 
descripcion_est_civil VARCHAR2 (25) NOT NULL,
CONSTRAINT PK_ESTADO_CIVIL PRIMARY KEY (id_estado_civil)
);

-- GENERO
CREATE TABLE GENERO (
id_genero VARCHAR2(3),
descripcion_genero VARCHAR2(25)NOT NULL,
CONSTRAINT PK_GENERO PRIMARY KEY (id_genero)
);

-- TITULO
CREATE TABLE TITULO (
id_titulo VARCHAR2(3), 
descripcion_titulo VARCHAR2(60) NOT NULL,
CONSTRAINT PK_TITULO PRIMARY KEY (id_titulo)
);

-- IDIOMA
CREATE TABLE IDIOMA (
id_idioma NUMBER GENERATED ALWAYS AS IDENTITY START WITH 25 INCREMENT BY 3,
nombre_idioma VARCHAR2 (30) NOT NULL,
CONSTRAINT PK_IDIOMA PRIMARY KEY (id_idioma)
);

-- COMUNA
CREATE TABLE COMUNA (
id_comuna NUMBER (5), 
comuna_nombre VARCHAR2 (25) NOT NULL, 
cod_region NUMBER NOT NULL,
CONSTRAINT PK_COMUNA PRIMARY KEY (id_comuna), 
CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region) REFERENCES Region(id_region)
);

-- COMPANIA 
CREATE TABLE COMPANIA (
id_empresa NUMBER (2), 
nombre_empresa VARCHAR2 (25) NOT NULL, 
calle VARCHAR2 (50) NOT NULL,
numeracion NUMBER (5) NOT NULL,
renta_promedio NUMBER (10) NOT NULL, 
pct_aumento NUMBER (4,3),
CONSTRAINT PK_COMPANIA PRIMARY KEY (id_empresa),
CONSTRAINT UQ_COMPANIA UNIQUE (nombre_empresa)  
); 

-- PERSONAL
CREATE TABLE PERSONAL (
rut_persona NUMBER(8), 
dv_persona CHAR(1) NOT NULL, 
primer_nombre VARCHAR2(25) NOT NULL,
segundo_nombre VARCHAR2(25),
primer_apellido VARCHAR2(25) NOT NULL,
segundo_apellido VARCHAR2(25) NOT NULL,
fecha_contratacion DATE NOT NULL,
fecha_nacimiento DATE NOT NULL,
email VARCHAR2(200), 
calle VARCHAR2(50) NOT NULL, 
numeracion NUMBER(5) NOT NULL, 
sueldo NUMBER(10) NOT NULL,
cod_comuna NUMBER (5), 
cod_region NUMBER (2), 
cod_genero VARCHAR2 (3), 
cod_estado_civil VARCHAR2 (2),
cod_empresa NUMBER (2), 
encargado_rut NUMBER (8), 
CONSTRAINT PK_PERSONA PRIMARY KEY (rut_persona),
CONSTRAINT FK_PERSONAL_COMUNA FOREIGN KEY (cod_comuna) REFERENCES COMUNA (id_comuna),
CONSTRAINT FK_PERSONAL_GENERO FOREIGN KEY (cod_genero) REFERENCES GENERO (id_genero), 
CONSTRAINT FK_PERSONAL_ESTADO_CIVIL FOREIGN KEY (cod_estado_civil) REFERENCES ESTADO_CIVIL (id_estado_civil),
CONSTRAINT FK_PERSONAL_COMPANIA FOREIGN KEY (cod_empresa) REFERENCES COMPANIA (id_empresa),
CONSTRAINT FK_PERSONAL_REGION FOREIGN KEY (cod_region) REFERENCES REGION (id_region)
);

ALTER TABLE PERSONAL 
ADD CONSTRAINT FK_PERSONAL_PERSONAL FOREIGN KEY (encargado_rut) REFERENCES PERSONAL (rut_persona);

ALTER TABLE PERSONAL
ADD CONSTRAINT CK_PERSONAL_DV_PERSONA CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));

ALTER TABLE PERSONAL
ADD CONSTRAINT UQ_PERSONAL_EMAIL UNIQUE (email);

ALTER TABLE PERSONAL 
ADD CONSTRAINT CK_PERSONAL_SUELDO CHECK (sueldo >= 450000); 

-- TITULACION
CREATE TABLE TITULACION (
cod_titulo VARCHAR2 (3),
persona_rut NUMBER (8),
fecha_titulacion DATE NOT NULL,
CONSTRAINT PK_TITULACION PRIMARY KEY (cod_titulo, persona_rut),
CONSTRAINT FK_TITULACION_PERSONAL FOREIGN KEY (persona_rut) REFERENCES PERSONAL (rut_persona), 
CONSTRAINT FK_TITULACION_TITULO FOREIGN KEY (cod_titulo) REFERENCES TITULO(id_titulo)
); 

-- DOMINIO
CREATE TABLE DOMINIO (
id_idioma NUMBER, 
persona_rut NUMBER (8), 
nivel VARCHAR2(25) NOT NULL,
CONSTRAINT PK_DOMINIO PRIMARY KEY (id_idioma, persona_rut),
CONSTRAINT FK_DOMINIO_IDIOMA FOREIGN KEY (id_idioma) REFERENCES IDIOMA (id_idioma), 
CONSTRAINT FK_DOMINIO_PERSONAL FOREIGN KEY (persona_rut) REFERENCES PERSONAL (rut_persona)
); 

-- =================================================
-- SEQUENCES
-- =================================================
DROP SEQUENCE SEQ_COMUNA; 

CREATE SEQUENCE SEQ_COMUNA
START  WITH 1101
INCREMENT BY 6
NOCACHE; 

DROP SEQUENCE SEQ_COMPANIA;

CREATE SEQUENCE SEQ_COMPANIA
START WITH 10
INCREMENT BY 5
NOCACHE;

-- =================================================
-- IDIOMAS
-- =================================================
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Ingles'); 
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Chino'); 
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Aleman');
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Español');  
INSERT INTO IDIOMA (nombre_idioma) VALUES ('Frances');

-- =================================================
-- REGIONES
-- =================================================
INSERT INTO REGION (nombre_region) VALUES ('Metropolitana'); 
INSERT INTO REGION (nombre_region) VALUES ('Valparaíso'); 
INSERT INTO REGION (nombre_region) VALUES ('Biobío');
INSERT INTO REGION (nombre_region) VALUES ('Araucanía');
INSERT INTO REGION (nombre_region) VALUES ('Los Lagos');

-- =================================================
-- COMUNAS
-- =================================================
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Santiago Centro', 7); 
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL,'Providencia', 7); 
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Las Condes', 7); 
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Valparaíso', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Quilpué', 9);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Concepción', 11);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Talcahuano', 11);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Chiguayante', 11);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Temuco', 13);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Villarica', 13);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Puerto Montt', 15);
INSERT INTO COMUNA (id_comuna, comuna_nombre, cod_region) VALUES (SEQ_COMUNA.NEXTVAL, 'Castro', 15);

-- =================================================
-- COMPANIAS
-- =================================================
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter SPA', 'Av. Apoquindo', 4500, 25000000, 0.065); 
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Market', 'Av. Providencia', 2101, 1800000, 0.055);
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Home', 'Av.Vicuña Mackenna', 1245, 2000000, 0.060); 
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Fashion', 'Calle Huérfanos', 980, 1700000, 0.070); 
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Electronics', 'Av. Libertador Bernando OHiggins', 3567, 2200000, 0.068); 
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Tech', 'Calle Los Leones', 1570, 2200000, 0.058); 
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento)
VALUES (SEQ_COMPANIA.NEXTVAL, 'Carpenter Logistics', 'Av La Paz', 2700, 2500000, 0.065); 

-- INFORME 1
SELECT nombre_empresa AS "Nombre Empresa", 
calle || ' ' || numeracion AS "Dirección", 
renta_promedio AS "Renta Promedio", 
renta_promedio * (1 + pct_aumento) AS "Simulación de Renta"
FROM COMPANIA 
ORDER BY renta_promedio DESC, nombre_empresa ASC; 

-- INFORME 2
SELECT id_empresa AS "CODIGO", 
nombre_empresa AS "EMPRESA", 
renta_promedio AS "PROM RENTA ACTUAL", 
pct_aumento + 0.15 AS "PCT AUMENTADO EN 15%", 
renta_promedio * (1 + pct_aumento + 0.15) AS "RENTA AUMENTADA"
FROM COMPANIA 
ORDER BY renta_promedio * (1 + pct_aumento + 0.15) DESC; 





