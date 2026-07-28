# ⚔️ Haskell RPG – Basis Rollenspielsystem


## PROJEKTBESCHREIBUNG
---

Dieses Projekt ist ein einfaches textbasiertes RPG-System, das in Haskell entwickelt wurde.

Ziel des Projekts ist es, die Grundlagen der funktionalen Programmierung anhand eines kleinen rundenbasierten Rollenspiels umzusetzen.

Das Spiel besitzt zwei Charaktere, die abwechselnd gegeneinander kämpfen.

Jeder Charakter verfügt über:

- einen Beruf (Klasse)
- eigene Attribute
- Lebenspunkte
- maximale Lebenspunkte
- Manapunkte
- maximales Mana
- Fähigkeiten
- mögliche Cooldowns


Das Projekt wurde modular aufgebaut, um eine klare Trennung zwischen folgenden Bereichen zu erreichen:

- Datenmodell
- Spiellogik
- Darstellung
- Programmsteuerung
- Tests

#### Projekt Start

``` bash
stack build
stack run
```

Zugriff über Browser http://127.0.0.1:3000/

## PROJEKTSTRUKTUR
---

```
Rpg

|
├── Types.hs
├── Logic.hs
├── Render.hs
├── Main.hs
└── UnitTest.hs
```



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
- Spielzustand


Es beinhaltet keine Spielregeln oder Berechnungen.

Die Aufgabe dieses Moduls ist ausschließlich die Modellierung der Daten.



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
- Spielende-Erkennung


Die Funktionen verändern keine vorhandenen Daten.

Stattdessen werden neue Zustände erzeugt.

Dies entspricht dem Prinzip der funktionalen Programmierung in Haskell.



--------------------------------------------------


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


Die Ausgabe ist vollständig von der Spiellogik getrennt.



--------------------------------------------------


## Main.hs

Main.hs ist der Einstiegspunkt des Programms.

Aufgaben:

1. Spieler erstellen
2. Spiel initialisieren
3. Spielschleife starten
4. Eingaben verarbeiten
5. Aktionen ausführen



--------------------------------------------------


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
                 |
        -----------------
        |               |
     Logic.hs      Render.hs
        |
        |
    Types.hs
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



Beispiel:


```
Valtos

Klasse: Schwertkämpfer

Level: 1
```



# BERUFE
---


Das Spiel besitzt drei Klassen:


## Schwertkämpfer

Eigenschaften:

- viele Lebenspunkte
- hohe Verteidigung
- Nahkampfschaden



## Bogenschütze

Eigenschaften:

- hoher Angriff
- geringere Verteidigung
- schnelle Angriffe



## Magier

Eigenschaften:

- sehr viel Mana
- starke Fähigkeiten
- geringe Lebenspunkte



# STATISTIKSYSTEM
---


Jeder Charakter besitzt folgende Werte:


## ATT

Angriffskraft


## DEF

Verteidigungswert


## HP

Aktuelle Lebenspunkte


## MaxHP

Maximal mögliche Lebenspunkte


## MP

Aktuelle Manapunkte


## MaxMP

Maximal mögliche Manapunkte



HP und MP können niemals über ihre Maximalwerte steigen.



Beispiel:


```
HP: 2000 / 2500

MP: 3000 / 5000
```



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


## Attack

Verursacht direkten Schaden.


Beispiel:


```
Attack 300
```



## Buff

Erhöht einen Wert.


Beispiel:


```
Buff Def 200 2
```


Bedeutet:


```
+200 Verteidigung

für 2 Runden
```



Aktuell umgesetzt:

- Verteidigungs-Buffs



Geplant:

- Buff-Dauer automatisch entfernen
- weitere Werte buffen



## Heal

Stellt Lebenspunkte wieder her.


Beispiel:


```
Heal 10000
```


Die Heilung wird auf MaxHP begrenzt.



## Mana

Stellt Manapunkte wieder her.


Beispiel:


```
Mana 500
```


Das Mana wird auf MaxMP begrenzt.



# KOSTENSYSTEM
---


Jede Fähigkeit besitzt Kosten.


Beispiel:


```
Cost 120
```


bedeutet:


Die Fähigkeit benötigt 120 Mana.


Vor der Nutzung wird geprüft:


```
aktuelles Mana >= Kosten
```


Falls nicht genug Mana vorhanden ist, kann der Skill nicht benutzt werden.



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



# SPIELINITIALISIERUNG
---


Ein neues Spiel wird erstellt mit:


```
erstelleSpiel
```


Startwerte:


```
Runde = 1

Spieler am Zug = 1
```



# KAMPFSYSTEM
---


Normale Angriffe werden durch:


```
attack
```


ausgeführt.



Schadensberechnung:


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



# SKILLSYSTEM
---


Skills werden über:


```
useSkill
```


ausgeführt.


Ablauf:


```
Skill auswählen

↓

Mana prüfen

↓

Mana-Kosten bezahlen

↓

Effekt anwenden

↓

Spieler wechseln
```



Unterstützte Effekte:


[X] Angriff

[X] Heilung

[X] Mana

[X] Verteidigungs-Buff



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



# TESTSYSTEM
---


UnitTest.hs überprüft wichtige Funktionen automatisch.


Aktuelle Tests:


[X] Spieler Erstellung

[X] HP / MP Maximalwerte

[X] Heilbegrenzung

[X] Manabegrenzung

[X] Skillkosten

[X] Angriffssystem

[X] Skillangriffe

[X] Verteidigungsbuff

[X] Mana-Prüfung



Alle Tests erfolgreich:


```
Player Generation: True
Heal Limit: True
Mana Limit: True
Skill Cost: True
Attack: True
Defence Buff: True
Skill Attack: True
No Mana: True
Max Stats: True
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


## Inventar-System


Geplante Erweiterung:


Items:

- Heiltränke
- Mana-Tränke
- Waffen
- Rüstungen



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
