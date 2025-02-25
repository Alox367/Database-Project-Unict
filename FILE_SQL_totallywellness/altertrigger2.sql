/*ALTER TRIGGER 2*/
/*ESEMPIO 1: INSERIMENTO VALIDO (data_fine >= data_inizio)*/
INSERT INTO Piano_di_Allenamento (id_cliente, id_istruttore, data_inizio, data_fine, esercizi, tipo)
VALUES (1, 1, '2025-01-01', '2025-01-31', 'Esercizi di potenziamento', 'Sala Pesi');

/*ESEMPIO 2: INSERIMENTO NON VALIDO (data_fine < data_inizio)*/
INSERT INTO Piano_di_Allenamento (id_cliente, id_istruttore, data_inizio, data_fine, esercizi, tipo)
VALUES (1, 1, '2025-02-01', '2025-01-15', 'Circuito aerobico', 'Corsi');
