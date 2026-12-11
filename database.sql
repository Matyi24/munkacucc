Create Database database;

Create table users (
    id int AUTO_INCREMENT primary key,
    jelszo varchar(120) not null unique, 
    email varchar(120) not null,
    nev varchar(200) not null,
    szerep enum('Rendszergazda','Leltaros') DEFAULT 'Leltaros',
    aktiv_alkalmazott BIT not null, DEFAULT '1' 
);

Create table helyszinek (
    raktar_id AUTO_INCREMENT int primary key,
    cim varchar(200) not null, 
    raktar_nev varchar(180) not null, 
    elvart_eszkoz_szam int not null,
    polcok_szama int not null, 
);

Create table eszkozok (
    eszkoz_id int primary key,
    nev varchar (150) unique, not null,
    eszkoz_szam int not null, --lehet nulla is asszem mert ha nincs és rendelni kell talán...?
);

Create table eszkoz_es_hely_kapcsolo_tabla (
    foreign key (eszkoz_id), --fk
    foreign key (raktar_id), --fk
);

Create table eszkoz_mozgas (
    athelyezes_id  int primary key,
    foreign key (eszkoz_id) int,
    foreign key (raktar_id) int,
    alapot enum('Áthelyezett', 'Vissza vitt', 'Kölcsön kért') DEFAULT 'Áthelyezett'
    athelyezes_ido CURRENT_TIMESTAMP(),
);