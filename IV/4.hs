import Person

main = do
    s <- readFile "person.txt"
    let p2 = read s :: Person
    print(p2)
    print(p1 == p2)