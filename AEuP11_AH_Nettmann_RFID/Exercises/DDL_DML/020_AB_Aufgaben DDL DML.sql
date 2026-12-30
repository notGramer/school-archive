-- Titel: Zugangskontrolle – Tabellen erzeugen und Daten ändern (DDL/DML)
-- Mebiskurs: 3.3 DDL/DML
-- Version: 1 (Basiert auf Docx 4b)
-- Erstellt von: Rommel

-- ##################################
-- Wichtige Hinweise
-- ##################################
-- Neben den drei Tabellen Benutzer, Chips und Zutrittsversuche sollen nun auch die 
--   Kartenleser und spezielle Zugangsberechtigungen, welche an Zeitbereiche gebunden 
--   sind verwaltet werden. Hierzu müssen folgende Aufgaben anhand des SQL-Dumps 
--   rfidv5_klein.sql erledigt werden.
-- Beachten Sie:
--   - Ein erneuter Import von rfidv5_klein.sql löscht alle Ergebnisse.
--   - Halten Sie sich strickt an die Bezeichnungen (Groß/Kleinschreibung) aus dem logischen Modell!

-- ##################################
-- Teil 1: DDL
-- ##################################

--Aufgabe 1:
-- Legen Sie die Tabelle tblReader wie abgebildet an (ohne auto_increment!).
-- SQL-Statement:
CREATE TABLE tblReader
(ReaderID INT(11) PRIMARY KEY NOT NULL, 
Bezeichnung VARCHAR(30))
;
--Aufgabe 2:
-- Legen Sie die Tabelle tblBerechtigung wie abgebildet an (ohne auto_increment!).
-- SQL-Statement:
CREATE TABLE tblBerechtigung
(tblChips_ChipsID int(11) ,
tblReader_ReaderID int(11));

--Aufgabe 3:
-- Ergänzen Sie, falls noch nicht beim Anlegen berücksichtigt, die Referenzielle Integrität der 
--   Beziehungen der neu angelegten Tabellen.
-- SQL-Statement:


--Aufgabe 4:
-- Überprüfen Sie im „Designer“ in PHP-MyAdmin ob alle Attribute, Schlüssel und Beziehungen 
--   wie abgebildet eingerichtet wurden. (Designer siehe Mebiskurs)
-- SQL-Statement:


-- ##################################
-- Wichtige Hinweise 2
-- ##################################
-- Wenn alles korrekt (exakt wie im logischen Model oben abgebildet, auch die 
--   Groß/Kleinschreibung!) eingerichtet wurde, importieren Sie bitte die Datei 
--   rfidvX_Datensaetze.sql, damit Sie bereits Beispieldatensätze in Ihren Tabellen 
--   haben.

-- ##################################
-- Teil 2: DML
-- ##################################

--Aufgabe 5:
-- Fügen Sie einen neuen Mitarbeiter (bspw. Ihr Name) hinzu und überprüfen Sie die 
--   Einrichtung mit einer SQL Abfrage. 
-- SQL-Statement:


--Aufgabe 6:
-- Fügen Sie für diesen neuen Mitarbeiter einen neuen Chip (mit sinnvollen Daten) 
--   hinzu und überprüfen Sie die Einrichtung mit einer SQL Abfrage.
-- SQL-Statement:


--Aufgabe 7:
-- Fügen Sie einen neuen Kartenleser hinzu und testen Sie im Simulator, ob (erstmal) '
--   niemand an diesem Zugang erhält.
-- SQL-Statement:


--Aufgabe 8:
-- Fügen Sie nun eine neue Berechtigung für diesen Chip hinzu und testen Sie den Zugang '
--   im Simulator
-- SQL-Statement:


--Aufgabe 9:
-- Ändern Sie die Berechtigungen für Herrn Nettmann so ab, dass er nun an allen (auch an 
--   Ihrem neuen) Kartenlesern Zutritt erhält. (Testen Sie am Simulator)
-- SQL-Statement:


--Aufgabe 10:
-- Herr Tabor hat das Unternehmen verlassen, löschen Sie Ihn aus der Datenbank (Bedenken Sie, 
--   dass die Löschweitergabe deaktiviert ist. Sie müssen also sämtliche 
--   Abhängigkeiten von Herrn Tabor vorher löschen. Testen Sie am Simulator - 
--   Ab welchem Zeitpunkt war der Chip wirklich ohne Funktion?)
-- SQL-Statement:


--Aufgabe 11:
-- Frau Schmidt hat geheiratet. Ändern Sie Ihren Namen bitte in Schmidt-Huber und überprüfen 
--   Sie die Einrichtung mit einer SQL Abfrage.
-- SQL-Statement:


--Aufgabe 12:
-- Niemand außer Herr Nettmann soll Zugang zum Lager erhalten. Führen Sie alle nötigen 
--   Änderungen durch.
-- SQL-Statement:
-- Laut DB hat Nettmann ChipID 2 und Lager ReaderID 1



-- ##################################
-- Teil 2: Zusatzaufgaben
-- ##################################

--Aufgabe Z1:
-- Neben den drei Tabellen tblBenutzer, tblChips und tblZutrittsversuche sollen nun auch die 
--   Kartenleser an den Türen und die Zugangsberechtigungen verwaltet werden. Es soll 
--   nun festgehalten werden, mit welchem Chip wann an welcher Tür (reader!) ein Zutritt 
--   bzw. Zutrittsversuch erfolgte. 
--   Erweitern Sie das Datenbankmodell und dann die Datenbank.
-- SQL-Statement:


--Aufgabe Z2:
-- Es soll nun eine Zeitabhängigkeit eingebaut werden. 
--   Nicht immer sondern nur zu einer bestimmten Zeit soll ein Chip eine bestimmte Tür öffnen 
--   können (Montags bis Donnerstag von 7 - 15 Uhr, Freitags von 7-12 Uhr und Samstag und Sonntag nicht). 
--   Für einen Chip können beliebig viele Zeitbereiche hinzugefügt werden. 
--   Erweitern Sie zunächst das logische Datenbankmodel.
-- SQL-Statement:

