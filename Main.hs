module Main where

import Types
import Logic
import Render


main :: IO ()
main = do

    let spieler1 = erstelleSpieler "Valtos" Schwertkämpfer
    let spieler2 = erstelleSpieler "Ignia" Magier

    let game = erstelleSpiel spieler1 spieler2

    gameLoop game


gameLoop :: GameState -> IO ()
gameLoop game = do

    showGame game

    if gameOver game
    then putStrLn "Spiel beendet!"
    else do
        input <- readLn

        case input of
            1 -> do
                let newGame = attack game
                gameLoop newGame
            2 -> do
                putStrLn "Ungültige Auswahl !"
                gameLoop game