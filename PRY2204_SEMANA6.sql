-- Script de inicializacion

CREATE TABLE BANCO 
    ( 
     cod_banco NUMBER (2)  NOT NULL , 
     nombre    VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE BANCO 
    ADD CONSTRAINT BANCO_PK PRIMARY KEY ( cod_banco ) ;

CREATE TABLE COMUNA 
    ( 
     cod_comuna NUMBER (4)  NOT NULL , 
     nombre     VARCHAR2 (50)  NOT NULL , 
     cod_region NUMBER (5)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( cod_comuna ) ;

CREATE TABLE DIAGNOSTICO 
    ( 
     cod_diagnostico NUMBER (3)  NOT NULL , 
     nombre          VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE DIAGNOSTICO 
    ADD CONSTRAINT DIAGNOSTICO_PK PRIMARY KEY ( cod_diagnostico ) ;

CREATE TABLE DIGITADOR 
    ( 
     id_digitador NUMBER (4)  NOT NULL , 
     pnombre      VARCHAR2 (25)  NOT NULL , 
     papellido    VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE DIGITADOR 
    ADD CONSTRAINT DIGITADOR_PK PRIMARY KEY ( id_digitador ) ;

CREATE TABLE DOSIS 
    ( 
     id_medicamento       NUMBER (7)  NOT NULL , 
     id_receta            NUMBER (7)  NOT NULL , 
     descripcion_dosis    VARCHAR2 (25)  NOT NULL , 
     duracion_tratamiento NUMBER (2)  NOT NULL 
    ) 
;

COMMENT ON COLUMN DOSIS.duracion_tratamiento IS 'Duración en días del tratamiento de la dosis' 
;

ALTER TABLE DOSIS 
    ADD CONSTRAINT DOSIS_PK PRIMARY KEY ( id_medicamento, id_receta ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     cod_especialidad NUMBER (3)  NOT NULL , 
     nombre           VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( cod_especialidad ) ;

CREATE TABLE MEDICAMENTO 
    ( 
     cod_medicamento    NUMBER (7)  NOT NULL , 
     nombre             VARCHAR2 (25)  NOT NULL , 
     stock              NUMBER (5)  NOT NULL , 
     via_administracion NUMBER (3)  NOT NULL , 
     tipo_medicamento   NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_PK PRIMARY KEY ( cod_medicamento ) ;

CREATE TABLE MEDICO 
    ( 
     id_medico       NUMBER (5)  NOT NULL , 
     rut_med         NUMBER (8)  NOT NULL , 
     dv_med          CHAR (1)  NOT NULL , 
     pnombre         VARCHAR2 (25)  NOT NULL , 
     snombre         VARCHAR2 (25) , 
     papellido       VARCHAR2 (25)  NOT NULL , 
     sapellido       VARCHAR2 (25) , 
     id_especialidad NUMBER (3)  NOT NULL , 
     telefono        NUMBER (11)  NOT NULL 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT verificador_dv 
    CHECK (dv_med BETWEEN '0' AND '9' OR dv_med IN ('k')) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( id_medico ) ;

ALTER TABLE MEDICO 
    ADD CONSTRAINT telefono_unico UNIQUE ( telefono ) ;

CREATE TABLE PACIENTE 
    ( 
     rut_pac    NUMBER (8)  NOT NULL , 
     dv_pac     CHAR (1)  NOT NULL , 
     pnombre    VARCHAR2 (25)  NOT NULL , 
     snombre    VARCHAR2 (25) , 
     edad       DATE  NOT NULL , 
     telefono   NUMBER (11)  NOT NULL , 
     calle      VARCHAR2 (25)  NOT NULL , 
     cod_comuna NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT verificacion_dv 
    CHECK (dv_pac BETWEEN '0' AND '9' OR dv_pac IN ('k')) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( rut_pac ) ;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT telefono_unicov1 UNIQUE ( telefono ) ;

CREATE TABLE PAGO 
    ( 
     cod_boleta  NUMBER (6)  NOT NULL , 
     id_receta   NUMBER (7)  NOT NULL , 
     fecha_pago  DATE  NOT NULL , 
     monto_total NUMBER (7)  NOT NULL , 
     metodo_pago NUMBER (4)  NOT NULL , 
     id_banco    NUMBER (2)  NOT NULL 
    ) 
;


ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_PK PRIMARY KEY ( cod_boleta, id_receta ) ;

CREATE TABLE RECETA 
    ( 
     cod_receta        NUMBER (7)  NOT NULL , 
     observaciones     VARCHAR2 (500) , 
     fecha_emision     DATE DEFAULT SYSDATE NOT NULL , 
     fecha_vencimiento DATE , 
     id_tipo_receta    NUMBER (3)  NOT NULL , 
     pac_rut           NUMBER (8)  NOT NULL , 
     id_diagnostico    NUMBER (3)  NOT NULL , 
     id_digitador      NUMBER (4)  NOT NULL , 
     id_medico         NUMBER (5)  NOT NULL 
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_PK PRIMARY KEY ( cod_receta ) ;

CREATE TABLE REGION 
    ( 
     cod_region NUMBER (5)  NOT NULL , 
     nombre     VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( cod_region ) ;

CREATE TABLE TIPO_MEDICAMENTO 
    ( 
     cod_tipo_medicamento NUMBER (2)  NOT NULL , 
     nombre               VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_MEDICAMENTO 
    ADD CONSTRAINT TIPO_MEDICAMENTO_PK PRIMARY KEY ( cod_tipo_medicamento ) ;

CREATE TABLE TIPO_RECETA 
    ( 
     cod_receta NUMBER (3)  NOT NULL , 
     nombre     VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE TIPO_RECETA 
    ADD CONSTRAINT TIPO_RECETA_PK PRIMARY KEY ( cod_receta ) ;

CREATE TABLE VIA_MEDICAMENTO 
    ( 
     cod_via_administracion NUMBER (3)  NOT NULL , 
     nombre                 VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE VIA_MEDICAMENTO 
    ADD CONSTRAINT VIA_MEDICAMENTO_PK PRIMARY KEY ( cod_via_administracion ) ;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     cod_region
    ) 
    REFERENCES REGION 
    ( 
     cod_region
    ) 
;

ALTER TABLE DOSIS 
    ADD CONSTRAINT DOSIS_MEDICAMENTO_FK FOREIGN KEY 
    ( 
     id_medicamento
    ) 
    REFERENCES MEDICAMENTO 
    ( 
     cod_medicamento
    ) 
;

ALTER TABLE DOSIS 
    ADD CONSTRAINT DOSIS_RECETA_FK FOREIGN KEY 
    ( 
     id_receta
    ) 
    REFERENCES RECETA 
    ( 
     cod_receta
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_TIPO_MED_FK FOREIGN KEY 
    ( 
     tipo_medicamento
    ) 
    REFERENCES TIPO_MEDICAMENTO 
    ( 
     cod_tipo_medicamento
    ) 
;

ALTER TABLE MEDICAMENTO 
    ADD CONSTRAINT MEDICAMENTO_VIA_MEDICAMENTO_FK FOREIGN KEY 
    ( 
     via_administracion
    ) 
    REFERENCES VIA_MEDICAMENTO 
    ( 
     cod_via_administracion
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     cod_especialidad
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_COMUNA_FK FOREIGN KEY 
    ( 
     cod_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     cod_comuna
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_BANCO_FK FOREIGN KEY 
    ( 
     id_banco
    ) 
    REFERENCES BANCO 
    ( 
     cod_banco
    ) 
;

ALTER TABLE PAGO 
    ADD CONSTRAINT PAGO_RECETA_FK FOREIGN KEY 
    ( 
     id_receta
    ) 
    REFERENCES RECETA 
    ( 
     cod_receta
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_DIAGNOSTICO_FK FOREIGN KEY 
    ( 
     id_diagnostico
    ) 
    REFERENCES DIAGNOSTICO 
    ( 
     cod_diagnostico
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_DIGITADOR_FK FOREIGN KEY 
    ( 
     id_digitador
    ) 
    REFERENCES DIGITADOR 
    ( 
     id_digitador
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_MEDICO_FK FOREIGN KEY 
    ( 
     id_medico
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_PACIENTE_FK FOREIGN KEY 
    ( 
     pac_rut
    ) 
    REFERENCES PACIENTE 
    ( 
     rut_pac
    ) 
;

ALTER TABLE RECETA 
    ADD CONSTRAINT RECETA_TIPO_RECETA_FK FOREIGN KEY 
    ( 
     id_tipo_receta
    ) 
    REFERENCES TIPO_RECETA 
    ( 
     cod_receta
    ) 
;

CREATE SEQUENCE COMUNA_cod_comuna_SEQ 
START WITH 1101 
    NOCACHE 
    ORDER ;

CREATE OR REPLACE TRIGGER COMUNA_cod_comuna_TRG 
BEFORE INSERT ON COMUNA 
FOR EACH ROW 
WHEN (NEW.cod_comuna IS NULL) 
BEGIN 
    :NEW.cod_comuna := COMUNA_cod_comuna_SEQ.NEXTVAL; 
END;
/

CREATE SEQUENCE ESPECIALIDAD_cod_especialidad 
START WITH 000 
    NOCACHE 
    ORDER ;

CREATE OR REPLACE TRIGGER ESPECIALIDAD_cod_especialidad 
BEFORE INSERT ON ESPECIALIDAD 
FOR EACH ROW 
BEGIN 
    :NEW.cod_especialidad := ESPECIALIDAD_cod_especialidad.NEXTVAL; 
END;
/

CREATE SEQUENCE REGION_cod_region_SEQ 
START WITH 1 
    NOCACHE 
    ORDER ;

CREATE OR REPLACE TRIGGER REGION_cod_region_TRG 
BEFORE INSERT ON REGION 
FOR EACH ROW 
WHEN (NEW.cod_region IS NULL) 
BEGIN 
    :NEW.cod_region := REGION_cod_region_SEQ.NEXTVAL; 
END;
/

-- Caso 2
ALTER TABLE MEDICAMENTO
    ADD precio_unitario NUMBER(7) NOT NULL
    ADD CONSTRAINT CHK_PRECIO_UNITARIO
    CHECK (precio_unitario BETWEEN 1000 AND 2000000);
    
-- Cambiar el tipo de dato de pago
ALTER TABLE PAGO 
MODIFY metodo_pago VARCHAR2(12)
ADD CONSTRAINT CHK_METODO_PAGO
CHECK (metodo_pago IN ('EFECTIVO', 'TARJETA', 'TRANSFERENCIA'));

-- Eliminar la columna edad
ALTER TABLE PACIENTE 
DROP COLUMN edad;

-- Agregar la nueva columna fecha_nacimiento
ALTER TABLE PACIENTE 
ADD fecha_nacimiento DATE NOT NULL;
