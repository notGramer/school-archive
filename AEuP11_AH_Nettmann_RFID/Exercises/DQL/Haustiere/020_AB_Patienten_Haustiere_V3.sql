-- Titel: Kunden Patienten Haustiere
-- Mebiskurs: 3.6 Übungsaugaben
-- Version: 3
-- Erstellt von: Rommel

use kundenpatienthaustier_2015;

-- ##################################
-- Teil A: Abfragen über eine Tabelle
-- ##################################


-- Aufgabe 1:
-- Geben Sie die Namen aller Indikationen aufsteigend sortiert aus.
-- Anzahl erwarteter Datensätze: 19
-- SQL-Abfrage:
SELECT NAME FROM indikationen
ORDER BY Name


-- Aufgabe 2:
-- Erstellen Sie eine Abfrage, die Ihnen alle mindestens 90 Jahre alten, weiblichen Patienten mit einem Wohnort beginnend mit dem Buchstaben „N“ ausgibt 
-- (Aufsteigend sortiert nach Alter)
-- Anzahl erwarteter Datensätze: 29 (Jean 90, Sophie 90 ...)
-- SQL-Abfrage:

SELECT Vorname, `Alter` as Age, Ort FROM patienten
where Geschlecht = "W" and Ort like "N%" and `Alter` >= 90
ORDER BY Age

-- Aufgabe 3:
-- Lassen Sie sich alle Angaben, über die in New York wohnenden Patienten anzeigen. Die Ausgabe soll nach Nachnamen sortiert ausgegeben werden.
-- Anzahl erwarteter Datensätze: 3 (Nr 2928, Nr 2775 und Nr. 2683)
-- SQL-Abfrage:

SELECT Nr From patienten
where Ort = "New York"
ORDER BY Nachname


-- ##################################
-- Teil B: Abfragen über mehrere Tabelle
-- ##################################

-- Aufgabe 4
-- Aufgabe 4a Variante mit Subquery:
-- Geben Sie den Vor- und Nachnamen aller Hundehalter aus. (Variante mit Subquery )
-- Anzahl erwarteter Datensätze: 3 (Franz, Steffi, Karl)
-- Wichtige Notiz: Ein Patient hat zwei Hunde!
-- 4a SQL-Abfrage - Variante mit Subquery:


SELECT Vorname, Nachname
FROM patienten
WHERE Nr IN (
  SELECT Nr_Patient
  FROM haustiere
  WHERE Art = "Hund"
);

-- 4a SQL-Abfrage - Variante mit Tabellenverknüpfung:

SELECT Vorname, Nachname
FROM patienten as P
Inner Join haustiere as H
on P.Nr = H.Nr_Patient
WHERE Art = "Hund"
Group BY P.Nr


-- Aufgabe 5:
-- Geben Sie den Vor- und Nachnamen aller Hundehalter aus. (Hundehalter mit >1 Hunden nur einmal)
-- Anzahl erwarteter Datensätze: 3 (Franz, Steffi, Karl)
-- SQL-Abfrage (Variante mit Join):
SELECT Vorname, Nachname
From patienten
Inner Join haustiere
on patienten.Nr = haustiere.Nr_Patient
WHERE Art = "Hund"
Group by Vorname, Nachname
having Count(haustiere.Nr) >= 1
Order By Nachname ASC


-- Aufgabe 6:
-- Geben Sie eine Übersicht aus, die den Nachnamen der Patien-ten und die Namen deren Krankheiten enthält. 
-- Sortieren Sie diese nach dem Namen der Indikation. (Variante mit Kreuzprodukt)
-- Anzahl erwarteter Datensätze: 17 (Einstein - Bluthochdruck, Höneß - Bluthochdruck, ...)
-- 6a: SQL-Abfrage mit Kreuzprodukt:

-- 6b: SQL-Abfrage mit Join:


-- Aufgabe 7:
-- Geben Sie das Durchschnittsal-ter der männlichen und weibli-chen Patienten in einer Tabelle aus.
-- Anzahl erwarteter Datensätze: 2 (M - 54,0469 und W - 53,0149)
-- SQL-Abfrage:


-- Aufgabe 8:
-- Zeigen Sie an, wie viele Halter es pro Tierart gibt?
-- Anzahl erwarteter Datensätze: 3 (Hund - 3, Katze - 2, Maus - 1)
-- SQL-Abfrage:

-- Variante
