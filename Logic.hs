module Logic where

import Types


getAtt :: Charakter -> Int
getAtt spieler = att (stats spieler)

getDef :: Charakter -> Int
getDef spieler = def (stats spieler)

getHp :: Charakter -> Int
getHp spieler = hp (stats spieler)

getMp :: Charakter -> Int
getMp spieler = mp (stats spieler)

startStats :: Beruf -> Statistic
startStats Schwertkämpfer  =     Statistic 500 500 5000 100
startStats Bogenschütze    =     Statistic 700 250 3500 300
startStats Magier          =     Statistic 300 200 2500 5000

startSkills :: Beruf -> Skills
startSkills Schwertkämpfer = Skills
    [
        Skill "Schwerthieb" (Attack 300) (Cost 0) 0,
        Skill "Block"  (Buff Def 200 2) (Cost 20) 4
    ]
startSkills Bogenschütze = Skills
    [
        Skill "Zielschuss" (Attack 550) (Cost 80) 2,
        Skill "Ausweichen" (Buff Def 150 1) (Cost 60) 4
    ]
startSkills Magier = Skills
    [
        Skill "Feuerball" (Attack 700) (Cost 120) 1,
        Skill "Manaschild" (Buff Def 250 3) (Cost 250) 5
    ]

erstelleSpieler :: String -> Beruf -> Charakter
erstelleSpieler name beruf = Spieler name beruf 1 (startStats beruf) (startSkills beruf) []

erstelleSpiel :: Charakter -> Charakter -> GameState
erstelleSpiel sp1 sp2 = GameState sp1 sp2 1 1

attack :: GameState -> GameState
attack game = GameState player1 newPlayer2 newRound newTurn
        where
            player1 = p1 game
            player2 = p2 game
            damage = max 0 (getAtt player1 - getDef player2)
            newStat = (stats player2) { hp = getHp player2 - damage }
            newPlayer2 = player2 {stats = newStat}
            newRound = if turn game == 2 then (runde game) + 1 else (runde game)
            newTurn = if turn game == 1 then 2 else 1


isAlive :: Charakter -> Bool
isAlive sp = getHp sp > 0

gameOver :: GameState -> Bool
gameOver game = not (isAlive (p1 game) ) || not (isAlive (p2 game) )