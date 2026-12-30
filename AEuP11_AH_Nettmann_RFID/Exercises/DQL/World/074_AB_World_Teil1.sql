-- Titel: World
-- Mebiskurs: 3.6 Übungsaugaben
-- Version: 1
-- Erstellt von: Rommel

-- ##################################
-- Teil 1: Abfragen über eine Tabelle
-- ##################################



-- Aufgabe 1:
-- Wie viele Länder Europas sind in der DB vorhanden? 
-- Anzahl erwarteter Datensätze: 1 (Wert: 46)
-- SQL-Abfrage:

select COUNT(name) from country
Where Continent = "Europe"


-- Aufgabe 2:
-- Listen Sie die in der DB vorhandenen Namen der Kontinente ohne Mehrfachnennungen auf!
-- Anzahl erwarteter Datensätze: 7
-- SQL-Abfrage:
select distinct Continent from country



-- Aufgabe 3:
-- Wie viele Kontinente sind in der DB vorhanden? (Wert 7)
-- Anzahl erwarteter Datensätze: 1  (Wert 7)
-- SQL-Abfrage:
Select COUNT(DISTINCT(Continent))
From country


-- Aufgabe 4:
-- Listen Sie die Kontinente und die Fläche des jeweils größten Landes.
-- Anzahl erwarteter Datensätze: 7
-- SQL-Abfrage:
select Continent, SurfaceArea from country
Group by Continent
ORDER BY SurfaceArea


-- Aufgabe 5:
-- Listen Sie die Länder Europas mit ihren Namen und ihrer Größe auf - absteigend sortiert nach ihrer Größe!
-- Anzahl erwarteter Datensätze: 46
-- SQL-Abfrage:
select name, SurfaceArea from country
where Continent = "Europe"
ORDER BY SurfaceArea DESC


-- Aufgabe 6:
-- Listen Sie die Länder mit ihren Kontinenten und mit der Ländergröße, nach der Länderflächengröße sortiert, auf!
-- Anzahl erwarteter Datensätze: 239
-- SQL-Abfrage:
select Name, Continent, SurfaceArea from country
Order BY SurfaceArea

-- Aufgabe 7:
-- Listen Sie die Länder mit fehlendem oder ungültigem Unabhängigkeitsjahr auf! (0 und kleiner)
-- Anzahl erwarteter Datensätze: 50
-- SQL-Abfrage:
select Name, IndepYear from country
where IndepYear is NULL or IndepYear <= 0

-- Aufgabe 8:
-- Geben Sie den Ländernamen, den Kontinent und die Oberfläche des jeweilig größten Landes der einzelnen Kontinente aus.
-- Anzahl erwarteter Datensätze: 7
-- SQL-Abfrage:

select name, Continent, max(SurfaceArea) from country
Group BY Continent

-- Aufgabe 9:
-- Welche Länder besitzen die Staatsform ‚Overseas Department of France‘
-- Anzahl erwarteter Datensätze: 4
-- SQL-Abfrage:

Select Name FROM country
Where GovernmentForm = "Overseas Department of France"

-- Aufgabe 10:
-- Geben Sie die drei Länder mit der größten Lebenserwartung aus!
-- Anzahl erwarteter Datensätze: 3
-- SQL-Abfrage:
Select name, max(LifeExpectancy) from country
group BY name
order by max(LifeExpectancy) desc
Limit 3

-- Aufgabe 11:
-- Welcher Kontinent besitzt die größte durchschnittliche Lebenserwartung und wie hoch ist diese Lebenserwartung?
-- Anzahl erwarteter Datensätze: 1
-- SQL-Abfrage:
select name, avg(LifeExpectancy) as DLE from country
GROUP BY Continent
order by DLE DESC
limit 1

-- Aufgabe 12:
-- Geben Sie die Anzahl der in einem Kontinent vorhandenen Länder an, deren Lebenserwartung oberhalb von 75 Jahren liegt.
-- Anzahl erwarteter Datensätze: 6
-- SQL-Abfrage:
select name, Continent, LifeExpectancy from country
where LifeExpectancy >= 75
GROUP BY Continent
order by LifeExpectancy DESC
