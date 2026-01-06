import Data.List

mergeTwoArrays [] rightSorted = rightSorted 
mergeTwoArrays leftSorted []  = leftSorted 

mergeTwoArrays (x:xs) (y:ys) 
    | x < y = x : mergeTwoArrays xs (y:ys)
    | otherwise = y : mergeTwoArrays (x:xs) ys
-- 

mergeSort []    = []
mergeSort [x]   = [x]
mergeSort array = mergeTwoArrays leftSorted rightSorted
    where middle = ( length array ) `div` 2
          leftSorted  = mergeSort $ take middle array 
          rightSorted = mergeSort $ drop middle array 
--

check arr1 arr2
    | arr1 == arr2 = print "True"
    | otherwise = print "False"
--

main :: IO()
main = do 
    
    let array = [-3, 5, 2, -6, 16, 4]
    --print ( mergeSort array )
    check (mergeSort array) (sort array) 

    let array = [28, 100, 38, 1, 97, 17, 2, 98, 49, 6, 25, 47, 34, 43, 33, 19, 2, 26, 57, 45]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [40, 68, 88, 0, 9, 30, 33, 81, 32, 61, 58, 3, 90, 51, 8, 62, 28, 11, 23, 86]   
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [33, 33, 40, 22, 65, 74, 5, 48, 73, 52, 53, 34, 47, 39, 97, 71, 62, 4, 44, 71]  
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [18, 13, 25, 4, 0, 33, 35, 76, 63, 37, 35, 75, 86, 75, 94, 43, 16, 32, 80, 41]  
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [49, 15, 80, 3, 63, 0, 55, 4, 73, 97, 30, 1, 17, 5, 23, 15, 42, 85, 79, 87]   
    --print (mergeSort array) 
    check (mergeSort array) (sort array)  

    let array = [68, 4, 98, 96, 96, 54, 79, 9, 24, 13, 86, 32, 83, 5, 31, 74, 51, 100, 19, 47]  
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [52, 87, 69, 97, 79, 24, 75, 21, 43, 63, 88, 31, 53, 23, 73, 43, 58, 86, 70, 26]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [94, 18, 0, 44, 21, 32, 51, 6, 14, 61, 35, 100, 49, 63, 26, 85, 93, 51, 76, 49]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [100, 14, 68, 49, 43, 4, 17, 17, 86, 17, 83, 84, 24, 74, 1, 0, 5, 35, 59, 14]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [21, 77, 60, 100, 53, 44, 13, 88, 27, 94, 86, 80, 20, 65, 28, 94, 45, 4, 33, 44]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [62, 43, 11, 61, 67, 14, 50, 85, 89, 15, 42, 17, 82, 83, 65, 73, 99, 13, 62, 81]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [21, 20, 40, 4, 50, 34, 10, 65, 73, 16, 41, 71, 72, 100, 49, 19, 32, 14, 22, 30]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [72, 90, 95, 51, 71, 77, 69, 93, 80, 22, 52, 29, 11, 23, 6, 10, 21, 24, 72, 98]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [23, 83, 100, 7, 33, 81, 39, 57, 61, 85, 75, 83, 93, 67, 47, 45, 94, 62, 25, 53]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    let array = [53, 19, 21, 27, 53, 59, 56, 94, 15, 56, 70, 57, 88, 68, 75, 94, 75, 19, 69, 49]
    --print (mergeSort array)
    check (mergeSort array) (sort array) 

    