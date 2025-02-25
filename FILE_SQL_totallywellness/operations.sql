/* 1. Registrare un nuovo cliente con abbonamento */

INSERT INTO Cliente (nome, cognome, data_di_nascita, id_abbonamento, id_istruttore, id_corso_attivo)
VALUES ('Mario', 'Rossi', '1995-04-15', 1, 1, 1);

/* 2. Assegnare un istruttore a un cliente */
UPDATE Cliente
SET id_istruttore = 2
WHERE id_cliente = 1;

/* 3. Inserire un nuovo corso e assegnare ad esso un istruttore */
INSERT INTO Corso (nome, orario, giorni, numero_iscritti, id_istruttore)
VALUES ('Zumba', '17:00:00', 'Lun, Mer, Ven', 0, 1);

/* 4. Monitorare i progressi dei clienti */
SELECT * FROM Progressi
WHERE id_cliente = 1
ORDER BY data;

/* 5. Controllare la disponibilità delle attrezzature */
SELECT * FROM Attrezzatura
WHERE disponibilità = 'Disponibile';

/* 6. Modificare o cancellare un abbonamento */
UPDATE Abbonamento
SET tipo = 'Semestrale', prezzo = 210.00, data_inizio = '2025-01-01', data_fine = '2025-06-30'
WHERE id_abbonamento = 1;

/* 7. Visualizzare la scheda di allenamento di un cliente */
SELECT * FROM Piano_di_Allenamento
WHERE id_cliente = 1;

/* 8. Generare un report sui progressi di un cliente */
SELECT id_cliente, tipo, COUNT(*) AS num_progressi, MIN(data) AS prima_data, MAX(data) AS ultima_data
FROM Progressi
WHERE id_cliente = 1
GROUP BY id_cliente, tipo;

/* 9. Modificare il piano di allenamento di un cliente */
UPDATE Piano_di_Allenamento
SET esercizi = 'Circuito aggiornato e stretching', data_fine = '2025-04-01'
WHERE id_cliente = 1 AND id_piano = 1;

/* 10. Visualizzare tutti i clienti iscritti a un corso specifico */
SELECT * FROM Cliente
WHERE id_corso_attivo = 1;

/* 11. Controllare la validità dell’abbonamento corrente */
SELECT c.id_cliente, a.tipo, a.data_inizio, a.data_fine
FROM Cliente c
JOIN Abbonamento a ON c.id_abbonamento = a.id_abbonamento
WHERE c.id_cliente = 1
  AND CURDATE() BETWEEN a.data_inizio AND a.data_fine;

/* 12. Trovare i corsi più frequentati e meno frequentati */

/*corso piu frequentato */
SELECT * FROM Corso
ORDER BY numero_iscritti DESC
LIMIT 1;

/*corso meno frequentato */
SELECT * FROM Corso
ORDER BY numero_iscritti ASC
LIMIT 1;
