data Person = Person { name :: String, age :: Int }

greet person = "Hi " ++ name person 
welcome (Person n _) = "Welcome " ++ n

--------------------------------------

data Point = 
    D2 { x :: Int, y :: Int }
    | D3 { x :: Int, y :: Int, z :: Int }



main :: IO ()
main = do

    let studentA = Person { name = "Filip", age = 20 }
    let studentA = Person "Filip" 20
    print (name studentA)
    print (age  studentA)
    
    print ( greet studentA ) 
    print ( welcome studentA ) 

    let pointA = D2 3 4 
    print( x pointA )

    let pointB = D3 1 2 0
    print( z pointB )