-- Dwie liczby calkowite na standardowe wejscie (typ String), dodaje je i zwraca ich sume

main = interact $ show . sum . map read . words 


-- words: dzieli Stringa do tablicy na podstawie spacji 
-- read: Read a => String -> a (specify the result type of Read, u can convert string to that type) np. (read "5") :: Int 
-- map: 
-- show: Show a => a -> String (zamienia dowolny typ na Stringa)
-- np. show $ sum $ map read $ words "1 2"
