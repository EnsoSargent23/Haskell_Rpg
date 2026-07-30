# ⚔️ Haskell RPG – Basis Rollenspielsystem


## PROJEKTBESCHREIBUNG
---

Dieses Projekt ist ein einfaches textbasiertes turn-based RPG-System, das in Haskell entwickelt wurde.

Jeder Charakter verfügt über:

- einen Beruf (Klasse)
- eigene Attribute
- Lebenspunkte
- maximale Lebenspunkte
- Manapunkte
- maximales Mana
- Fähigkeiten
- mögliche Cooldowns
- ein Inventar mit Items
- verwendbare Gegenstände im Kampf
- rundenbasierter Kampfablauf
- Gegnerauswahl
- verschiedene Gegnerklassen
- Itemverbrauch mit Mengenverwaltung


#### Projekt Start

``` bash
stack build
stack run
```

Zugriff über Browser http://127.0.0.1:3000/

# MODULE
---

## Types.hs

Types.hs enthält alle Datenstrukturen des Spiels.

Dieses Modul beschreibt die Bestandteile der Spielwelt:

- Charaktere
- Klassen
- Attribute
- Fähigkeiten
- Kosten
- Cooldowns
- Items
- Itemeffekte
- Spielzustand

--------------------------------------------------


## Logic.hs

Logic.hs enthält die komplette Spiellogik.

Hier befinden sich Funktionen für:

- Charaktererstellung
- Startwerte
- Angriffe
- Schadensberechnung
- Blockaktionen
- Fähigkeiten
- Heilung
- Mana-Verwaltung
- Skillkosten
- Itemverwaltung
- Inventarverwaltung
- Itemeffekte
- Rundenverwaltung
- Spielende-Erkennung

--------------------------------------------------


## GameData.hs

GameData.hs enthält die festen Spieldaten.

Hier werden alle Startdaten des Spiels verwaltet:

- Charakterklassen
- Gegner
- Startattribute
- Startfähigkeiten
- Startitems


Beispiele:

- Schwertkämpfer
- Bogenschütze
- Magier
- Dullahan
- Phönix
- Gestaltwandler


## Render.hs

Render.hs ist für die Darstellung zuständig.

Das Modul zeigt:

- aktuelle Runde
- aktiven Spieler
- Charakterinformationen
- HP / MaxHP
- MP / MaxMP
- Menüs
- Skills
- Items
- Itemanzahl


## Main.hs

Main.hs ist der Einstiegspunkt des Programms.

Aufgaben:

1. Spieler erstellen
2. Gegner auswählen
3. Spiel initialisieren
4. Spielschleife starten
5. Eingaben verarbeiten
6. Skills auswählen
7. Items auswählen
8. Aktionen ausführen

## UnitTest.hs

UnitTest.hs enthält Tests für wichtige Spielfunktionen.


Getestet werden:

- Spielererstellung
- Maximalwerte
- Heilbegrenzung
- Mana-Begrenzung
- Skillkosten
- Angriffe
- Buffs
- Skillangriffe
- fehlendes Mana



# ARCHITEKTUR
---

Das Projekt folgt einer Trennung von Daten, Logik und Darstellung.


```
              Main.hs
                 |
        -------------------
        |                 |
     Logic.hs        Render.hs
        |
   -------------
   |           |
Types.hs   GameData.hs
```



# DATENMODELL
---


## GameState

Der komplette Zustand eines Kampfes wird in GameState gespeichert.


Enthaltene Daten:

- p1      = erster Spieler
- p2      = zweiter Spieler
- runde   = aktuelle Runde
- turn    = Spieler am Zug
- menu    = aktuelles Menü


Beispiel:

```
Runde: 2

Spieler 1 ist am Zug
```



## CHARAKTERMODELL


Ein Charakter besitzt:


- Name
- Beruf
- Level
- Attribute
- Fähigkeiten
- Cooldowns
- Items



Beispiel:


```
Valtos

Klasse: Schwertkämpfer

Level: 1
```



# BERUFE
---

## Spieler

Das Spiel besitzt drei Spielerklassen und mehrere Gegnerklassen:


### Schwertkämpfer

Eigenschaften:

- viele Lebenspunkte
- hohe Verteidigung
- Nahkampfschaden



### Bogenschütze

Eigenschaften:

- hoher Angriff
- geringere Verteidigung
- schnelle Angriffe



### Magier

Eigenschaften:

- sehr viel Mana
- starke Fähigkeiten
- geringe Lebenspunkte

## Gegnerklassen

Zusätzlich existieren Gegner:

### Dullahan

Eigenschaften:

- hohe Lebenspunkte
- starke Verteidigung


