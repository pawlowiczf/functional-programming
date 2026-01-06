data Temperature = C Float | F Float
    deriving (Show)

-- robimy dodatkowe przypadki dla nowych typow danych
instance Eq Temperature where 
    (==) (C n) (C m) = n == m
    (==) (F n) (F m) = n == m
    (==) (C c) (F f) = (1.8*c + 32) == f 
    (==) (F f) (C c) = (1.8*c + 32) == f 


main :: IO ()
main = do

    let n = C 0 
    let m = F 32 
    print( n == m )

    let n = C 18 
    let m = F 46 
    print( n == m )

    print n -- to dzieki deriving Show
