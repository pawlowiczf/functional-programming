-- Operator złożenia funkcji (.) + notacja point-free
import Data.List

sortDesc :: Ord a => [a] -> [a] 
sortDesc = reverse . sort 


are2FunsEqAt :: Eq a => (t -> a) -> (t -> a) -> [t] -> Bool 
are2FunsEqAt f g [] = True
are2FunsEqAt f g (x:xs)
    | f x /= g x = False 
    | otherwise = are2FunsEqAt f g xs 