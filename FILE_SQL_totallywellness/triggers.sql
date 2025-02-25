/*il campo numero_iscritti nella tabella Corso verrà incrementato di 1 automaticamente ogni volta che si iscrive un Cliente*/
DELIMITER //
CREATE TRIGGER trg_incrementa_iscritti AFTER INSERT ON Cliente
FOR EACH ROW
BEGIN
    UPDATE Corso
    SET numero_iscritti = numero_iscritti + 1
    WHERE id_corso = NEW.id_corso_attivo;
END;
//
DELIMITER ;

/* impedisce l’inserimento di un Piano di Allenamento in cui la data di fine sia antecedente alla data di inizio.*/
DELIMITER //
CREATE TRIGGER trg_valida_date_piano
BEFORE INSERT ON Piano_di_Allenamento
FOR EACH ROW
BEGIN
    -- Verifichiamo che la data di fine non sia prima della data di inizio
    IF NEW.data_fine < NEW.data_inizio THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Errore: la data di fine deve essere successiva o uguale alla data di inizio.';
    END IF;
END//
DELIMITER ;


/* impedisce l'inserimento di un abbonamento con un prezzo negativo o uguale a 0*/
DELIMITER //
CREATE TRIGGER trg_check_abbonamento_prezzo
BEFORE INSERT ON Abbonamento
FOR EACH ROW
BEGIN
    -- Verifica che il prezzo non sia negativo o zero
    IF NEW.prezzo <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Errore: prezzo dell\'abbonamento deve essere maggiore di zero.';
    END IF;
END;
//
DELIMITER ;


