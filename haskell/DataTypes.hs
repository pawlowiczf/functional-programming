data Calculation = 
    Add Int Int | Sub Int Int | Mul Int Int | Div Int Int 
-- -- --

calc ( Add x y ) = x + y
calc ( Sub x y ) = x - y
calc ( Mul x y ) = x * y 
calc ( Div x y ) = div x y 

data Tree a = Leaf | Node (Tree a) a (Tree a)

main :: IO ()
main = do

    let x = 3
    let y = 5 
    print( calc (Add x y) )

    let root = Node (Node Leaf 1 Leaf) 2 (Node ( Node Leaf 3 Leaf) 4 Leaf )

    print 1