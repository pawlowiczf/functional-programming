polarToCartesian :: Floating a => (a,a) -> (a,a) 
polarToCartesian (r, phi) = (r * cos phi, r * sin phi)

-- type CartesianCoord' a = (a,a)
-- type PolarCoord' a = (a,a) 

-- polarToCartesian' :: Floating a => PolarCoord' a -> CartesianCoord' a 
-- polarToCartesian' (r, phi) = (r * cos phi, r * sin phi)

-- Wprowadzając type ... nie zyskujemy za dużo, zmienia się jedynie typ funkcji,
-- przez co widzimy, jakie inputy przyjmuje funkcja 


newtype CartesianCoord a = MkCartesianCoord (a,a) deriving Show
newtype PolarCoord     a = MkPolarCoord (a,a) deriving Show

polarToCartesian' :: Floating a => PolarCoord a -> CartesianCoord a 
polarToCartesian' ( MkPolarCoord (r, phi) ) = MkCartesianCoord (r * cos phi, r * sin phi)


type Name    = String 
type Surname = String 
type Address = String 
newtype PersonInfo = Person (Name, Surname, Address)

personInfoToString :: PersonInfo -> String 
personInfoToString (Person (name, surname, address ) ) = name ++ " " ++ surname ++ " " ++ address

