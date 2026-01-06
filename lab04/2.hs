-- Algebraiczne typy danych: product, sum types, record syntax

data CartInt2DVec = MkCartInt2DVec Int Int 

xCoord :: CartInt2DVec -> Int 
xCoord (MkCartInt2DVec x _) = x 

yCoord :: CartInt2DVec -> Int 
yCoord (MkCartInt2DVec _ y) = y 


data Cart2DVec a = MkCart2DVec a a 

xCoord' :: Cart2DVec a -> a 
xCoord' ( MkCart2DVec x _ ) = x

yCoord' :: Cart2DVec a -> a
yCoord' ( MkCart2DVec _ y ) = y

-- Rekordy:

data Cart2DVec'' a = MkCart2DVec'' {x :: a, y :: a}

xCoord'' :: Cart2DVec'' a -> a 
xCoord'' ( MkCart2DVec'' {x = xVal, y = _} ) = xVal 

yCoord'' :: Cart2DVec'' a -> a 
yCoord'' ( MkCart2DVec'' {y = yVal, x = _} ) = yVal 

-- Struktury: 

data List a = EmptyL | Cons a (List a) deriving Show 

head' :: List a -> a 
head' EmptyL = error "head': the empty list has no head"
head' (Cons x xs) = x 


data ThreeColors = Blue | White | Red 
type ActorName = String 

leadingActor :: ThreeColors -> ActorName 
leadingActor Blue  = "Juliette Binoche"
leadingActor White = "Zbigniew Zamachowski"
leadingActor Red   = "Irene Jacob"


data TrafficLights = RedLight | YellowLight | GreenLight 
actionFor :: TrafficLights -> String 
actionFor RedLight    = "Stop"
actionFor YellowLight = "Slow down and stop"
actionFor GreenLight  = "Free to drive"

-- Struktura drzewiasta:

data Tree a = EmptyT | Node a (Tree a) (Tree a) deriving Show

rootValue :: Tree a -> a 
rootValue EmptyT = error "no root"
rootValue (Node value leftTree rightTree) = value 
