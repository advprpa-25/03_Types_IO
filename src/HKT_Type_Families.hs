{-# LANGUAGE TypeFamilies #-}

import Data.Kind (Type)

newtype Identity a = Identity a

type family Unwrap (f :: Type -> Type) (a :: Type) :: Type where
  Unwrap Identity a = a
  Unwrap f a = f a -- default case

data Person (f :: Type -> Type) = MkPerson {nr :: Int, name :: Unwrap f String, email :: Unwrap f String}

a :: Person Maybe
a = MkPerson 12 (Just "Daniel") Nothing

b :: Person []
b = MkPerson 13 ["Peter", "Daniel"] []

c :: Person Identity
c = MkPerson 12 "Daniel" "dk@bla.ch"
