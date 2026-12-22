{-
2. Открыть заданный html-файл построчно и сохранить каждую третью строку в новом файле, начиная с третьей.
-}

import GHC.IO.Encoding

f2 s = unlines [line | (i,line) <- zip [1..] (lines s), i `mod` 3 == 0]

main = do
    setLocaleEncoding utf8
    s <- readFile "L1.html"
    writeFile "lines.txt" (f2 s)
    print(f2 "a\nb\nc\nd\ne\nf" == "c\nf\n")