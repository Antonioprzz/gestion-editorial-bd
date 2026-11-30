-- Base de datos de una editorial
-- Script generado a partir del modelo de Oracle SQL Developer Data Modeler

CREATE TABLE DatosPersonales (
    dni VARCHAR(9) NOT NULL,
    nombre VARCHAR(50),
    pr_apellido VARCHAR(50),
    sg_apellido VARCHAR(50),
    CONSTRAINT pk_datospersonales PRIMARY KEY (dni)
);

CREATE TABLE Oficina (
    codOficina VARCHAR(45) NOT NULL,
    Direccion VARCHAR(100),
    Telefono INT,
    CONSTRAINT pk_oficina PRIMARY KEY (codOficina)
);

CREATE TABLE Comercial (
    numProvincia INT,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    Oficina_codOficina VARCHAR(45) NOT NULL,
    CONSTRAINT fk_comercial_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni),
    CONSTRAINT fk_comercial_oficina_codoficina FOREIGN KEY (Oficina_codOficina) REFERENCES Oficina (codOficina)
);

CREATE TABLE Tematica (
    Tematica VARCHAR(45) NOT NULL,
    CONSTRAINT pk_tematica PRIMARY KEY (Tematica)
);

CREATE TABLE Autor (
    Porcentaje INT,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    CONSTRAINT fk_autor_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni)
);

CREATE TABLE Provincia (
    codProv VARCHAR(50) NOT NULL,
    Provincia VARCHAR(50),
    CONSTRAINT pk_provincia PRIMARY KEY (codProv)
);

CREATE TABLE Domicilio (
    id_domicilio INT NOT NULL,
    nombre_via VARCHAR(100),
    numero INT,
    Domiciliocol VARCHAR(45),
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    CONSTRAINT pk_domicilio PRIMARY KEY (id_domicilio),
    CONSTRAINT fk_domicilio_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni)
);

CREATE TABLE Localidad (
    Localidad VARCHAR(100),
    Provincia_codProv VARCHAR(50) NOT NULL,
    Domicilio_id_domicilio INT NOT NULL,
    CONSTRAINT fk_localidad_provincia_codprov FOREIGN KEY (Provincia_codProv) REFERENCES Provincia (codProv),
    CONSTRAINT fk_localidad_domicilio_id_domicilio FOREIGN KEY (Domicilio_id_domicilio) REFERENCES Domicilio (id_domicilio)
);

CREATE TABLE Cliente (
    numTarjeta INT,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    CONSTRAINT fk_cliente_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni)
);

CREATE TABLE Venta (
    codVenta VARCHAR(45) NOT NULL,
    Fecha DATE,
    numLineaVenta INT,
    Tipo VARCHAR(45),
    CONSTRAINT pk_venta PRIMARY KEY (codVenta)
);

CREATE TABLE Libro (
    ISBN INT NOT NULL,
    Titulo VARCHAR(45),
    numPag INT,
    CONSTRAINT pk_libro PRIMARY KEY (ISBN)
);

CREATE TABLE Edita (
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    Libro_ISBN INT NOT NULL,
    CONSTRAINT pk_edita PRIMARY KEY (DatosPersonales_dni, Libro_ISBN),
    CONSTRAINT fk_edita_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni),
    CONSTRAINT fk_edita_libro_isbn FOREIGN KEY (Libro_ISBN) REFERENCES Libro (ISBN)
);

CREATE TABLE Correo (
    idCorreo VARCHAR(100) NOT NULL,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    CONSTRAINT pk_correo PRIMARY KEY (idCorreo),
    CONSTRAINT fk_correo_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni)
);

CREATE TABLE LineaVenta (
    Venta_codVenta VARCHAR(45) NOT NULL,
    Libro_ISBN INT NOT NULL,
    CONSTRAINT pk_lineaventa PRIMARY KEY (Venta_codVenta, Libro_ISBN),
    CONSTRAINT fk_lineaventa_venta_codventa FOREIGN KEY (Venta_codVenta) REFERENCES Venta (codVenta),
    CONSTRAINT fk_lineaventa_libro_isbn FOREIGN KEY (Libro_ISBN) REFERENCES Libro (ISBN)
);

CREATE TABLE Tecnico (
    Comision INT,
    FechaAlta DATE,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    CONSTRAINT fk_tecnico_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni)
);

CREATE TABLE Director (
    fechaCese DATE,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    Oficina_codOficina VARCHAR(45) NOT NULL,
    CONSTRAINT fk_director_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni),
    CONSTRAINT fk_director_oficina_codoficina FOREIGN KEY (Oficina_codOficina) REFERENCES Oficina (codOficina)
);

CREATE TABLE Autoria (
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    Libro_ISBN INT NOT NULL,
    CONSTRAINT pk_autoria PRIMARY KEY (DatosPersonales_dni, Libro_ISBN),
    CONSTRAINT fk_autoria_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni),
    CONSTRAINT fk_autoria_libro_isbn FOREIGN KEY (Libro_ISBN) REFERENCES Libro (ISBN)
);

CREATE TABLE Libro_has_tematica (
    Libro_ISBN INT NOT NULL,
    Tematica_Tematica VARCHAR(45) NOT NULL,
    CONSTRAINT pk_libro_has_tematica PRIMARY KEY (Libro_ISBN, Tematica_Tematica),
    CONSTRAINT fk_libro_has_tematica_libro_isbn FOREIGN KEY (Libro_ISBN) REFERENCES Libro (ISBN),
    CONSTRAINT fk_libro_has_tematica_tematica_tematica FOREIGN KEY (Tematica_Tematica) REFERENCES Tematica (Tematica)
);

CREATE TABLE Vendedor (
    Turno VARCHAR(45),
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    Venta_codVenta VARCHAR(45) NOT NULL,
    Oficina_codOficina VARCHAR(45) NOT NULL,
    CONSTRAINT pk_vendedor PRIMARY KEY (Oficina_codOficina),
    CONSTRAINT fk_vendedor_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni),
    CONSTRAINT fk_vendedor_venta_codventa FOREIGN KEY (Venta_codVenta) REFERENCES Venta (codVenta),
    CONSTRAINT fk_vendedor_oficina_codoficina FOREIGN KEY (Oficina_codOficina) REFERENCES Oficina (codOficina)
);

CREATE TABLE Telefono (
    numTelefono INT NOT NULL,
    DatosPersonales_dni VARCHAR(9) NOT NULL,
    CONSTRAINT pk_telefono PRIMARY KEY (numTelefono),
    CONSTRAINT fk_telefono_datospersonales_dni FOREIGN KEY (DatosPersonales_dni) REFERENCES DatosPersonales (dni)
);
