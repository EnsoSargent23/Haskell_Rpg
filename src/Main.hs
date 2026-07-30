module Main where

import Types
import Logic
import Render
import GameData
import CodeWorld


main :: IO ()
main = spiel

{-
scene :: Double -> Picture
scene t | t >= 0 && t < 10 = circle (t + 1)
        | otherwise = circle 10
-}

spiel :: IO ()
spiel = do

    putStrLn "Wähle deinen Gegener:"
    putStrLn "1 - Dullahan"
    putStrLn "2 - Phönix"
    putStrLn "3 - Gestaltwandler"
    putStrLn "4 - Waldläufer"
    putStrLn "5 - Großer Weise"
    modus <- readLn

    putStrLn "Wähle deinen Namen:"
    namen <- getLine

    putStrLn "Wähle deine Klasse:"
    putStrLn "1 - Schwertkämpfer"
    putStrLn "2 - Bogenschütze"
    putStrLn "3 - Magier"
    klasse <- readLn

    let spieler = erstelleCharakter namen (klasseZuBeruf klasse)
    let monster = erstelleGegner modus
    let game = erstelleSpiel spieler monster

    gameLoop game

-- Spiel
gameLoop :: GameState -> IO ()
gameLoop game = do
    -- clearScreen für die Verhinderung von multiplen Ausgabeframes durch refresh mittels (bash clear)
    clearScreen
    showGame game

    -- Solange niemand verloren hat
    if gameOver game
    then do
        putStrLn ""
        if not (isAlive (p1 game))
        then putStrLn (name (p2 game) ++ " besiegt " ++ name (p1 game))
        else putStrLn (name (p1 game) ++ " besiegt " ++ name (p2 game))
    else do
        -- Eingabe : Aktionsauswahl
        input <- readLn

        -- UI-Views
        case menu game of

            MainMenu ->
                case input of

                    1 -> do
                        let newGame = attack game
                        gameLoop newGame

                    2 -> do
                        let newGame = game { menu = SkillMenu }
                        gameLoop newGame

                    3 -> do
                        let newGame = block game
                        gameLoop newGame

                    4 -> do
                        let newGame = charge game
                        gameLoop newGame

                    5 -> do
                        let newGame = game { menu = ItemMenu }
                        gameLoop newGame


            SkillMenu ->
                case getSkill (currentPlayer game) input of

                    Just skill ->

                        if canUseSkill (currentPlayer game) skill
                        then do
                            let newGame = useSkill game skill
                            gameLoop newGame

                        else do
                            putStrLn "Nicht genug MP!"
                            gameLoop game


                    Nothing -> do
                        putStrLn "Skill existiert nicht"
                        gameLoop game


            ItemMenu ->
                case getItem (currentPlayer game) input of

                    Just item -> do
                        let newGame = useItem game item
                        gameLoop newGame

                    Nothing -> do
                        putStrLn "Item existiert nicht !"
                        gameLoop game