USE `rfidv5klein`;


-- Aufgabe 1:
-- Geben Sie das Kreuzprodukt der beiden Tabellen tblZutrittsversuche & tblChips aus.
-- Anzahl erwarteter Datensätze: 581
-- SQL-Abfrage:
Select * FROM tblZutrittsversuche, tblChips
;

-- Aufgabe 2:
-- Geben Sie die ChipSerienNr der Chips aus, bei denen diese mit 011 beginnt.
-- Anzahl erwarteter Datensätze: 6
-- SQL-Abfrage:
Select * From tblChips
WHERE ChipSerienNr Like '011%'
;

-- Aufgabe 3:
-- Geben Sie die ZutrittsversuchIDs und die entsprechenden ChipSerienNr aus (mit WHERE)
-- Anzahl erwarteter Datensätze: 83
-- SQL-Abfrage:
SELECT ZutrittsversuchID, ChipSerienNr FROM tblZutrittsversuche as ZV , tblChips
WHERE ZV.tblChips_ChipsID = tblChips.ChipsID
;

-- SELECT * fROM tblZutrittsversuche

-- Aufgabe 4:
-- Geben Sie die ZutrittsversuchIDs und die entsprechenden ChipSerienNr aus (mit JOIN)
-- Anzahl erwarteter Datensätze: 83
-- SQL-Abfrage:
SELECT ZutrittsversuchID, ChipSerienNr FROM tblZutrittsversuche as ZV
JOIN tblChips ON ZV.tblChips_ChipsID = tblChips.ChipsID
;

-- Aufgabe 5:
-- Welche tblBenutzer_BenutzerID hat den Zutrittsversuch 2300 durchgeführt?
-- Anzahl erwarteter Datensätze: 1 (tblBenutzer_BenutzerID  2)
-- SQL-Abfrage:
SELECT BenutzerID FROM tblBenutzer
INNER JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
INNER JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
WHERE ZutrittsversuchID = 2300;

;
-- Aufgabe 6:
-- Geben Sie alle Zeiten aus, zu denen tblBenutzer_BenutzerID 5 keinen Zugriff erhalten hat 
--   absteigend sortiert. (Hinweis: Stunde kann um +-1 abweichen)
-- Anzahl erwarteter Datensätze: 8 (erster Datensatz: 2017-11-22 11:27:34)
-- SQL-Abfrage:
Select Zeitstempel, tblBenutzer_BenutzerID, Ergebnis
FROM tblZutrittsversuche
JOIN tblChips on tblZutrittsversuche.tblChips_ChipsID = tblChips.ChipsID
WHERE tblBenutzer_BenutzerID = 5 AND Ergebnis = "Zutritt abgelehnt"
ORDER BY Zeitstempel DESC
;
-- Aufgabe 7:
-- Geben Sie die ZutrittsversuchIDs und die entsprechenden ChipSerienNrn aus, 
--   welche am 20.11.2017 Zutritt erhalten haben.
-- Anzahl erwarteter Datensätze: 1 (2334 / 01104A6DBF89)
-- SQL-Abfrage:
SELECT ZutrittsversuchID, ChipSerienNr FROM tblZutrittsversuche
INNER JOIN tblChips ON tblZutrittsversuche.tblChips_ChipsID = tblChips.ChipsID
INNEr JOIN tblBenutzer ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
WHERE Zeitstempel LIKE '2017-11-20%' AND Ergebnis = 'Zutritt gestattet';

;
-- Aufgabe 8:
-- Geben Sie aus, wie oft ein „abgelehnter“ Nutzer (tblBenutzer_BenutzerID ) bereits abgelehnt wurde.
-- Anzahl erwarteter Datensätze: 4
--   +------------------------+-----------+
--   | tblBenutzer_BenutzerID | Abgelehnt |
--   +------------------------+-----------+
--   |                      2 |         7 |
--   |                      4 |        18 |
--   |                      5 |         8 |
--   |                      7 |        10 |
--   +------------------------+-----------+
-- SQL-Abfrage:
SELECT tblBenutzer_BenutzerID, COUNT(ZutrittsversuchID) AS Abgelehnt 
FROM tblZutrittsversuche
JOIN tblChips ON tblZutrittsversuche.tblChips_ChipsID = tblChips.ChipsID
WHERE Ergebnis = 'Zutritt abgelehnt'
GROUP BY tblBenutzer_BenutzerID;


-- Aufgabe 9:
-- Wie viele Zutrittsversuche pro Nutzer (tblBenutzer_BenutzerID) sind vorhanden? 
--     (auch die Nutzer sollen aufgelistet werden, die noch keinen Zutrittsversuch unternommen haben)
-- Anzahl erwarteter Datensätze: 7
--   +------------------------+--------+
--   | tblBenutzer_BenutzerID | Anzahl |
--   +------------------------+--------+
--   |                      1 |      0 |
--   |                      2 |     12 |
--   |                      3 |      0 |
--   |                      4 |     29 |
--   |                      5 |     32 |
--   |                      6 |      0 |
--   |                      7 |     10 |
--   +------------------------+--------+
-- SQL-Abfrage:
SELECT tblBenutzer_BenutzerID, COUNT(ZutrittsversuchID) AS Anzahl
FROM tblBenutzer
LEFT JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
LEFT JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
GROUP BY tblBenutzer_BenutzerID;

-- Aufgabe 10:
-- Formulieren Sie Aufgabe 9 mit Hilfe eines RIGHT JOINS, wenn dort einen LEFT JOIN verwendet wurde oder umgekehrt.
-- Anzahl erwarteter Datensätze: siehe vorherige Aufgabe
-- SQL-Abfrage:
SELECT tblBenutzer_BenutzerID, COUNT(ZutrittsversuchID) AS Anzahl
FROM tblBenutzer
RIGHT JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
RIGHT JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
GROUP BY tblBenutzer_BenutzerID;

-- Aufgabe 11:
-- Erweitern Sie die Abfrage aus 9 so, dass nur noch die Anzahl der abgelehnten Versuche angezeigt wird.
-- Anzahl erwarteter Datensätze: 7
--   +------------------------+--------+
--   | tblBenutzer_BenutzerID | Anzahl |
--   +------------------------+--------+
--   |                      1 |      0 |
--   |                      2 |      7 |
--   |                      3 |      0 |
--   |                      4 |     18 |
--   |                      5 |      8 |
--   |                      6 |      0 |
--   |                      7 |     10 |
--   +------------------------+--------+
-- SQL-Abfrage:
FROM tblBenutzer
LEFT JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
LEFT JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
GROUP BY tblBenutzer.BenutzerID
HAVING COUNT(CASE WHEN Ergebnis = 'Zutritt abgelehnt' THEN ZutrittsversuchID ELSE NULL END) >= 0;