-- Muñoz Alejo Ramses Oziel N.L 26
-- Tarea 3
DROP TABLE Conductor_Camion;
DROP TABLE ConductorRuta;
DROP TABLE RutaNacional;
DROP TABLE Internacional;
DROP TABLE Nacional;
DROP TABLE Camion;
DROP TABLE C_Local;
DROP TABLE Conductor;
DROP TABLE Paquete;

create table Paquete (
    Codigo integer not null,
    Destinatario character(50) not null,
    Peso integer not null,
    Direccion character(100) not null,
    constraint pk_paquete primary key (Codigo)
);

insert into Paquete values (1, 'Juan Perez', 12, 'Av Juarez 101');
insert into Paquete values (2, 'Maria Lopez', 8, 'Calle Hidalgo 45');
insert into Paquete values (3, 'Carlos Ruiz', 15, 'Av Central 220');
insert into Paquete values (4, 'Ana Torres', 6, 'Reforma 80');
insert into Paquete values (5, 'Luis Gomez', 20, 'Col Centro 33');
insert into Paquete values (6, 'Sofia Reyes', 9, 'Av Universidad 12');
insert into Paquete values (7, 'Miguel Diaz', 18, 'Calle Morelos 77');
insert into Paquete values (8, 'Elena Cruz', 7, 'Insurgentes 150');


create table Conductor (
    RFC character(13) not null,
    Direccion character(100) not null,
    Nombre character(50) not null,
    constraint pk_conductor primary key (RFC)
);

insert into Conductor values ('RFC000000001', 'Texcoco', 'Pedro Ramirez');
insert into Conductor values ('RFC000000002', 'Nezahualcoyotl', 'Luis Hernandez');
insert into Conductor values ('RFC000000003', 'Ecatepec', 'Karla Jimenez');
insert into Conductor values ('RFC000000004', 'Puebla', 'Mario Torres');

create table ConductorRuta (
    RFC character(13) not null,
    Ruta character(20) not null,
    constraint pk_conductorruta primary key (RFC, Ruta),
    constraint fk_conductorruta foreign key (RFC)
        references Conductor (RFC)
);

insert into ConductorRuta values ('RFC000000001', 'Ruta 1');
insert into ConductorRuta values ('RFC000000001', 'Ruta 2');
insert into ConductorRuta values ('RFC000000002', 'Ruta 3');
insert into ConductorRuta values ('RFC000000002', 'Ruta 4');
insert into ConductorRuta values ('RFC000000003', 'Ruta 5');
insert into ConductorRuta values ('RFC000000003', 'Ruta 6');
insert into ConductorRuta values ('RFC000000004', 'Ruta 7');
insert into ConductorRuta values ('RFC000000004', 'Ruta 8');

create table Camion (
    Placa character(10) not null,
    CargaMaxima integer not null,
    CiudadResguardo character(50) not null,
    constraint pk_camion primary key (Placa)
);

insert into Camion values ('ABC1234', 5000, 'CDMX');
insert into Camion values ('DEF5678', 6500, 'Toluca');
insert into Camion values ('GHI9012', 7000, 'Puebla');
insert into Camion values ('JKL3456', 4800, 'Queretaro');

create table Conductor_Camion (
    RFC character(13) not null,
    Placa character(10) not null,
    Fecha date not null,
    constraint pk_con_cam primary key (RFC, Placa, Fecha),
    constraint fk_cc_conductor foreign key (RFC)
        references Conductor (RFC),
    constraint fk_cc_camion foreign key (Placa)
        references Camion (Placa)
);

insert into Conductor_Camion values ('RFC000000001','ABC1234','2026-04-01');
insert into Conductor_Camion values ('RFC000000002','DEF5678','2026-04-02');
insert into Conductor_Camion values ('RFC000000003','GHI9012','2026-04-03');
insert into Conductor_Camion values ('RFC000000004','JKL3456','2026-04-04');


create table C_Local (
    Codigo_CLocal integer not null,
    Nombre character(50) not null,
    constraint pk_clocal primary key (Codigo_CLocal)
);

insert into C_Local values (101, 'Sucursal Norte');
insert into C_Local values (102, 'Sucursal Sur');
insert into C_Local values (103, 'Sucursal Centro');
insert into C_Local values (104, 'Sucursal Internacional');

create table Nacional (
    Codigo integer not null,
    CiudadDestino character(50) not null,
    RFC character(13) not null,
    constraint pk_nacional primary key (Codigo),
    constraint fk_nac_paquete foreign key (Codigo)
        references Paquete (Codigo),
    constraint fk_nac_conductor foreign key (RFC)
        references Conductor (RFC)
);

insert into Nacional values (1,'Toluca','RFC000000001');
insert into Nacional values (2,'Puebla','RFC000000002');
insert into Nacional values (3,'Queretaro','RFC000000003');
insert into Nacional values (4,'Monterrey','RFC000000004');

create table RutaNacional (
    Codigo integer not null,
    Ruta character(20) not null,
    constraint pk_rutanacional primary key (Codigo, Ruta),
    constraint fk_ruta_nac foreign key (Codigo)
        references Nacional (Codigo)
);

insert into RutaNacional values (1,'Ruta 1');
insert into RutaNacional values (1,'Ruta 2');
insert into RutaNacional values (1,'Ruta 3');
insert into RutaNacional values (2,'Ruta 4');
insert into RutaNacional values (2,'Ruta 5');
insert into RutaNacional values (3,'Ruta 6');
insert into RutaNacional values (3,'Ruta 7');
insert into RutaNacional values (4,'Ruta 8');
insert into RutaNacional values (4,'Ruta 9');
insert into RutaNacional values (4,'Ruta 10');

create table Internacional (
    Codigo integer not null,
    Codigo_CLocal integer not null,
    LineaAerea character(50) not null,
    F_Entrega date not null,
    constraint pk_internacional primary key (Codigo),
    constraint fk_int_paquete foreign key (Codigo)
        references Paquete (Codigo),
    constraint fk_int_clocal foreign key (Codigo_CLocal)
        references C_Local (Codigo_CLocal)
);

insert into Internacional values (5,101,'Aeromexico Cargo','2026-04-10');
insert into Internacional values (6,102,'DHL Aviation','2026-04-11');
insert into Internacional values (7,103,'FedEx Express','2026-04-12');
insert into Internacional values (8,104,'UPS Airlines','2026-04-13');

select * from Paquete;
select * from Nacional;
select * from Internacional;
select * from RutaNacional;
select * from Conductor;
select * from ConductorRuta;
select * from C_Local;
select * from Camion;
select * from Conductor_Camion;




-- BORRAR TABLAS
drop table Conductor_Camion;
drop table ConductorRuta;
drop table RutaNacional;
drop table Internacional;
drop table Nacional;
drop table Camion;
drop table C_Local;
drop table Conductor;
drop table Paquete;