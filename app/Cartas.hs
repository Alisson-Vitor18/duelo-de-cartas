module Cartas where

data Habilidade
    = TiroPreciso
    | CancaoRevigorante
    | Maldicao
    | GolpeDevastador
    | SoproDeFogo
    | AtaqueFurtivo
    | Mordida
    | PancadaBrutal
    | Regeneracao
    | PosturaDefensiva
    deriving (Show, Eq)

data Carta = Carta
    { nomeCarta     :: String
    , vida          :: Int
    , ataque        :: Int
    , defesa        :: Int
    , arquivoImagem :: FilePath
    , habilidadeCarta :: Habilidade
    } deriving (Show, Eq)

cartas :: [Carta]
cartas =
    [ Carta "Arqueiro" 20 14 12 "assets/cartas/Carta Arqueiro.png" TiroPreciso
    , Carta "Bardo" 20 8 8 "assets/cartas/Carta Bardo.png" CancaoRevigorante
    , Carta "Bruxa" 20 20 10 "assets/cartas/Carta Bruxa.png" Maldicao
    , Carta "Chuchulo" 60 35 40 "assets/cartas/Carta Chuchulo.png" GolpeDevastador
    , Carta "Dragao" 80 30 50 "assets/cartas/Carta Dragão.png" SoproDeFogo
    , Carta "Goblin" 15 14 12 "assets/cartas/Carta Goblin.png" AtaqueFurtivo
    , Carta "Lobo" 15 10 10 "assets/cartas/Carta Lobo.png" Mordida
    , Carta "Ogro" 45 20 20 "assets/cartas/Carta Ogro.png" PancadaBrutal
    , Carta "Slime" 25 10 14 "assets/cartas/Carta Slime.png" Regeneracao
    , Carta "Soldado" 20 15 20 "assets/cartas/Carta Soldado.png" PosturaDefensiva
    ]