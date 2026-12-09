Create Database adat;

Create table users{
    id int primary key;
    jelszo varchar(120) not null, required;
    email varchar(120) not null, required;
    vezetek_nev varchar(200) not null, required;
    kereszt_nev varchar(200) not null, required;
    szerep enum("Rendszergazda","Leltaros" DEFAULT "Leltaros")
}
Create table helyszinek{
    raktar_id int primary key;
    cim varchar(200) not null, required;
}
Create table eszkozok{
    eszkoz_id int primary key;
    nev varchar (150) unique, not null, required;
    eszkoz_szam int required;
}
Create table eszkoz_es_hely_kapcsolo_tabla{
    eszkoz_id int foreign key;
    raktar_id int foreign key;
}