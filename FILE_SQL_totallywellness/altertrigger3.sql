/*ALTER TRIGGER 3, proviamo ad inserire un abbonamento con prezzo negativo*/
INSERT INTO Abbonamento (tipo, prezzo, data_inizio, data_fine)
VALUES ('Mensile', -10.00, '2025-01-01', '2025-01-31');
