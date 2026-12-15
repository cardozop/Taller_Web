CREATE DATABASE IF NOT EXISTS FRT2026;
USE FRT2026;

CREATE TABLE VEHICULO (
    veh_cod INT AUTO_INCREMENT PRIMARY KEY,
    veh_marca VARCHAR(50) NOT NULL,
    veh_color VARCHAR(30) NOT NULL,
    veh_modelo VARCHAR(50) NOT NULL,
    veh_tipo VARCHAR(30) NOT NULL,
    veh_placa VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE FUNCIONARIO (
    fun_cod INT AUTO_INCREMENT PRIMARY KEY,
    fun_nombre VARCHAR(100) NOT NULL,
    fun_licencia_num VARCHAR(50) NOT NULL
);

CREATE TABLE USUARIO (
    usu_cod INT AUTO_INCREMENT PRIMARY KEY,
    usu_nombre VARCHAR(100) NOT NULL,
    usu_login VARCHAR(50) NOT NULL UNIQUE,
    usu_clave VARCHAR(255) NOT NULL,
    usu_nivel VARCHAR(30) NOT NULL,
    usu_estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
    fun_cod INT NULL,

    CONSTRAINT USUARIO_fk1
        FOREIGN KEY (fun_cod) REFERENCES FUNCIONARIO(fun_cod)
);

CREATE TABLE RECEPCION (
    rec_cod INT AUTO_INCREMENT PRIMARY KEY,
    veh_cod INT NOT NULL,
    ent_cod INT NOT NULL,
    reci_cod INT NOT NULL,
    rec_fecha_entrega DATE NOT NULL,
    rec_fecha_devolucion DATE NOT NULL,
    rec_km_entrega INT NOT NULL,
    rec_km_devolucion INT NOT NULL,
    rec_lugar_entrega VARCHAR(100) NOT NULL,
    rec_lugar_devolucion VARCHAR(100) NOT NULL,
    rec_nivel_combustible DECIMAL(5,2) NOT NULL,
    rec_observaciones TEXT NOT NULL,

    CONSTRAINT RECEPCION_fk1
        FOREIGN KEY (veh_cod) REFERENCES VEHICULO(veh_cod)
);

CREATE TABLE INSPECCION (
    ins_cod INT AUTO_INCREMENT PRIMARY KEY,
    rec_cod INT NOT NULL,

    CONSTRAINT INSPECCION_fk1
        FOREIGN KEY (rec_cod) REFERENCES RECEPCION(rec_cod)
);

CREATE TABLE TIPO_ITEM (
    tipo_cod INT AUTO_INCREMENT PRIMARY KEY,
    tipo_descripcion VARCHAR(50) NOT NULL
);

CREATE TABLE ITEM (
    item_cod INT AUTO_INCREMENT PRIMARY KEY,
    item_nombre VARCHAR(100) NOT NULL,
    tipo_cod INT NOT NULL,

    CONSTRAINT ITEM_fk1
        FOREIGN KEY (tipo_cod) REFERENCES TIPO_ITEM(tipo_cod)
);

CREATE TABLE DETALLE_INSPECCION (
    det_cod INT AUTO_INCREMENT PRIMARY KEY,
    ins_cod INT NOT NULL,
    item_cod INT NOT NULL,
    det_estado_antes VARCHAR(20) NOT NULL,
    det_estado_despues VARCHAR(20) NOT NULL,

    CONSTRAINT DETALLE_INSPECCION_fk1
        FOREIGN KEY (ins_cod) REFERENCES INSPECCION(ins_cod),

    CONSTRAINT DETALLE_INSPECCION_fk2
        FOREIGN KEY (item_cod) REFERENCES ITEM(item_cod)
);