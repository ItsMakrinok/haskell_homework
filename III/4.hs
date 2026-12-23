{-
4. Из заданного html-файла в новый файл выписать все подзаголовки вида <h3>Текст заголовка</h3>
(h может быть и заглавной, цифры от 1 до 6)
Один заголовок в одну строку выходного файла.
-}

{-# LANGUAGE OverloadedStrings #-}
import qualified Data.ByteString.Char8 as B
import Text.Regex.Posix

f4 s = [B.unwords (filter (not . B.null) (B.splitWith (<= ' ') t)) |
        [_,n,_,t,m] <- B.unwords (B.lines s) =~ pattern :: [[B.ByteString]], n == m]
    where pattern = "<[hH]([1-6])([[:space:]]+[^>]*)?>([^<]*)</[hH]([1-6])>" :: B.ByteString

main = do
    s <- B.readFile "L1.html"
    B.writeFile "headings.txt" (B.unlines (f4 s))
    print(f4 "<h2>First\n  heading</h2><H1>Second</H1>" == ["First heading","Second"])
