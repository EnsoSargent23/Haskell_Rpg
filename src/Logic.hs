module Logic where

import Data.Maybe
import Types


-- =======================================
-- Attribute Getter -------------------

getAtt :: Charakter -> Int
getAtt spieler = att (stats spieler)

getDef :: Charakter -> Int
getDef spieler = def (stats spieler)

getHp :: Charakter -> Int
getHp spieler = hp (stats spieler)

getMp :: Charakter -> Int
getMp spieler = mp (stats spieler)

getMaxHp :: Charakter -> Int
getMaxHp spieler = maxHp (stats spieler)

getMaxMp :: Charakter -> Int
getMaxMp spieler = maxMp (stats spieler)

getJob :: Charakter -> Beruf
getJob spieler = beruf spieler

getSkill :: Charakter -> Int -> Maybe Skill
getSkill spieler index = case skills spieler of
                    Skills skillList -> getSkillFromList skillList index

getSkillFromList :: [Skill] -> Int -> Maybe Skill
getSkillFromList [] _ = Nothing
getSkillFromList (x:xs) 1 = Just x
getSkillFromList (x:xs) n
    | n > 1 = getSkillFromList xs (n-1)
    | otherwise = Nothing

getBlockAmount :: Charakter -> Int
getBlockAmount sp =
    case getBlockSkill sp of
        Just skill ->
            case effect skill of
                Buff Def amount _ -> amount
                _ -> 0
        Nothing -> 0

getBlockSkill :: Charakter -> Maybe Skill
getBlockSkill sp =
    case skills sp of
        Skills skillList -> findBlock skillList

findBlock :: [Skill] -> Maybe Skill
findBlock [] = Nothing

findBlock (x:xs) =
    case effect x of
        Buff Def _ _ -> Just x
        _ -> findBlock xs

getSkillCost :: Skill -> Int
getSkillCost skill = case cost skill of Cost amount -> amount

-- =======================================


-- =======================================
-- Initialisierungswerte  (fest)-------
-- Initialisierungsskills  (fest)------
startStats :: Beruf -> Statistic
startStats Schwertkämpfer = Statistic 500 500 5000 5000 100 100
startStats Bogenschütze = Statistic 700 250 3500 3500 300 300
startStats Magier = Statistic 300 200 2500 2500 5000 5000

startSkills :: Beruf -> Skills
startSkills Schwertkämpfer = Skills
    [
        Skill "Schwerthieb" (Attack 300) (Cost 0) 0,
        Skill "Eiserner Stand"  (Buff Def 200 2) (Cost 20) 4,
        Skill "Große Heilung" (Heal 10000) (Cost 5000) 0
    ]
startSkills Bogenschütze = Skills
    [
        Skill "Zielschuss" (Attack 550) (Cost 80) 2,
        Skill "Parade" (Buff Def 150 1) (Cost 60) 4,
        Skill "Große Heilung" (Heal 10000) (Cost 5000) 0
    ]
startSkills Magier = Skills
    [
        Skill "Feuerball" (Attack 700) (Cost 120) 1,
        Skill "Manaschild" (Buff Def 250 3) (Cost 250) 5,
        Skill "Große Heilung" (Heal 10000) (Cost 5000) 0
    ]
-- =======================================


-- =======================================
-- Generatoren (Spiel/Spieler)
---------------------------------------
erstelleSpieler :: String -> Beruf -> Charakter
erstelleSpieler name beruf = Spieler name beruf 1 (startStats beruf) (startSkills beruf) []

erstelleSpiel :: Charakter -> Charakter -> GameState
erstelleSpiel sp1 sp2 = GameState sp1 sp2 1 1 MainMenu
---------------------------------------
-- =======================================


-- =======================================
-- Player Action ----------------------
---------------------------------------
attack :: GameState -> GameState
attack game
    | turn game == 1 = attackPlayer1 game
    | turn game == 2 = attackPlayer2 game
    | otherwise = game

attackPlayer1 :: GameState -> GameState
attackPlayer1 game = GameState player1 newPlayer2 newRound newTurn MainMenu
        where
            player1 = p1 game
            player2 = p2 game
            damage = calculateDamage player1 player2
            newStat = (stats player2) { hp = getHp player2 - damage }
            newPlayer2 = player2 {stats = newStat}
            newRound = runde game
            newTurn = 2

attackPlayer2 :: GameState -> GameState
attackPlayer2 game = GameState newPlayer1 player2 newRound newTurn MainMenu
        where
            player1 = p1 game
            player2 = p2 game
            damage = calculateDamage player2 player1
            newStat = (stats player1) { hp = getHp player1 - damage }
            newPlayer1 = player1 {stats = newStat}
            newRound = runde game + 1
            newTurn = 1

block :: GameState -> GameState
block game
    | turn game == 1 = blockPlayer1 game
    | turn game == 2 = blockPlayer2 game
    | otherwise = game

blockPlayer1 :: GameState -> GameState
blockPlayer1 game = GameState newPlay1 play2 newRound newTurn MainMenu
        where
            play1 = p1 game
            play2 = p2 game
            amount = getBlockAmount play1
            newStat = (stats play1) { def = getDef play1 + amount }
            newPlay1 = play1 {stats = newStat}
            newRound = runde game
            newTurn = 2

blockPlayer2 :: GameState -> GameState
blockPlayer2 game = GameState play1 newPlay2 newRound newTurn MainMenu
        where
            play1 = p1 game
            play2 = p2 game
            amount = getBlockAmount play2
            newStat = (stats play2) { def = getDef play2 + amount }
            newPlay2 = play2 {stats = newStat}
            newRound = runde game
            newTurn = 1


