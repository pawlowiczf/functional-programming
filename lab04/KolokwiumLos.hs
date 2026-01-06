-- Zad. 1
data Foo a = MkFoo {value :: a, name :: String} 

instance Show a => Show (Foo a) where 
    show ( MkFoo {value = v, name = n} ) = "Foo " ++ show n ++ " with " ++ show v 
-- 


-- Zad. 2
-- data Tree a = Node (Tree a) a (Tree a) | Leaf a 

-- toList :: Tree a -> [a] 
-- toList (Leaf x) = [x]
-- toList (Node left x right) = toList left ++ [x] ++ toList right

-- Zad. 3
data Tree a = Node (Tree a) a (Tree a) | Leaf 

toSqr :: Num a => Tree a -> a 
toSqr Leaf = 0
toSqr (Node leftPart x rightPart) = x^2 + toSqr leftPart + toSqr rightPart 

-- Zad. 4

newtype Box a = MkBox {valueInside :: a} 
instance Show a => Show (Box a) where 
    show (MkBox {valueInside = v} ) = "Box with " ++ show v 
--

-- Zad. 5
data Data = Data { first :: String, second :: String} 

-- Zad. 6 

data T1 a b = B (a,b) | A
instance Eq (T1 a b) where 
    (==) (B (a1,b1)) (B (a2,b2) ) = a1 == a2 && b1 == b2 
    (==) A A = True 
    (==) _ _ = False 
-- 

-- Zad. 7 
-- porządek rosnący 

data BST a = EmptyBST | Node a (BST a) (Bst a) 

isElemOfBST :: Ord => BST a -> a -> Bool 
isElemOfBST _ EmptyBST = False 
isElemOfBST value (Node key leftPart rightPart)
    | value == key = True 
    | key < value = isElemOfBST value rightPart 
    | otherwise   = isElemOfBST value leftPart 
--
