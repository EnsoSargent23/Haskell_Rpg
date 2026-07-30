module Render where

import Types
import Logic


-- =======================================
-- Sprites als Listen von Strings (Breite: 25, Höhe: 12)
-- =======================================

getSprite :: Beruf -> [String]
getSprite Phönix = [
    "-------------------------",
    "|         |||           |",
    "|    _    OOO    _      |",
    "|   |||    T    |||     |",
    "|  ||||||| | ||||||     |",
    "|  ||||||||||||||||     |",
    "|   |||    |    |||     |",
    "|   |    --|--    |     |",
    "|       |  |  |         |",
    "|         ---           |",
    "|                       |",
    "-------------------------"
    ]
getSprite Dullahan= [
    "-------------------------",
    "|          ___      |   |",
    "|   ____  |O O|     |   |",
    "|   ||||  /___\\    /_\\  |",
    "|   \\ /--| (_) |----|   |",
    "|    \\/   \\___/         |",
    "|        / / \\ \\        |",
    "|       |O|   |O|       |",
    "|        |     |        |",
    "|        T     T        |",
    "|                       |",
    "-------------------------"
    ]
getSprite Schwertkämpfer= [
    "-------------------------",
    "|          ___      |   |",
    "|   ____  |O O|     |   |",
    "|   ||||  /___\\    /_\\  |",
    "|   \\ /--| (_) |----|   |",
    "|    \\/   \\___/         |",
    "|        / / \\ \\        |",
    "|       |O|   |O|       |",
    "|        |     |        |",
    "|        T     T        |",
    "|                       |",
    "-------------------------"
    ]
getSprite Magier = [
    "-------------------------",
    "|          ___     _    |",
    "|         |O O|   |_|   |",
    "|         /___\\   |_|   |",
    "|      --| (_) |----|   |",
    "|     |   \\___/     |   |",
    "|        / / \\ \\    |   |",
    "|       |O|   |O|   |   |",
    "|        |     |    |   |",
    "|        T     T    |   |",
    "|                       |",
    "-------------------------"
    ]
getSprite Weiser = [
    "-------------------------",
    "|          ___     _    |",
    "|         |O O|   |_|   |",
    "|         /___\\   |_|   |",
    "|      --| (_) |----|   |",
    "|     |   \\___/     |   |",
    "|        / / \\ \\    |   |",
    "|       |O|   |O|   |   |",
    "|        |     |    |   |",
    "|        T     T    |   |",
    "|                       |",
    "-------------------------"
    ]
getSprite Gestaltwandler = [
    "-------------------------",
    "|          OO           |",
    "|         _OOOO_        |",
    "|         \\    /        |",
    "|    O====|  O |====O   |",
    "|         \\  O /        |",
    "|         \\____/        |",
    "|         |_||_|        |",
    "|         |_||_|        |",
    "|          T  T         |",
    "|                       |",
    "-------------------------"
    ]
getSprite Waldläufer = [
    "-------------------------",
    "|     _    ___          |",
    "|    /|   |< <|         |",
    "|   /  \\   /___\\        |",
    "|<=|====O-| (_)-|       |",
    "|   \\  /   \\___/        |",
    "|    \\ |  / / \\ \\       |",
    "|     T  |O|   |O|      |",
    "|         |     |       |",
    "|         T     T       |",
    "|                       |",
    "-------------------------"
    ]
getSprite Bogenschütze = [
    "-------------------------",
    "|     _    ___          |",
    "|    /|   |< <|         |",
    "|   /  \\   /___\\        |",
    "|<=|====O-| (_)-|       |",
    "|   \\  /   \\___/        |",
    "|    \\ |  / / \\ \\       |",
    "|     T  |O|   |O|      |",
    "|         |     |       |",
    "|         T     T       |",
    "|                       |",
    "-------------------------"
    ]
getSprite _ = replicate 12 "-------------------------"


-- =======================================
-- Haupt-Render-Funktion
-- =======================================

