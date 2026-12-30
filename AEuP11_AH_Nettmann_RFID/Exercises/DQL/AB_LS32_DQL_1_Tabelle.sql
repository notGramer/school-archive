/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

USE rfidv5klein;


-- Lösungen basierend auf V03
select "=== Lösungen für Nettmann LS 2.1 DQL 1 Tabelle V03 ===" as "";
-- Aufgabe 1
-- Geben Sie alle Zutrittsversuche aus.
-- Anzahl erwarteter Datensätze: 83
-- SQL-Abfrage:
SELECT * FROM tblZutrittsversuche;

-- Aufgabe 2
-- Geben Sie alle „Zutritt abgelehnt“-Versuche aus.
-- Anzahl erwarteter Datensätze: 43
-- SQL-Abfrage:
SELECT * FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt abgelehnt';

-- Aufgabe 3:
-- Geben Sie alle „Zutritt gestattet“-Versuche aufsteigend sortiert nach tblChips_ChipsID aus.
-- Anzahl erwarteter Datensätze: 40
-- SQL-Abfrage:
SELECT * FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt gestattet' ORDER BY tblChips_ChipsID;


-- Aufgabe 4:
-- Geben Sie Zeitstempel und tblChips_ChipsID der abgelehnten Zutritte absteigend sor-tiert nach Zeitstempel aus.
-- (Hinweis: Aufgrund der Systemzeit kann es zu Abweichungen beim Ergebnis um 1 Stunde kommen)
-- Anzahl erwarteter Datensätze: 43 (erster 2017-11-22 11:27:34 | 12)
-- SQL-Abfrage:
SELECT Zeitstempel FROM tblZutrittsversuche where Ergebnis = 'Zutritt abgelehnt' ORDER BY Zeitstempel DESC;

-- Aufgabe 5:
-- Welche tblChips_ChipsID wurden mindestens einmal abgelehnt?
-- Anzahl erwarteter Datensätze: 4 (3, 5, 12,15)
-- SQL-Abfrage:
SELECT * FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt abgelehnt' GROUP BY tblChips_ChipsID;

-- Aufgabe 5 Alternative Lösungsmöglichkeit?:
Select DISTINCT(tblChips_ChipsID) FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt abgelehnt'

-- Aufgabe 6:
-- Welchen tblChips_ChipsIDs wurde mindestens einmal Zutritt gestattet (sortiert nach tblChips_ChipsID)?
-- Anzahl erwarteter Datensätze: 3 (3, 5, 12)
-- SQL-Abfrage:
SELECT tblChips_ChipsID FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt gestattet';

-- Aufgabe 7:
-- Wie oft wurde am 22.November 2017 Zutritt gestattet?
-- Anzahl erwarteter Datensätze: 1 (9)
-- SQL-Abfrage:
SELECT COUNT(*) FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt gestattet' AND Zeitstempel LIKE '2017-11-22%';

-- Aufgabe 8:
-- Geben Sie alle abgelehnten Zutritte aus, deren tblChips_ChipsID mit „1“ beginnt.
-- Anzahl erwarteter Datensätze: 18
-- SQL-Abfrage:
SELECT tblChips_ChipsID FROM tblZutrittsversuche WHERE tblChips_ChipsID LIKE '1%' AND Ergebnis = 'Zutritt abgelehnt';

-- Aufgabe 9:
-- Geben Sie für jede tblChips_ChipsID die Anzahl der erfolgreichen Zutritte aus.
-- Anzahl erwarteter Datensätze: 3 (3,5 / 5,11 / 12,24)
-- SQL-Abfrage:
SELECT tblChips_ChipsID, COUNT(*) FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt gestattet'
GROUP BY tblChips_ChipsID
;

-- Aufgabe 10:
-- Geben Sie jede tblChips_ChipsID aus, welche mehr als 10 erfolgreiche Zutritte gespei-chert haben.
-- Anzahl erwarteter Datensätze: 2 (5,11 / 12,24)
-- SQL-Abfrage:
SELECT tblChips_ChipsID, COUNT(*) AS NUM FROM tblZutrittsversuche WHERE Ergebnis = 'Zutritt gestattet'
GROUP BY tblChips_ChipsID
HAVING COUNT(*) > 10;
;

-- Aufgabe 11:
-- Geben Sie die Summe aller tblChips_ChipsID aller Zutrittsversuche aus. (ja wirklich die Summe)
-- Ergebnis: 715
-- SQL-Abfrage:
SELECT tblChips_ChipsID, SUM(tblChips_ChipsID) AS Nummer FROM tblZutrittsversuche
;

-- Aufgabe 12:
-- Welche Chips haben immer nur die Rückmeldung „Zutritt abgelehnt“ bekommen?
-- Anzahl erwarteter Datensätze: 
-- SQL-Abfrage: 1 (15)
SELECT tblChips_ChipsID
FROM tblZutrittsversuche
GROUP BY tblChips_ChipsID
HAVING COUNT(CASE WHEN Ergebnis != 'Zutritt abgelehnt' THEN 1 END) = 0;

-- Aufagbe 12 Alternative
SELECT tblChips_ChipsID FROM tblZutrittsversuche 
WHERE Ergebnis = 'Zutritt abgelehnt'
 AND tblChips_ChipsID NOT IN
    (SELECT tblChips_ChipsID
    FROM tblZutrittsversuche
    WHERE Ergebnis != 'Zutritt abgelehnt')
GROUP BY tblChips_ChipsID;

-- Aufgabe 13:
-- Knifflige Aufgabe:
-- Für jeden Chip das Ergebnis seines ersten Zutrittsversuchs (sortiert nach Chipnummer und ohne Ausgabe des Zeitstempels)
-- Anzahl erwarteter Datensätze: 4 (/3,abgelehnt/5,abgelehnt/12,gestattet/15,abgelehnt)
-- SQL-Abfrage:
SELECT tblChips_ChipsID, Ergebnis
FROM tblZutrittsversuche
WHERE (tblChips_ChipsID, Zeitstempel) IN
    (SELECT tblChips_ChipsID, min(Zeitstempel) 
    FROM tblZutrittsversuche
    GROUP BY tblChips_ChipsID)
ORDER BY tblChips_ChipsID;