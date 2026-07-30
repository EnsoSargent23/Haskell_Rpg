module Types where

data GameState = GameState
                {
                    p1      :: Charakter,
                    p2      :: Charakter,
                    runde   :: Int,
                    turn    :: Int,
                    menu    :: MenuState
                }
                deriving Show

data MenuState =      MainMenu
                    | SkillMenu
                    | ItemMenu
                    deriving Show

data Charakter = Spieler
                {
                    name        :: String,
                    beruf       :: Beruf ,
                    level       :: Int,
                    stats       :: Statistic,
                    skills      :: Skills,
                    cooldowns   :: [Cooldown],
                    items       :: Items
                }
                deriving Show

data Beruf =      Schwertkämpfer
                | Bogenschütze
                | Magier
                | Waldläufer
                | Weiser
                | Dullahan
                | Gestaltwandler
                | Phönix
                deriving Show

data Statistic = Statistic
                {
                    att     :: Int,
                    def     :: Int,
                    hp      :: Int,
                    maxHp   :: Int,
                    mp      :: Int,
                    maxMp   :: Int
                }
                deriving Show

data Items = Items [Item] deriving Show

data Item = Item {
                    nameItem    :: String,
                    effectItem  :: Itemtype,
                    amountItem  :: Int
                 }
                 deriving Show

data Itemtype =   HpPot Int
                | MpPot Int
                | AttPot Int
                | DefPot Int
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

data StatType =
                      Att
                    | Def
                    | Hp
                    | Mp
                    | MaxHp
                    | MaxMp
                    deriving Show

data Cost      =      Cost Int
                    deriving Show

data Cooldown = Cooldown
                {
                    skillName :: String,
                    rounds    :: Int
                }
                deriving Show