showGame :: GameState -> IO ()
showGame game = do
    putStrLn "======================================================="
    putStrLn "                     HASKELL RPG"
    putStrLn ""
    putStrLn ("---------------------- Runde: " ++ show (runde game) ++ "-----------------------")
    putStrLn ""
    putStrLn "======================================================="
    putStrLn ""

    putStrLn ("Am Zug: Spieler " ++ show (turn game))
    putStrLn ""

    -- Spieler 1 & 2 nebeneinander mit ihren Sprites rendern
    showPlayerSideBySide (p1 game) 1
    putStrLn ""
    showPlayerSideBySide (p2 game) 2

    showMenu game
    putStrLn "======================================================="


-- Statistik Zeilen

getPlayerLines :: Charakter -> Int -> [String]
getPlayerLines spieler index =
    [ ""  -- Zeile 1: Abstand oben
    , ""  -- Zeile 2: Abstand oben
    , "Spieler " ++ show index ++ ":"
    , "Name: " ++ name spieler
    , "Beruf: " ++ show (getJob spieler)
    , "ATT: " ++ show (getAtt spieler)
    , "DEF: " ++ show (getDef spieler)
    , "HP: " ++ show (getHp spieler) ++ "/" ++ show (getMaxHp spieler)
    , "MP: " ++ show (getMp spieler) ++ "/" ++ show (getMaxMp spieler)
    , ""  -- Zeile 10: Abstand unten
    , ""  -- Zeile 11: Abstand unten
    , ""  -- Zeile 12: Abstand unten
    ]


-- Kombinierte Ausgabe
showPlayerSideBySide :: Charakter -> Int -> IO ()
showPlayerSideBySide spieler index =
    printLines combined
    where
        stats = getPlayerLines spieler index
        sprite = getSprite (getJob spieler)
        combined = zipWith combineLines stats sprite


-- Zusammenfügungsprozess
combineLines :: String -> String -> String
combineLines s sp =
    s ++ replicate (max 0 (26 - length s)) ' ' ++ "    " ++ sp

-- Ausgabe der Zeilen
printLines :: [String] -> IO ()
printLines [] = return ()
printLines (x:xs) = do
    putStrLn x
    printLines xs


-- =======================================
-- Menüauswahl
-- =======================================

showMenu :: GameState -> IO ()
showMenu game =
    case menu game of
        MainMenu -> do
            putStrLn "------------------------------------------------------"
            putStrLn "1) Basic Attack"
            putStrLn "2) Skills"
            putStrLn ("3) " ++ getBlockName (currentPlayer game))
            putStrLn "4) Charge HP/MP"
            putStrLn "5) Use Item"
            putStrLn "------------------------------------------------------"

        SkillMenu -> do
            putStrLn "-------------------------------------------------------"
            showSkills (currentPlayer game)
            putStrLn "-------------------------------------------------------"

        ItemMenu -> do
            putStrLn "-------------------------------------------------------"
            showItems (currentPlayer game)
            putStrLn "-------------------------------------------------------"

showSkills :: Charakter -> IO ()
showSkills spieler =
    case skills spieler of
        Skills skillList -> showSkillList skillList 1

showSkillList :: [Skill] -> Int -> IO ()
showSkillList [] _ = return ()
showSkillList (x:xs) index = do
    putStrLn (show index ++ ") " ++ nameSkill x)
    showSkillList xs (index + 1)

showItems :: Charakter -> IO ()
showItems spieler =
    case items spieler of
        Items itemList -> showItemList itemList 1


showItemList :: [Item] -> Int -> IO ()
showItemList [] _ = return ()

showItemList (x:xs) index = do
    putStrLn (
        show index ++ ") "
        ++ nameItem x
        ++ " x"
        ++ show (amountItem x)
        )
    showItemList xs (index + 1)

clearScreen :: IO ()
clearScreen = do
    putStr "\ESC[2J"
    putStr "\ESC[H"