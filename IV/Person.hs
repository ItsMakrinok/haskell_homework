module Person where

data Person = Person {
    name :: String,
    age :: Int,
    weight :: Double
} deriving (Eq, Show, Read)

p1 :: Person
p1 = Person "Harry Potter" 11 35.0
