{-
4. Из заданного html-файла в новый файл выписать все подзаголовки вида <h3>Текст заголовка</h3>
(h может быть и заглавной, цифры от 1 до 6)
Один заголовок в одну строку выходного файла.
-}


import GHC.IO.Encoding
import Text.Regex.Posix

f4 :: String -> [String]
f4 s = [t | [_,n,t,m] <- s =~ "<[hH]([1-6])>([^<]*)</[hH]([1-6])>" :: [[String]], n == m]

main = do
    setLocaleEncoding utf8
    s <- readFile "L1.html"
    writeFile "headings.txt" (unlines (f4 s))
    print(f4 "<h3>ABC</h3>" == ["ABC"])