module Render where

import Types
import Logic


-- =======================================
showGame :: GameState -> IO ()
showGame game = do
    -- Header --
    putStrLn "======================================"
    putStrLn "            HASKELL RPG"
    putStrLn ""
    putStrLn ("------------- Runde: " ++ show (runde game) ++"----------------")
    putStrLn ""
    putStrLn "======================================"
    putStrLn ""
    -- Header --

    putStrLn ("Am Zug: Spieler " ++ show (turn game))
    putStrLn ""

    -- Playerinfo --
    showPlayer (p1 game) 1
    showPlayer (p2 game) 2
    -- Playerinfo --

    showMenu game

    putStrLn "======================================"

showPlayer :: Charakter -> Int -> IO ()
showPlayer spieler index = do
    putStrLn ("Spieler "++show (index) ++ ":")
    putStrLn ("Name: " ++ name spieler)
    putStrLn ("Beruf: " ++ show ( getJob spieler))
    putStrLn ("ATT: " ++ show (getAtt spieler))
    putStrLn ("DEF: " ++ show (getDef spieler))
    putStrLn ("HP: "
                ++ show (getHp spieler)
                ++"/"
                ++ show (getMaxHp spieler)
             )
    putStrLn ("MP: "
                ++ show (getMp spieler)
                ++ "/"
                ++ show (getMaxMp spieler)
             )
    putStrLn ""


showMenu :: GameState -> IO ()
showMenu game =
    case menu game of

        MainMenu -> do
            putStrLn "-------------------------------------"
            putStrLn "1) Basic Attack"
            putStrLn "2) Skills"
            putStrLn ("3) " ++ getBlockName (currentPlayer game))
            putStrLn "4) Charge HP/MP"
            putStrLn "5) Use Item"
            putStrLn "-------------------------------------"

        SkillMenu -> do
            putStrLn "--------------------------------------"
            showSkills (currentPlayer game)
            putStrLn "--------------------------------------"

        ItemMenu -> do
            putStrLn "--------------------------------------"
            showItems (currentPlayer game)
            putStrLn "--------------------------------------"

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
showItems spieler = do
    putStrLn "Items kommen hier"

clearScreen :: IO ()
clearScreen = do
    putStr "\ESC[2J"
    putStr "\ESC[H"