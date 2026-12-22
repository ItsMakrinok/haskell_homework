{-

1. В заданном html-файле посчитать количество символов "<" (что примерно соответствует числу тэгов).
-}

import GHC.IO.Encoding

f1 s = length (filter (== '<') s)

main = do
    setLocaleEncoding utf8
    s <- readFile "L1.html"
    print(f1 s)
    print(f1 "<a></a>" == 2)
