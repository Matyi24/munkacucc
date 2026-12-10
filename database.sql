Create Database adat,

Create table users (
    id int primary key,
    jelszo varchar(120) not null, required,
    email varchar(120) not null, required,
    nev varchar(200) not null, required,
    szerep enum("Rendszergazda","Leltaros" DEFAULT "Leltaros")
)

Create table helyszinek (
    raktar_id int primary key,
    cim varchar(200) not null, required,
    raktar_nev varchar(180) required, 
    elvart_eszkoz_szam int required, --lehet nulla is asszem mert ha nincs és rendelni kell talán...
)
Create table polcok(
    foreign key
)

Create table eszkozok (
    eszkoz_id int primary key,
    nev varchar (150) unique, not null, required,
    eszkoz_szam int required, 
)

Create table eszkoz_es_hely_kapcsolo_tabla (
    eszkoz_id, --fk
    raktar_id, --fk
)
Create table eszkoz_mozgas (
    athelyezes_id  int primary key,
    eszkoz_id int  foreign key,
    raktar_id int  foreign key,
    athelyezes_ido CURRENT_TIMESTAMP(),
)
Create table eszkoz_mozgas_raktaron_belul (
    athelyezes_id  int primary key,
    eszkoz_id int  foreign key, --fk
    polc_id int  foreign key, --fk 
    athelyezes_ido CURRENT_TIMESTAMP(),
)
Create table (
    
)