### Phönix

Eigenschaften:

- hoher Schaden
- Heilfähigkeit


### Gestaltwandler

Eigenschaften:

- ausgeglichene Werte
- Buff-Fähigkeiten



# STATISTIKSYSTEM
---


Jeder Charakter besitzt folgende Werte:


- ATT (Angriffskraft)
- DEF (Verteidigungswert)
- HP  (Aktuelle Lebenspunkte)
- MaxHP (Maximal mögliche Lebenspunkte)
- MP (Aktuelle Manapunkte)
- MaxMP (Maximal mögliche Manapunkte)

**HP und MP können niemals über ihre Maximalwerte steigen.**

Beispiel:

```
HP: 2000 / 2500

MP: 3000 / 5000
```

# INVENTARSYSTEM
---

Jeder Charakter besitzt ein Inventar.

Items werden mit einer Anzahl gespeichert.


Beispiel Items:

- Heiltrank
- Manatrank
- Angriffstrank
- Verteidigungstrank


# FÄHIGKEITENSYSTEM
---


Eine Fähigkeit besteht aus:


- Name
- Effekt
- Manakosten
- Cooldown



Beispiel:


```
Feuerball

Schaden: 700

Kosten: 120 Mana

Cooldown: 1 Runde
```



# SKILLTYPEN
---


- Attack (direkten Schaden)
- Buff (Staterhöhung)
- Heal (Lebenswiederherstellung)
- Mana (Manawiederherstellung)


# KOSTENSYSTEM
---

Jede Fähigkeit benötigt für die Aktivierung Kosten.
Vor der Nutzung wird geprüft ob genug Mana vorhanden ist. Erst wenn genug Mana vorhanden ist kann der Skill eingesetzt werden.

# COOLDOWN-SYSTEM
---


Cooldowns sind als Datenstruktur vorhanden.


Beispiel:


```
Feuerball

noch 2 Runden gesperrt
```


Aktueller Stand:

- Datenstruktur vorhanden


Noch offen:

- Cooldown beim Benutzen speichern
- Runden herunterzählen
- Skills wieder freigeben



# SPIELLOGIK
==========


## SPIELER ERSTELLEN


Die Funktion:


```
erstelleSpieler
```


erstellt einen neuen Charakter.


Ablauf:


1. Name setzen
2. Klasse auswählen
3. Level setzen
4. Startwerte laden
5. Skills vergeben



Beispiel:


```
erstelleSpieler "Valtos" Schwertkämpfer
```


# Schadensberechung
---

```
Schaden = Angriff - Verteidigung
```


Minimaler Schaden:

```
1
```


Beispiel:


```
Angriff: 700

Verteidigung: 200


700 - 200 = 500 Schaden
```




# SPIELSCHLEIFE
---


Die Hauptsteuerung befindet sich in:


```
gameLoop
```



Ablauf:


```
Spiel anzeigen

↓

Spiel beendet?

↓

Eingabe lesen

↓

Aktion ausführen

↓

Neuen Zustand erzeugen

↓

Wiederholen
```





# AKTUELLER ENTWICKLUNGSSTAND
---


Implementiert:


[X] Charakter-System

[X] Klassen-System

[X] Attribute

[X] HP / MaxHP System

[X] MP / MaxMP System

[X] Fähigkeiten-Struktur

[X] Skillkosten

[X] Skillausführung

[X] Heilung

[X] Mana-Regeneration

[X] Buff-System

[X] Angriffssystem

[X] Block-System

[X] Charge-System

[X] Gegnerauswahl

[X] Gegnerklassen

[X] Inventar-System

[X] Itemverwaltung

[X] Itemeffekte

[X] Itemverbrauch

[X] Runden-System

[X] Spielende-Erkennung

[X] Konsolendarstellung

[X] UnitTests



# GEPLANTE ERWEITERUNGEN
---


## Cooldown-System aktivieren


Aktuell existiert die Datenstruktur.


Geplant:


Skill benutzen

↓

Cooldown speichern

↓

Runden zählen

↓

Skill wieder freigeben



--------------------------------------------------


## Buff-System erweitern


Geplant:


- Dauer automatisch verwalten
- Buff entfernen
- mehrere Stat-Typen unterstützen



--------------------------------------------------

## Erfahrungssystem


Geplant:


```
Sieg

↓

Erfahrung erhalten

↓

Level erhöhen

↓

Stats verbessern
```



--------------------------------------------------


## Gegner-KI


Eine Computersteuerung soll ergänzt werden.


Beispiel:


```
enemyTurn
```


Damit werden Kämpfe gegen NPCs möglich.
