-- Titel: nettmann@localhost 
-- Mebiskurs: 3.7 DCL
-- Version: 4
-- Erstellt von: Rommel


--Aufgabe 1:
-- Legen Sie drei Benutzer an und vergeben Sie die Passwörter wie in der Tabelle angegeben. 
--   Setzen Sie anschließend die Rechte für jeden einzelnen Benutzer. 
--   Die jeweiligen Rechte beziehen sich auf die Tabelle tblBenutzer.
--  

--   | Benutzername	| Passwort	    | Rechte                                            |
--   |--------------------------------------------------------------------------------- |
--   | nettmann@localhost	| ichwillrein	| Löschrechte (delete)                      |
--   | gast@localhost	    | pw	        | Abfrage (select)                          |
--   | walter@localhost	    | 666666	    | Einfüge- und Abfrage-rechte (insert, select)  |
--   ------------------------------------------------------------------------------------
-- SQL-Abfrage:

CREATE USER nettmann@localhost IDENTIFIED BY 'ichwillrein';
CREATE USER gast@localhost IDENTIFIED BY 'pw'; 
CREATE USER walter@localhost IDENTIFIED BY '666666';




-- Aufgabe 2:
--  Testen Sie immer die Rechte nach den Änderungen.
--  Ändern Sie die Zugriffsrechte der Benutzer wie folgt ab und testen Sie anschließend die Rechte der Benutzer mit „SHOW GRANTS FOR …;“.
--  a)	<nettmann@localhost> bekommt alle Rechte zugewiesen
--  SQL-Abfrage:


--  a)	<nettmann@localhost> bekommt alle Rechte zugewiesen
--  SQL-Abfrage:


--  b)	<walter@localhost> darf nun in allen Tabellen einfügen und löschen
--  SQL-Abfrage:


-- c)	<gast@localhost> werden alle Rechte entzogen
--  SQL-Abfrage:

-- Aufgabe 3:
-- Mit welchem Befehl können dem Benutzer <gast@localhost> das Recht zu Abfragen auf alle Tabellen in der Datenbank zugewiesen werden? 
--  SQL-Abfrage:
