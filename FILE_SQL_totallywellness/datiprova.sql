INSERT INTO Istruttore (nome, cognome, specializzazione)
VALUES ('Alessio', 'Virgillito', 'Bodybuilding'),
       ('Francesco', 'Lito', 'Pilates'),
       ('Giulia', 'Privitera', 'CrossFit');

INSERT INTO Abbonamento (tipo, prezzo, data_inizio, data_fine)
VALUES ('Mensile', 40.00, '2025-01-01', '2025-01-31'),
       ('Annuale', 380.00, '2025-01-01', '2025-12-31'),
       ('Semestrale', 210.00, '2025-01-01', '2025-06-30');

INSERT INTO Corso (nome, orario, giorni, numero_iscritti, id_istruttore)
VALUES ('Sala Pesi', '8:00:00', 'Lun, Mar, Mer, Gio, Ven, Sab', 0, 1),
       ('Pilates', '18:00:00', 'Mar, Gio', 0, 2),
       ('CrossFit', '16:30:00', 'Lun, Mer, Ven', 0, 3);

INSERT INTO Cliente (nome, cognome, data_di_nascita, id_abbonamento, id_istruttore, id_corso_attivo)
VALUES ('Claudio', 'Leonardi', '2005-03-24', 1, 1, 1),
       ('Florinda', 'Spalletta', '1976-02-22', 2, 2, 2),
       ('Lorenzo', 'Cavallaro', '2004-07-30', 3, 3, 3);

INSERT INTO Attrezzatura (nome, tipologia, disponibilità)
VALUES ('Manubrio', 'Pesi', 'Disponibile'),
       ('Elastici', 'Cardio', 'Non Disponibile'),
       ('Kettlebell', 'Forza', 'Disponibile');

INSERT INTO Piano_di_Allenamento (id_cliente, id_istruttore, data_inizio, data_fine, esercizi, tipo)
VALUES (1, 1, '2024-12-28', '2025-03-01', 'Esercizi sala pesi', 'Sala Pesi'),(2, 2, '2025-01-01', '2025-02-01', 'Circuito di allenamento e stretching', 'Corsi'),
(3, 3, '2025-01-15', '2025-04-15', 'Allenamento CrossFit', 'Corsi');

INSERT INTO Progressi (id_cliente, data, tipo, valore)
VALUES (1, '2025-01-03', 'Peso', 'Positivo'),
       (2, '2025-01-08', 'Resistenza', 'Positivo'),
       (3, '2025-02-01', 'Peso', 'Positivo'),
       (1, '2025-01-15', 'Peso', 'Positivo');

