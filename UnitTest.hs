module UnitTest where

import Types
import Logic



-- ======================================================
-- Test Cases
-- ======================================================
testPlayerCreation :: Bool
testPlayerCreation =
    let
        spieler = erstelleSpieler "Test" Magier
    in
        getHp spieler == 2500 &&
        getMaxHp spieler == 2500 &&
        getMp spieler == 5000 &&
        getMaxMp spieler == 5000


testHealLimit :: Bool
testHealLimit =
    let
        spieler1 = erstelleSpieler "Test" Magier
        spieler2 = erstelleSpieler "Enemy" Schwertkämpfer

        game = erstelleSpiel spieler1 spieler2

        damagedPlayer =
            spieler1
            { stats = (stats spieler1)
                { hp = 1000 }
            }

        damagedGame = game
            { p1 = damagedPlayer
            }

        newGame = skillHeal damagedGame 10000

    in
        getHp (p1 newGame) == 2500


testManaLimit :: Bool
testManaLimit =
    let
        spieler1 = erstelleSpieler "Test" Magier
        spieler2 = erstelleSpieler "Enemy" Schwertkämpfer

        game = erstelleSpiel spieler1 spieler2

        lowManaPlayer =
            spieler1
            { stats = (stats spieler1)
                { mp = 100 }
            }

        lowManaGame = game
            { p1 = lowManaPlayer
            }

        newGame = skillMana lowManaGame 10000

    in
        getMp (p1 newGame) == 5000


testSkillCost :: Bool
testSkillCost =
    let
        spieler1 = erstelleSpieler "Mage" Magier
        spieler2 = erstelleSpieler "Enemy" Schwertkämpfer

        game = erstelleSpiel spieler1 spieler2

        Just skill = getSkill spieler1 1

        newGame = useSkill game skill

    in
        getMp (p1 newGame) == 4880


testAttack :: Bool
testAttack =
    let
        spieler1 = erstelleSpieler "Mage" Magier
        spieler2 = erstelleSpieler "Enemy" Schwertkämpfer

        game = erstelleSpiel spieler1 spieler2

        oldHp = getHp spieler2

        newGame = attack game

    in
        getHp (p2 newGame) < oldHp

testBuffDef :: Bool
testBuffDef =
    let
        spieler1 = erstelleSpieler "Tank" Schwertkämpfer
        spieler2 = erstelleSpieler "Enemy" Magier

        game = erstelleSpiel spieler1 spieler2

        oldDef = getDef spieler1

        buffSkill = Skill "Test Buff" (Buff Def 200 2) (Cost 0) 0

        newGame = useSkill game buffSkill

    in
        getDef (p1 newGame) == oldDef + 200

testSkillAttack :: Bool
testSkillAttack =
    let
        spieler1 = erstelleSpieler "Mage" Magier
        spieler2 = erstelleSpieler "Enemy" Schwertkämpfer

        game = erstelleSpiel spieler1 spieler2

        fireball = Skill "Feuerball" (Attack 700) (Cost 120) 0

        newGame = useSkill game fireball

    in
        getHp (p2 newGame) == 4300

testSkillNoMana :: Bool
testSkillNoMana =
    let
        spieler1 = erstelleSpieler "Mage" Magier
        spieler2 = erstelleSpieler "Enemy" Schwertkämpfer

        lowManaPlayer =
            spieler1
            { stats = (stats spieler1)
                { mp = 50 }
            }

        game = erstelleSpiel lowManaPlayer spieler2

        fireball = Skill "Feuerball" (Attack 700) (Cost 120) 0

    in
        not (canUseSkill lowManaPlayer fireball)

testMaxStats :: Bool
testMaxStats =
    let
        spieler = erstelleSpieler "Mage" Magier
    in
        getHp spieler <= getMaxHp spieler &&
        getMp spieler <= getMaxMp spieler

-- ======================================================


runTests :: IO ()
runTests = do
    putStrLn ("Player Creation: " ++ show testPlayerCreation)
    putStrLn ("Heal Limit: " ++ show testHealLimit)
    putStrLn ("Mana Limit: " ++ show testManaLimit)
    putStrLn ("Skill Cost: " ++ show testSkillCost)
    putStrLn ("Attack: " ++ show testAttack)
    putStrLn ("Defence Buff: " ++ show testBuffDef)
    putStrLn ("Skill Attack: " ++ show testSkillAttack)
    putStrLn ("No Mana: " ++ show testSkillNoMana)
    putStrLn ("Max Stats: " ++ show testMaxStats)