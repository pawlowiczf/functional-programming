-- Na wejsciu dlugosc tablicy i liczby, ktore symbolizuja elementy listy. Trzeba znalezc ich sume. np. 3 1 2 3 powinno zwrocic 6 

main = interact $ show . sum . map read . tail . words