useSkill :: GameState -> Skill -> GameState
useSkill game skill
    | turn game == 1 = useSkillPlayer1 game skill
    | turn game == 2 = useSkillPlayer2 game skill
    | otherwise = game

useSkillPlayer1 :: GameState -> Skill -> GameState
useSkillPlayer1 game skill =
    let
        player1 = paySkillCost (p1 game) skill
        newGame = game { p1 = player1 }
    in
        applySkill newGame skill

applySkill :: GameState -> Skill -> GameState
applySkill game skill =
    case effect skill of

        Attack damage ->
            skillAttack game damage

        Buff Def amount duration ->
            skillBuffDef game amount duration

        Heal amount ->
            skillHeal game amount

        Mana amount ->
            skillMana game amount

useSkillPlayer2 :: GameState -> Skill -> GameState
useSkillPlayer2 game skill =
    let
        player2 = paySkillCost (p2 game) skill
        newGame = game { p2 = player2 }
    in
        applySkill newGame skill

skillAttack :: GameState -> Int -> GameState
skillAttack game damage
    | turn game == 1 = skillAttackPlayer1 game damage
    | turn game == 2 = skillAttackPlayer2 game damage
    | otherwise = game


skillAttackPlayer1 :: GameState -> Int -> GameState
skillAttackPlayer1 game damage =
    GameState player1 newPlayer2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newStat = (stats player2)
                    { hp = getHp player2 - damage }

        newPlayer2 = player2 {stats = newStat}

        newRound = runde game
        newTurn = 2


skillAttackPlayer2 :: GameState -> Int -> GameState
skillAttackPlayer2 game damage =
    GameState newPlayer1 player2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newStat = (stats player1)
                    { hp = getHp player1 - damage }

        newPlayer1 = player1 {stats = newStat}

        newRound = runde game + 1
        newTurn = 1

skillBuffDef :: GameState -> Int -> Int -> GameState
skillBuffDef game amount duration
    | turn game == 1 = buffPlayer1 game amount
    | turn game == 2 = buffPlayer2 game amount
    | otherwise = game

buffPlayer1 :: GameState -> Int -> GameState
buffPlayer1 game amount =
    GameState newPlayer1 player2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newStat = (stats player1)
                    { def = getDef player1 + amount }

        newPlayer1 = player1 {stats = newStat}

        newRound = runde game
        newTurn = 2


buffPlayer2 :: GameState -> Int -> GameState
buffPlayer2 game amount =
    GameState player1 newPlayer2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newStat = (stats player2)
                    { def = getDef player2 + amount }

        newPlayer2 = player2 {stats = newStat}

        newRound = runde game + 1
        newTurn = 1

skillHeal :: GameState -> Int -> GameState
skillHeal game amount
    | turn game == 1 = healPlayer1 game amount
    | turn game == 2 = healPlayer2 game amount
    | otherwise = game


healPlayer1 :: GameState -> Int -> GameState
healPlayer1 game amount =
    GameState newPlayer1 player2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newHp = min (getMaxHp player1) (getHp player1 + amount)

        newStat = (stats player1)
                    { hp = newHp }

        newPlayer1 = player1 {stats = newStat}

        newRound = runde game
        newTurn = 2


healPlayer2 :: GameState -> Int -> GameState
healPlayer2 game amount =
    GameState player1 newPlayer2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newHp = min (getMaxHp player2) (getHp player2 + amount)

        newStat = (stats player2)
                    { hp = newHp }

        newPlayer2 = player2 {stats = newStat}

        newRound = runde game + 1
        newTurn = 1

skillMana :: GameState -> Int -> GameState
skillMana game amount
    | turn game == 1 = manaPlayer1 game amount
    | turn game == 2 = manaPlayer2 game amount
    | otherwise = game


manaPlayer1 :: GameState -> Int -> GameState
manaPlayer1 game amount =
    GameState newPlayer1 player2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newMp = min (getMaxMp player1) (getMp player1 + amount)

        newStat = (stats player1)
                    { mp = newMp }

        newPlayer1 = player1 {stats = newStat}

        newRound = runde game
        newTurn = 2


manaPlayer2 :: GameState -> Int -> GameState
manaPlayer2 game amount =
    GameState player1 newPlayer2 newRound newTurn MainMenu
    where
        player1 = p1 game
        player2 = p2 game

        newMp = min (getMaxMp player2) (getMp player2 + amount)


        newStat = (stats player2)
                    { mp = newMp }

        newPlayer2 = player2 {stats = newStat}

        newRound = runde game + 1
        newTurn = 1

paySkillCost :: Charakter -> Skill -> Charakter
paySkillCost spieler skill =
    let
        newMp = getMp spieler - getSkillCost skill
        newStat = (stats spieler) { mp = newMp }
    in
        spieler { stats = newStat }
-- =======================================


-- =======================================
-- Game Action ------------------------
---------------------------------------

calculateDamage :: Charakter -> Charakter -> Int
calculateDamage attacker defender = max 1 (getAtt attacker - getDef defender)

getBlockName :: Charakter -> String
getBlockName spieler =
    case getBlockSkill spieler of
        Just skill -> nameSkill skill
        Nothing -> "No Block"

currentPlayer :: GameState -> Charakter
currentPlayer game
    | turn game == 1 = p1 game
    | otherwise = p2 game

canUseSkill :: Charakter -> Skill -> Bool
canUseSkill spieler skill = getMp spieler >= getSkillCost skill

isAlive :: Charakter -> Bool
isAlive sp = getHp sp > 0

gameOver :: GameState -> Bool
gameOver game = not (isAlive (p1 game) ) || not (isAlive (p2 game) )
-- =======================================