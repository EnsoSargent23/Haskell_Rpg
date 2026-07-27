module Types where

data GameState = GameState
                {
                    p1      :: Charakter,
                    p2      :: Charakter,
                    runde   :: Int,
                    turn    :: Int
                }
                deriving Show

data Charakter = Spieler
                {
                    name     :: String,
                    beruf    :: Beruf ,
                    level    :: Int,
                    stats    :: Statistic,
                    skills   :: Skills,
                    cooldowns :: [Cooldown]
                }
                deriving Show

data Beruf =      Schwertkämpfer
                | Bogenschütze
                | Magier
                deriving Show

data Statistic = Statistic
                {
                    att :: Int,
                    def :: Int,
                    hp :: Int,
                    mp :: Int
                }
                deriving Show

data Skills = Skills [Skill] deriving Show

data Skill = Skill
                {
                    nameSkill        :: String,
                    effect         :: Skilltype,
                    cost        :: Cost,
                    cooldown    :: Int
                }
                deriving Show

data Skilltype =      Attack Int
                    | Buff
                        {
                            stat       :: StatType,
                            amount    :: Int,
                            duration  :: Int
                        }
                    | Heal Int
                    | Mana Int
                    deriving Show

data StatType =   Att
                | Def
                | Hp
                | Mp
                deriving Show

data Cost      =      Cost Int
                    deriving Show

data Cooldown = Cooldown
                {
                    skillName :: String,
                    rounds    :: Int
                }
                deriving Show