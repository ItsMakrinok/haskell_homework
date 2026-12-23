{-
7*. Для рациональных чисел вида (m % n) из модуля Data.Ratio организовать список цифр после запятой в десятичной записи так, чтобы функции вида take n list могли выводить первые n цифр.
-}

import Data.Ratio

digits q = f (abs (numerator q) `mod` d)
    where
        d = denominator q
        f r = let (x,y) = (10*r) `divMod` d
              in x : f y

main = do
    print(take 10 (digits (1 % 7)))
    print(take 10 (digits (3 % 8)))
    print(take 10 (digits ((-7) % 4)))
