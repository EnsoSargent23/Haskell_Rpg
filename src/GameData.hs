module GameData where

import Types


-- =======================================
-- Charakter Datenbank
-- =======================================

erstelleCharakter :: String -> Beruf -> Charakter
erstelleCharakter name beruf =
    Spieler name beruf 1 (startStats beruf) (startSkills beruf) [] (startItems beruf)


erstelleGegner :: Int -> Charakter
erstelleGegner 1 =
    erstelleCharakter "Umbris" Dullahan
erstelleGegner 2 =
    erstelleCharakter "Ashmel" Phönix
erstelleGegner 3 =
    erstelleCharakter "Vocalor" Gestaltwandler
erstelleGegner 4 =
    erstelleCharakter "Liberi" Waldläufer
erstelleGegner 5 =
    erstelleCharakter "Rubios" Weiser
erstelleGegner _ =
    erstelleCharakter "Umbris" Dullahan

-- =======================================
-- Start Attribute
-- =======================================

startStats :: Beruf -> Statistic

startStats Schwertkämpfer =
    Statistic 500 500 5000 5000 100 100

startStats Bogenschütze =
    Statistic 700 250 3500 3500 300 300

startStats Magier =
    Statistic 300 200 2500 2500 5000 5000


-- Gegner

startStats Dullahan =
    Statistic 800 600 8000 8000 200 200

startStats Phönix =
    Statistic 600 400 7000 7000 1000 1000

startStats Gestaltwandler =
    Statistic 500 500 6000 6000 500 500


-- Weitere Charaktere

startStats Waldläufer =
    Statistic 650 350 4500 4500 300 300

startStats Weiser =
    Statistic 250 300 3000 3000 7000 7000



-- =======================================
-- Start Skills
-- =======================================

startSkills :: Beruf -> Skills


-- Spieler Klassen

startSkills Schwertkämpfer =
    Skills
    [
        Skill "Schwerthieb"
            (Attack 300)
            (Cost 0)
            0,

        Skill "Eiserner Stand"
            (Buff Def 200 2)
            (Cost 20)
            4,

        Skill "Große Heilung"
            (Heal 10000)
            (Cost 5000)
            0
    ]


startSkills Bogenschütze =
    Skills
    [
        Skill "Zielschuss"
            (Attack 550)
            (Cost 80)
            2,

        Skill "Parade"
            (Buff Def 150 1)
            (Cost 60)
            4,

        Skill "Große Heilung"
            (Heal 10000)
            (Cost 5000)
            0
    ]


startSkills Magier =
    Skills
    [
        Skill "Feuerball"
            (Attack 700)
            (Cost 120)
            1,

        Skill "Manaschild"
            (Buff Def 250 3)
            (Cost 250)
            5,

        Skill "Große Heilung"
            (Heal 10000)
            (Cost 5000)
            0
    ]



-- =======================================
-- Boss Skills
-- =======================================


startSkills Dullahan =
    Skills
    [
        Skill "Dunkler Hieb"
            (Attack 500)
            (Cost 0)
            0,

        Skill "Schattenkern"
            (Buff Def 200 3)
            (Cost 50)
            5
    ]


startSkills Phönix =
    Skills
    [
        Skill "Flammenstoß"
            (Attack 600)
            (Cost 100)
            1,

        Skill "Feuerhülle"
            (Buff Def 300 3)
            (Cost 200)
            5,

        Skill "Letzte Glut"
            (Heal 2000)
            (Cost 300)
            8
    ]


startSkills Gestaltwandler =
    Skills
    [
        Skill "Spiegelhieb"
            (Attack 450)
            (Cost 50)
            1,

        Skill "Anpassung"
            (Buff Att 200 3)
            (Cost 150)
            5,

        Skill "Regeneration"
            (Heal 1500)
            (Cost 200)
            6
    ]



-- =======================================
-- Nebencharaktere
-- =======================================


startSkills Waldläufer =
    Skills
    [
        Skill "Naturpfeil"
            (Attack 600)
            (Cost 80)
            1,

        Skill "Waldgeist"
            (Buff Def 200 2)
            (Cost 100)
            4,

        Skill "Heilende Quelle"
            (Heal 3000)
            (Cost 500)
            6
    ]


startSkills Weiser =
    Skills
    [
        Skill "Urzeitliches Wissen"
            (Attack 800)
            (Cost 300)
            2,

        Skill "Schild der Weisheit"
            (Buff Def 400 3)
            (Cost 400)
            5,

        Skill "Manaquelle"
            (Mana 3000)
            (Cost 0)
            5
    ]

-- =======================================
-- Start Items
-- =======================================

startItems :: Beruf -> Items
startItems _ =
    Items
    [
        Item "Heiltrank" (HpPot 500) 3,
        Item "Manatrank" (MpPot 300) 2,
        Item "Powertrank" (AttPot 4000) 1
    ]