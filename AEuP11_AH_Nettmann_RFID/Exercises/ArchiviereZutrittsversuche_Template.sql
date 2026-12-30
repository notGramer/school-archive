DELIMITER //

CREATE or Replace PROCEDURE ArchiviereZutrittsversuche()
BEGIN

    set transaction isolation level serializable;
    Start transaction;

    DECLARE speicherfrist INT DEFAULT 1;

    -- Daten die älter als die Speicherfrist sind, aus der produktiven Datenbank abfragen und ins Archiv einfügen
    INSERT INTO rfid_archiv.tblZutrittsversuche (ZutrittsversuchID, Zeitstempel, tblChips_ChipsID, Ergebnis, DB_User)
    SELECT ZutrittsversuchID, Zeitstempel, tblChips_ChipsID, Ergebnis, DB_User
    FROM rfidv5klein.tblZutrittsversuche
    WHERE Zeitstempel < NOW() - INTERVAL speicherfrist DAY;

    -- Überprüfen, ob die Archivierung erfolgreich war. Falls nicht dann Insert Rückgängig machen.
	-- Tipp: mit ROW_COUNT() kann man die Anzahl der Ergebnisse eines vorherigen Statements erfahren.

    -- Alte Zutrittsversuche in der produktiven Datenbank löschen
    DELETE FROM rfidv5klein.tblZutrittsversuche
    WHERE Zeitstempel < NOW() - INTERVAL speicherfrist DAY;

    -- Überprüfen, ob das Löschen erfolgreich war. Falls nicht dann Löschen Rückgängig machen.
	-- Tipp: mit ROW_COUNT() kann man die Anzahl der Ergebnisse eines vorherigen Statements erfahren.
   end transaction;
END//

DELIMITER ;

-- Aufruf der Prozedur
CALL ArchiviereZutrittsversuche();
SELECT * FROM rfidv5klein.tblZutrittsversuche
SELECT * FROM rfid_archiv.tblZutrittsversuche;