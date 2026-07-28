module Main where

import Types
import Logic
import Render
import CodeWorld


main :: IO ()
main = animationOf scene

scene :: Double -> Picture
scene t | t >= 0 && t < 10 = circle (t + 1)
        | otherwise = circle 10

{-
spiel :: IO ()
spiel = do
    -- Test Spieler erstellen : Später wird es ersetzt durch Interaktion durch UI-Eingabe
    let spieler1 = erstelleSpieler "Valtos" Schwertkämpfer
    let spieler2 = erstelleSpieler "Ignia" Magier

    let game = erstelleSpiel spieler1 spieler2
    gameLoop game
-- Spiel
gameLoop :: GameState -> IO ()
gameLoop game = do
    -- clearScreen für die Verhinderung von multiplen Ausgabeframes durch refresh mittels (bash clear)
    clearScreen
    showGame game

    -- Solange niemand verloren hat
    if gameOver game
    then putStrLn "Spiel beendet!"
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
                        putStrLn "Charging HP/MP!"
                        gameLoop game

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
                case input of

                    1 -> do
                        putStrLn "Item 1 benutzt!"
                        gameLoop game

                    2 -> do
                        putStrLn "Item 2 benutzt!"
                        gameLoop game -}