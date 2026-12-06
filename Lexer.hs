module Lexer where 

import Data.Char (isDigit, isSpace, isAlpha, isAlphaNum)
type Id =  String

data Token = TokNum Int 
           | TokSum
           | TokMult
           | TokOpenPar
           | TokClosePar
           | TokSub
           | TokDiv
           | TokEqual
           | TokDiff
           | TokAnd
           | TokOr
           | TokMaior
           | TokMaiorIgual
           | TokMenor
           | TokMenorIgual
           | TokNot 
           | TokIf 
           | TokThen
           | TokElse
           | TokTrue
           | TokFalse
           | TokVar String
           | TokLam
           | TokLet
           | TokColon
           | TokDot
           | TokArrow
           | TokTInt
           | TokTBool
           | TokIn
           | TokAssign
           | TokComma
           | TokFst
           | TokSnd


           deriving (Show, Eq)

data Expr = Num Int 
          | Boolean Bool
          | Sum Expr Expr 
          | Mult Expr Expr 
          | Sub Expr Expr
          | Div Expr Expr
          | Equal Expr Expr
          | If Expr Expr Expr
          | Var Id
          | Lam Id Ty Expr
          | App Expr Expr
          | Diff Expr Expr
          | And Expr Expr
          | Or Expr Expr
          | Not Expr
          | Maior Expr Expr
          | Menor Expr Expr
          | MaiorIgual Expr Expr
          | MenorIgual Expr Expr
          | Let Id Expr Expr
          | Tuple Expr Expr
          | Fst Expr
          | Snd Expr

          deriving (Show, Eq)

data Ty = TInt
        | TBool
        | TFun Ty Ty
        | TTuple Ty Ty

        deriving (Show, Eq)

lexer :: String -> [Token]
lexer [] = []
lexer ('+':cs) = TokSum : lexer cs 
lexer ('*':cs) = TokMult : lexer cs
lexer ('(':cs) = TokOpenPar : lexer cs
lexer (')':cs) = TokClosePar : lexer cs
lexer ('-':'>':cs) = TokArrow : lexer cs
lexer ('-':cs) = TokSub : lexer cs
lexer ('/':cs) = TokDiv : lexer cs
lexer (':':cs) = TokColon : lexer cs
lexer ('.':cs) = TokDot : lexer cs 
lexer (',':cs) = TokComma : lexer cs
lexer ('=':'=':cs) = TokEqual : lexer cs
lexer ('=':cs) = TokAssign : lexer cs     
lexer ('!':'=':cs) = TokDiff : lexer cs
lexer ('&':'&':cs) = TokAnd : lexer cs
lexer ('|':'|':cs) = TokOr : lexer cs
lexer ('<':'=':cs) = TokMenorIgual : lexer cs
lexer ('>':'=':cs) = TokMaiorIgual : lexer cs
lexer ('>':cs) = TokMaior : lexer cs
lexer ('<':cs) = TokMenor : lexer cs
lexer ('!':cs) = TokNot : lexer cs
lexer (c:cs) | isSpace c = lexer cs 
             | isDigit c = lexNum (c:cs)
             | isAlpha c = lexId (c:cs) 
             | otherwise = error ("Erro lexico: caracter invalido '" ++ [c] ++ "'")

lexNum :: String -> [Token]
lexNum cs = case span isDigit cs of 
              (numStr, rest) -> TokNum (read numStr) : lexer rest 

lexId :: String -> [Token]
lexId cs = case span isAlphaNum cs of
              ("lam", rest)   -> TokLam : lexer rest
              ("let", rest)   -> TokLet : lexer rest
              ("in", rest)    -> TokIn : lexer rest
              ("if", rest)    -> TokIf : lexer rest
              ("then", rest)  -> TokThen : lexer rest
              ("else", rest)  -> TokElse : lexer rest
              ("true", rest)  -> TokTrue : lexer rest
              ("false", rest) -> TokFalse : lexer rest
              ("Int", rest)   -> TokTInt : lexer rest
              ("Bool", rest)  -> TokTBool : lexer rest
              ("fst", rest)   -> TokFst : lexer rest
              ("snd", rest)   -> TokSnd : lexer rest
              (name, rest)    -> TokVar name : lexer rest

-- App (Lam "x" (Sum(Var "x") (Num 2)))(Num 10)
-- subst( Sum (Var "x") (Num 2) "x") (Num 10)