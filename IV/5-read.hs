import Person

readPerson s = Person (read (f "name")) (read (f "age")) (read (f "weight"))
    where f key = head [tail b | line <- lines s,
                        let (a,b) = break (== '=') line,
                        words a == [key]]

main = do
    s <- readFile "person2.txt"
    let p2 = readPerson s
    print(p2)
    print(p1 == p2)
    print(p1 == readPerson (unlines (reverse (lines s))))