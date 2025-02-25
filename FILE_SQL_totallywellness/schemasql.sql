CREATE DATABASE prova;
USE prova;

CREATE TABLE Abbonamento (
    id_abbonamento INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(20) CHECK (tipo IN ('Mensile', 'Semestrale', 'Annuale')),
    prezzo DECIMAL(8,2),
    data_inizio DATE,
    data_fine DATE
);


CREATE TABLE Istruttore (
    id_istruttore INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    specializzazione VARCHAR(100)
);



CREATE TABLE Corso (
    id_corso INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    orario TIME,
    giorni VARCHAR(20),
    numero_iscritti INT,
    id_istruttore INT,
    CONSTRAINT fk_istruttore_corso FOREIGN KEY (id_istruttore)
        REFERENCES Istruttore(id_istruttore)
);

CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    data_di_nascita DATE,
    id_abbonamento INT,
    id_istruttore INT,
    id_corso_attivo INT,
    CONSTRAINT fk_abbonamento FOREIGN KEY (id_abbonamento)
        REFERENCES Abbonamento(id_abbonamento),
    CONSTRAINT fk_istruttore_cliente FOREIGN KEY (id_istruttore)
        REFERENCES Istruttore(id_istruttore),
    CONSTRAINT fk_corso_attivo FOREIGN KEY (id_corso_attivo)
        REFERENCES Corso(id_corso)
);

CREATE TABLE Attrezzatura (
    id_attrezzatura INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipologia VARCHAR(50),
    disponibilità VARCHAR(20) CHECK (disponibilità IN ('Disponibile', 'Non Disponibile'))
);

CREATE TABLE Piano_di_Allenamento (
    id_piano INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_istruttore INT,
    data_inizio DATE,
    data_fine DATE,
    esercizi TEXT,
    tipo VARCHAR(20) CHECK (tipo IN ('Corsi', 'Sala Pesi')),
    CONSTRAINT fk_cliente_piano FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente),
    CONSTRAINT fk_istruttore_piano FOREIGN KEY (id_istruttore)
        REFERENCES Istruttore(id_istruttore)
);

CREATE TABLE Progressi (
    id_progressi INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    data DATE,
    tipo VARCHAR(20) CHECK (tipo IN ('Peso', 'Resistenza')),
    valore VARCHAR(20) CHECK (valore IN ('Positivo', 'Negativo')),
    CONSTRAINT fk_cliente_progressi FOREIGN KEY (id_cliente)
        REFERENCES Cliente(id_cliente)
);
