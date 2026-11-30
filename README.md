# 📚 Base de datos de una editorial

Diseño de la base de datos de una editorial: libros, autores, temáticas, clientes, ventas y la red comercial (oficinas, comerciales, vendedores, técnicos y directores).

Proyecto de la asignatura de **Bases de datos** de 1º DAM, modelado con **Oracle SQL Developer Data Modeler**.

## Contenido

| Archivo | Descripción |
|---|---|
| `schema.sql` | Script `CREATE TABLE` con las 20 tablas, sus claves primarias y ajenas |
| `README.md` | Este documento, con el diagrama entidad-relación |

## Diagrama entidad-relación

```mermaid
erDiagram
    DatosPersonales ||--o{ Comercial : "DatosPersonales_dni"
    Oficina ||--o{ Comercial : "Oficina_codOficina"
    DatosPersonales ||--o{ Autor : "DatosPersonales_dni"
    Provincia ||--o{ Localidad : "Provincia_codProv"
    Domicilio ||--o{ Localidad : "Domicilio_id_domicilio"
    DatosPersonales ||--o{ Cliente : "DatosPersonales_dni"
    DatosPersonales ||--o{ Edita : "DatosPersonales_dni"
    Libro ||--o{ Edita : "Libro_ISBN"
    DatosPersonales ||--o{ Domicilio : "DatosPersonales_dni"
    DatosPersonales ||--o{ Correo : "DatosPersonales_dni"
    Venta ||--o{ LineaVenta : "Venta_codVenta"
    Libro ||--o{ LineaVenta : "Libro_ISBN"
    DatosPersonales ||--o{ Tecnico : "DatosPersonales_dni"
    DatosPersonales ||--o{ Director : "DatosPersonales_dni"
    Oficina ||--o{ Director : "Oficina_codOficina"
    DatosPersonales ||--o{ Autoria : "DatosPersonales_dni"
    Libro ||--o{ Autoria : "Libro_ISBN"
    Libro ||--o{ Libro_has_tematica : "Libro_ISBN"
    Tematica ||--o{ Libro_has_tematica : "Tematica_Tematica"
    DatosPersonales ||--o{ Vendedor : "DatosPersonales_dni"
    Venta ||--o{ Vendedor : "Venta_codVenta"
    Oficina ||--o{ Vendedor : "Oficina_codOficina"
    DatosPersonales ||--o{ Telefono : "DatosPersonales_dni"
    Comercial {
        INT numProvincia
        VARCHAR_9 DatosPersonales_dni FK
        VARCHAR_45 Oficina_codOficina FK
    }
    Tematica {
        VARCHAR_45 Tematica PK
    }
    Autor {
        INT Porcentaje
        VARCHAR_9 DatosPersonales_dni FK
    }
    Localidad {
        VARCHAR_100 Localidad
        VARCHAR_50 Provincia_codProv FK
        INT Domicilio_id_domicilio FK
    }
    Cliente {
        INT numTarjeta
        VARCHAR_9 DatosPersonales_dni FK
    }
    Venta {
        VARCHAR_45 codVenta PK
        DATE Fecha
        INT numLineaVenta
        VARCHAR_45 Tipo
    }
    Edita {
        VARCHAR_9 DatosPersonales_dni PK,FK
        INT Libro_ISBN PK,FK
    }
    DatosPersonales {
        VARCHAR_9 dni PK
        VARCHAR_50 nombre
        VARCHAR_50 pr_apellido
        VARCHAR_50 sg_apellido
    }
    Domicilio {
        INT id_domicilio PK
        VARCHAR_100 nombre_via
        INT numero
        VARCHAR_45 Domiciliocol
        VARCHAR_9 DatosPersonales_dni FK
    }
    Provincia {
        VARCHAR_50 codProv PK
        VARCHAR_50 Provincia
    }
    Correo {
        VARCHAR_100 idCorreo PK
        VARCHAR_9 DatosPersonales_dni FK
    }
    LineaVenta {
        VARCHAR_45 Venta_codVenta PK,FK
        INT Libro_ISBN PK,FK
    }
    Tecnico {
        INT Comision
        DATE FechaAlta
        VARCHAR_9 DatosPersonales_dni FK
    }
    Director {
        DATE fechaCese
        VARCHAR_9 DatosPersonales_dni FK
        VARCHAR_45 Oficina_codOficina FK
    }
    Libro {
        INT ISBN PK
        VARCHAR_45 Titulo
        INT numPag
    }
    Autoria {
        VARCHAR_9 DatosPersonales_dni PK,FK
        INT Libro_ISBN PK,FK
    }
    Libro_has_tematica {
        INT Libro_ISBN PK,FK
        VARCHAR_45 Tematica_Tematica PK,FK
    }
    Vendedor {
        VARCHAR_45 Turno
        VARCHAR_9 DatosPersonales_dni FK
        VARCHAR_45 Venta_codVenta FK
        VARCHAR_45 Oficina_codOficina PK,FK
    }
    Oficina {
        VARCHAR_45 codOficina PK
        VARCHAR_100 Direccion
        INT Telefono
    }
    Telefono {
        INT numTelefono PK
        VARCHAR_9 DatosPersonales_dni FK
    }
```

## Decisiones de diseño

- **Datos personales comunes**: autores, clientes, comerciales, vendedores, técnicos y directores comparten la tabla `DatosPersonales` (DNI, nombre y apellidos) y la referencian por su DNI.
- **Relaciones muchos a muchos** resueltas con tablas intermedias:
  - `Autoria`: qué autores han escrito cada libro.
  - `Libro_has_tematica`: las temáticas de cada libro.
  - `LineaVenta`: los libros incluidos en cada venta.
  - `Edita`: la relación entre personas y libros editados.
- **Datos de contacto en tablas propias**: `Telefono`, `Correo` y `Domicilio` permiten guardar varios por persona.
- **Ubicación**: `Domicilio`, `Localidad` y `Provincia` separan la dirección en niveles.

## Cómo usarlo

El script es SQL estándar. Por ejemplo, con SQLite:

```bash
sqlite3 editorial.db < schema.sql
```

## Tecnologías

Oracle SQL Developer Data Modeler, Modelo entidad-relación, Modelo relacional, SQL
