module Render where

import Types
import Logic

showGame :: GameState -> IO ()
showGame game = do
    putStrLn ("Runde: " ++ show (runde game))
    putStrLn ("Am Zug: Spieler " ++ show (turn game))
    putStrLn ""
    showPlayer (p1 game)
    showPlayer (p2 game)

showPlayer :: Charakter -> IO ()
showPlayer spieler = do
    putStrLn ("Name: " ++ name spieler)
    putStrLn ("HP: " ++ show (getHp spieler))
    putStrLn ""