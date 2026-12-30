-- Titel: Wawi (klein)
-- Mebiskurs: 3.6 Übungsaugaben
-- Version: 1
-- Erstellt von: Rommel

-- ##################################
-- Teil A: Abfragen über eine Tabelle
-- ##################################

use wawiklein;

-- Aufgabe 1:
-- Verschaffen Sie sich nacheinander einen Überblick über die Tabellen Artikel und Kunden
-- Anzahl erwarteter Datensätze: 7 Artikel und 3 Kunden
-- SQL-Abfrage:


-- Aufgabe 2:
-- Zeigen Sie die Artikelbezeichnung, den Verkaufspreis und die Anzahl 
--  der vorrätigen Artikel über dem Mindestbestand, sortiert in absteigender Reihenfolge nach der dritten Spalte.
-- Anzahl erwarteter Datensätze: 7
-- SQL-Abfrage:


-- Aufgabe 3:
-- Geben Sie alle Informationen zu "Monitore" aus der entsprechenden Tabelle aus.
-- Anzahl erwarteter Datensätze: 2
-- SQL-Abfrage:


-- Aufgabe 4:
-- Zeigen Sie alle Informationen zu "Monitore" an, bei denen der Verkaufspreis weniger als 150 € beträgt.
-- Anzahl erwarteter Datensätze: 1
-- SQL-Abfrage:


-- Aufgabe 5:
-- Um jede Artikelgruppe zu analysieren, ermitteln Sie bitte den Minimal-, Maximal- und Durchschnittspreis.
-- Anzahl erwarteter Datensätze: 3
-- SQL-Abfrage:


-- Aufgabe 6:
-- Ausgehend von Aufgabe 5 sollen Sie nur die Artikelgruppen anzeigen, deren Durchschnittspreis über 100 € liegt.
-- Anzahl erwarteter Datensätze: 2
-- SQL-Abfrage:
HAVING AVG(A_VK) > 100; --Alternativ DurchschnittVK > 100;


-- Aufgabe 7:
-- Wie hoch ist der durchschnittliche Artikelpreis aller Artikel?
-- Anzahl erwarteter Datensätze: 1 (168.14)
-- SQL-Abfrage:


-- Aufgabe 8:
-- Zeigen Sie nur die Artikel an, deren Preis über dem Durchschnitt aller Artikel liegt (Siehe Aufgabe 7) . 
--  Sortieren Sie die Ergebnisse absteigend nach dem Verkaufspreis.
-- Anzahl erwarteter Datensätze: 2
-- SQL-Abfrage:


-- Aufgabe 9:
-- Wie viele unterschiedliche Artikel gibt es von der jeweiligen Artikelart?
-- Anzahl erwarteter Datensätze: 3
-- SQL-Abfrage:


-- Aufgabe 10 (Knifflige Aufgabe):
-- Es sollen von jedem Artikel nur die (mit Bez, Art und VK) angezeigt werden, deren Verkaufspreis 
--  über dem Durchschnitt der jeweiligen Artikelgruppe liegt.
-- Anzahl erwarteter Datensätze: 3
-- SQL-Abfrage:



-- ##################################
-- Teil B: Abfragen über mehrere Tabelle
-- ##################################

-- Aufgabe 11:
-- Zeigen Sie alle Spalten von Kunden an, die offene Bestellungen haben. 
--  Dabei können Kunden mehrfach erscheinen, wenn sie mehr als eine offene Bestellung haben.
-- Anzahl erwarteter Datensätze: 5
-- SQL-Abfrage:


-- Aufgabe 12:
-- Zeigen Sie die Felder aller Kunden und gegebenenfalls die Bestellungen an, sortiert nach den Namen der Kunden.
-- Anzahl erwarteter Datensätze: 5
-- SQL-Abfrage:


-- Aufgabe 13:
-- Zeigen Sie alle Informationen über "Laserdrucker" an und gegebenenfalls die zugehörigen Bestelldetails.
-- Anzahl erwarteter Datensätze: 2
-- SQL-Abfrage:


-- Aufgabe 14:
-- Zeigen Sie die Namen der Kunden an, die noch offene Bestellungen haben und geben Sie die Artikelnummer 
--  und die Bestellmenge an.
-- Anzahl erwarteter Datensätze: 7	
-- SQL-Abfrage:


-- Aufgabe 15:
-- Zeigen Sie alle Informationen zu Kunden an, die ein CD-ROM-Laufwerk über 80,- € bestellt haben. 
--  Sortieren Sie die Ergebnisse absteigend nach den Kundennamen.
-- Anzahl erwarteter Datensätze: 2
-- SQL-Abfrage:


-- Aufgabe 16:
-- Geben Sie die Namen, PLZ, Ort sowie die bestellte Artikelart und den Artikel-Verkaufspreis für Kunden aus, 
--  die im PLZ-Bereich zwischen 80000 und 89999 wohnen.
-- Anzahl erwarteter Datensätze: 6
-- SQL-Abfrage:


-- Aufgabe 17:
-- Für alle offenen Bestellungen listen Sie bitte die Kundennamen, die Artikelbezeichnung und die Artikelnummer 
--  der Artikel auf, deren Artikelbezeichnung mit "M" beginnen.
-- Anzahl erwarteter Datensätze: 3
-- SQL-Abfrage:
