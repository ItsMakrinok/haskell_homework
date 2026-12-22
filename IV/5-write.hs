import Person

main = writeFile "person2.txt" (unlines [
    "name = " ++ show (name p1),
    "age = " ++ show (age p1),
    "weight = " ++ show (weight p1)])