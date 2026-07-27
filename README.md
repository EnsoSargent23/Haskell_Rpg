
# ⚔️ Haskell RPG – Basis Rollenspielsystem


## PROJEKTBESCHREIBUNG
---
Dieses Projekt ist ein einfaches textbasiertes RPG-System, das in Haskell entwickelt wurde.

Ziel des Projekts ist es, die Grundlagen der funktionalen Programmierung anhand eines kleinen Rollenspiels umzusetzen.

Das Spiel besitzt zwei Charaktere, die rundenbasiert gegeneinander kämpfen.

Jeder Charakter verfügt über:

- einen Beruf (Klasse)
- eigene Attribute
- Fähigkeiten
- Lebenspunkte
- Manapunkte
- mögliche Cooldowns für Fähigkeiten


Das Projekt wurde modular aufgebaut, um eine klare Trennung zwischen folgenden Bereichen zu erreichen:

- Datenmodell
- Spiellogik
- Darstellung
- Programmsteuerung



## PROJEKTSTRUKTUR
---

Rpg

|
├── Types.hs
├── Logic.hs
├── Render.hs
└── Main.hs



## MODULE
---

### Types.hs

Types.hs enthält alle Datenstrukturen des Spiels.

Dieses Modul beschreibt die Bestandteile der Spielwelt:

- Charaktere
- Klassen
- Attribute
- Fähigkeiten
- Kosten
- Cooldowns


Es beinhaltet keine Spielregeln oder Berechnungen.

Die Aufgabe dieses Moduls ist ausschließlich die Modellierung der Daten.


--------------------------------------------------


### Logic.hs


Logic.hs enthält die komplette Spiellogik.

Hier befinden sich Funktionen für:

- Charaktererstellung
- Startwerte
- Fähigkeiten
- Schadensberechnung
- Angriffe
- Spielende-Erkennung


Die Funktionen verändern keine vorhandenen Daten.

Stattdessen werden neue Zustände erzeugt.

Dies entspricht dem Prinzip der funktionalen Programmierung in Haskell.




### Render.hs

Render.hs ist für die Darstellung zuständig.

Das Modul zeigt:

- aktuelle Runde
- aktiven Spieler
- Charakterinformationen
- Lebenspunkte


Die Ausgabe ist vollständig von der Spiellogik getrennt.


### Main.hs

Main.hs ist der Einstiegspunkt des Programms.

Aufgaben:

1. Spieler erstellen
2. Spiel initialisieren
3. Spielschleife starten
4. Benutzereingaben verarbeiten




## ARCHITEKTUR
---

Das Projekt folgt einer einfachen Trennung von Daten, Logik und Darstellung.


              Main.hs
                 |
                 |
        -----------------
        |               |
     Logic.hs      Render.hs
        |
        |
    Types.hs



## DATENMODELL
---


### GameState

Der komplette Zustand eines Kampfes wird in GameState gespeichert.


Enthaltene Daten:

- p1      = erster Spieler
- p2      = zweiter Spieler
- runde   = aktuelle Runde
- turn    = Spieler am Zug


Beispiel:

Runde: 2
Spieler 1 ist am Zug



### CHARAKTERMODELL


Ein Charakter besitzt folgende Eigenschaften:

- Name
- Beruf
- Level
- Attribute
- Fähigkeiten
- Cooldowns



Beispiel:

Valtos
Klasse: Schwertkämpfer
Level: 1



### BERUFE

Das Spiel besitzt drei Klassen:


#### Schwertkämpfer

Eigenschaften:

- viele Lebenspunkte
- hohe Verteidigung
- Nahkampfschaden



#### Bogenschütze

Eigenschaften:

- hoher Angriff
- geringere Verteidigung
- schnelle Angriffe



#### Magier

Eigenschaften:

- sehr viel Mana
- starke Fähigkeiten
- geringe Lebenspunkte



### STATISTIKSYSTEM


Jeder Charakter besitzt vier Grundwerte:

#### ATT

Angriffskraft


#### DEF

Verteidigungswert


#### HP

Lebenspunkte


#### MP

Manapunkte



### FÄHIGKEITENSYSTEM
---

Eine Fähigkeit besteht aus:


- Name
- Effekt
- Manakosten
- Cooldown



Beispiel:


Feuerball

Schaden: 700

Kosten: 120 Mana

Cooldown: 1 Runde



### SKILLTYPEN
---

#### Attack
Verursacht direkten Schaden.



Beispiel:

Attack 300



#### Buff

Erhöht einen Wert für mehrere Runden.


Beispiel:

Verteidigung +200 für 2 Runden



#### Heal

Stellt Lebenspunkte wieder her.



#### Mana

Stellt Manapunkte wieder her.





### KOSTENSYSTEM
---


Jede Fähigkeit besitzt Kosten.

Beispiel:


Cost 120


bedeutet:


Die Fähigkeit benötigt 120 Mana.



### COOLDOWN-SYSTEM
---


Cooldowns speichern Fähigkeiten, die momentan nicht benutzt werden können.


Beispiel:


Feuerball

noch 2 Runden gesperrt





## SPIELLOGIK
==========


### SPIELER ERSTELLEN


Die Funktion:

erstelleSpieler


erstellt einen neuen Charakter.


Ablauf:


1. Name setzen
2. Klasse auswählen
3. Level auf 1 setzen
4. Startwerte laden
5. Fähigkeiten vergeben



Beispiel:


erstelleSpieler "Valtos" Schwertkämpfer





### SPIELINITIALISIERUNG


Ein neues Spiel wird erstellt mit:


erstelleSpiel


Startwerte:


Runde = 1

Spieler am Zug = 1





### KAMPFSYSTEM


Der Angriff wird durch:


attack


ausgeführt.


Schadensberechnung:


Schaden = Angriff - Verteidigung


Negative Werte werden verhindert.


Minimaler Schaden:


0



Beispiel:


Angriff: 700

Verteidigung: 200


700 - 200 = 500 Schaden




### SPIELSCHLEIFE


Die Hauptsteuerung befindet sich in:


gameLoop



Ablauf:


Spiel anzeigen

↓

Spiel beendet?

↓

Nein

↓

Eingabe lesen

↓

Aktion ausführen

↓

Neuen Zustand erzeugen

↓

Wiederholen





## AKTUELLER ENTWICKLUNGSSTAND


Implementiert:


[X] Charakter-System

[X] Klassen-System

[X] Attribute

[X] Fähigkeiten-Struktur

[X] Mana-Kosten

[X] Cooldown-Struktur

[X] Runden-System

[X] Angriffssystem

[X] Spielende-Erkennung

[X] Konsolendarstellung





## GEPLANTE ERWEITERUNGEN
---

### Fähigkeiten benutzen


Aktuell existieren Fähigkeiten nur als Daten.


Geplant:

useSkill


Damit können Spieler aktiv Fähigkeiten auswählen.






### Inventar-System


Geplante Erweiterung:


Items:

- Heiltränke
- Waffen
- Rüstungen



### Erfahrungssystem

Geplant:


Sieg

↓

Erfahrung erhalten

↓

Level erhöhen




### Gegner-KI

Eine Computersteuerung könnte ergänzt werden.


Beispiel:


enemyTurn


Damit wären Kämpfe gegen NPCs möglich.

