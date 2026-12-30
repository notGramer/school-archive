-- Titel: LS 3.5 Zugangskontrolle - Benutzer verwalten (DQL 3 Tabellen)
-- Mebiskurs: 3.5 Abfragen auf mehrere Tabellen
-- Version: 1
-- Erstellt von: Henning

-- ##################################
-- Abfragen über mehrere Tabelle
-- ##################################

-- Neben den Zutrittsversuchen und den RFID-Chips sollen 
-- nun auch (Chip-) Benutzer mit Ihren Namen verwaltet werden. 
-- Hierzu wurde eine neue Tabelle tblBenutzer eingerichtet.


-- ====================================================
-- Aufgabe 1 – Abfragen auf die Tabellen
-- tblZutrittsversuche, tblChips und tblBenutzer
-- ====================================================

USE `rfidv5klein`;

-- Aufgabe 1	
-- Geben Sie das Kreuzprodukt der drei Tabellen 
-- tblZutrittsversuche & tblChips & tblBenutzer aus.	
-- Erwartetes Ergebnis: 4067
SELECT * FROM tblZutrittsversuche,tblChips,tblBenutzer

;
-- Aufgabe 2	
-- Wem (BenutzerID) gehört die 
-- ChipSerienNr: 01104A3EE085 ?	
-- Anzahl erwarteter Datensätze: 1 (ID: 3)
SELECT BenutzerID From tblBenutzer
INNER JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
WHERE ChipSerienNr ="01104A3EE085"
;
-- Aufgabe 3	
-- Wem (Nachname und BenutzerID) --tblBenutzer
-- gehört die ChipSerienNr: 01104A3EE085 ?	--tblChips
-- Anzahl erwarteter Datensätze: 1 (Aydin, 3)
SELECT BenutzerID, Nachname From tblBenutzer
INNER JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
WHERE ChipSerienNr ="01104A3EE085"
;
-- Aufgabe 4	
-- Welche Seriennummer hat der Chip 
-- von Herr Nettmann ?	
-- Anzahl erwarteter Datensätze: 1 (S.Nr: 01104A1CAAED)
SELECT ChipSerienNr From tblBenutzer
INNER JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
Where Nachname ="Nettmann"
;
-- Aufgabe 5	
-- Wie oft hat Herr Maier Zutritt erhalten?	
-- Anzahl erwarteter Datensätze: 1 (24)
SELECT Count(*) From tblZutrittsversuche
INNER JOIN tblChips ON ChipsID = tblChips_ChipsID
INNER JOIN tblBenutzer ON BenutzerID = tblBenutzer_BenutzerID
Where Nachname = "Maier" AND Ergebnis = "Zutritt gestattet"
;
-- Aufgabe 6	
-- Geben Sie alle abgelehnten Benutzer (Nachname) 
-- und die Anzahl ihrer abgelehnten Zutrittsversuche, 
-- absteigend sortiert nach der Anzahl aus.	
-- Anzahl erwarteter Datensätze: 4 (erster: Tabor | 18)
Select Nachname, Count(Ergebnis) From tblZutrittsversuche
INNER JOIN tblChips ON ChipsID = tblChips_ChipsID
INNER JOIN tblBenutzer ON BenutzerID = tblBenutzer_BenutzerID
Where Ergebnis = "Zutritt abgelehnt"
GROUP BY Nachname Order BY Nachname DESC
;
-- Aufgabe 7	
-- Geben Sie nur die abgelehnten Benutzer (Nachname) 
-- und die Anzahl ihrer abgelehnten Zutrittsversuche aus, welche mehr als acht Mal abgelehnt wurden. 
-- Die Ergebnisse sollen absteigend sortiert erscheinen.	
-- Anzahl erwarteter Datensätze: 2 (18 | Tabor  10 | Gast  )
SELECT COUNT(*) AS Total, Nachname
FROM tblZutrittsversuche
INNER JOIN tblChips ON ChipsID = tblChips_ChipsID
INNER JOIN tblBenutzer ON BenutzerID = tblBenutzer_BenutzerID
WHERE Ergebnis = 'Zutritt abgelehnt'
GROUP BY Nachname
HAVING Total > 8
ORDER BY Nachname DESC;
;
-- Aufgabe 8	
-- Geben Sie ALLE Benutzer (Name) aus und zeigen Sie 
-- an, wer wie viele Zutrittsversuche (gestattet und 
-- abgelehnt, also insgesamt) verursacht hat. 
-- Die Ausgabe soll nach den Versuchen und Namen 
-- sortiert werden.	
-- Anzahl erwarteter Datensätze: 7 (erster 0 | Aydin … letzter 32 | Maier)
SELECT tblBenutzer.Nachname, COUNT(tblZutrittsversuche.ZutrittsversuchID) AS Total
FROM tblBenutzer
LEFT JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
LEFT JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
GROUP BY tblBenutzer.BenutzerID, tblBenutzer.Nachname
ORDER BY Total ASC, Nachname ASC;

-- mit Hilfe von ChatGPT


-- Aufgabe 9	
-- Geben Sie den jeweils letzten abgelehnten 
-- Zutrittsversuch für jeden Benutzer (Name), 
-- für den ein abgelehnter Zutrittsversuch existiert, 
-- aufsteigend sortiert nach Zeit aus.	
-- Anzahl erwarteter Datensätze: 4 (erster: 2017-11-22 09:17:23 | Tabor)
SELECT MAX(Zeitstempel), Nachname From tblBenutzer
INNER JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
INNER JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
WHERE Ergebnis = "Zutritt abgelehnt"
GROUP BY Nachname
ORDER BY MAX(Zeitstempel) ASC;


-- Aufgabe 10	Geben Sie aus wann ein abgelehnter 
-- Benutzer (Name) das erste und das letzte Mal 
-- abgelehnt wurde, aufsteigend sortiert nach Name.	
-- Anzahl erwarteter Datensätze: 4 (erster: 2017-11-22 09:18:26 | 2017-04-27 17:52:15 | Gast)
SELECT MAX(Zeitstempel) AS Maximal, MIN(Zeitstempel) AS Minimal, Nachname FROM tblBenutzer
INNER JOIN tblChips ON tblBenutzer.BenutzerID = tblChips.tblBenutzer_BenutzerID
INNER JOIN tblZutrittsversuche ON tblChips.ChipsID = tblZutrittsversuche.tblChips_ChipsID
GROUP BY Nachname
;

-- Aufgabe 11	Knifflige Aufgabe:
-- Geben Sie nur die abgelehnten Benutzer (Nachname) 
-- und die Anzahl ihrer abgelehnten Zutrittsversuche 
-- aus, welche über dem Durchschnitt aller abgelehnten 
-- Benutzer liegen. Die Ergebnisse sollen absteigend 
-- sortiert erscheinen.
-- (Tipp1: Schrittweise vorgehen, Tipp2:baut auf Aufgabe 7 auf)	
-- Anzahl erwarteter Datensätze: 1 (18 | Tabor)
;