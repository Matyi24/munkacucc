Create Database adatbazis;
Use adatbazis;

Create table users (
    id int AUTO_INCREMENT primary key,
    jelszo varchar(120) not null, 
    email varchar(120) not null unique,
    nev varchar(200) not null,
    szerep enum('Rendszergazda','Leltaros') DEFAULT 'Leltaros', 
);

Create table helyszinek (
    raktar_id AUTO_INCREMENT int primary key,
    cim varchar(200) not null, 
    raktar_nev varchar(180) not null, 
    polcok_szama int AUTO_INCREMENT not null unique, 
);

Create table kategoriak(
    id int primary key,
    nev varchar(150),
    szulo_id int REFERENCES kategoria(id) --stackoverflown láttam self reference
);

leltarozas(
    id int AUTO_INCREMENT primary key;
    
);

Create table eszkozok (
    eszkoz_id int AUTO_INCREMENT primary key,
    leltari_szam varchar(150) not null unique, 
    nev varchar (150) unique not null,
    eszkoz_szam int not null, --hány darab van 1 adott tárgybol
    kategoria_id int not null REFERENCES kategoriak(id)
    allapot enum('raktaron','selejtezve','kiadva') DEFAULT 'raktaron',
    jelenlegi_hely int REFERENCES 
    kiado_id int REFERENCES
);


Create table eszkoz_mozgas (
    athelyezes_id  int primary key,
    REFERENCES (eszkoz_id) int,
    REFERENCES (raktar_id) int,
    athelyezes_uj_hely REFERENCES uj_raktar_id(id)
    alapot enum('Áthelyezett', 'Vissza vitt', 'Kölcsön kért') DEFAULT 'Áthelyezett'
    athelyezes_ido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
);