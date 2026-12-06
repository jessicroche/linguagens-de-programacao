module TypeChecker where 

import Lexer

type Ctx = [(Id, Ty)]

inferType :: Ctx -> Expr -> Either String Ty 
inferType ctx (Num _) = Right TInt 
inferType ctx (Boolean _) = Right TBool 
inferType ctx (Sum e1 e2) = do 
    t1 <- inferType ctx e1 
    t2 <- inferType ctx e2 
    if t1 == TInt && t2 == TInt 
      then Right TInt 
      else Left "Erro: Soma exige dois inteiros"
-- Fazer para Mult (e os outros operadores)
inferType ctx (Equal e1 e2) = do 
    t1 <- inferType ctx e1
    t2 <- inferType ctx e2 
    if t1 == TInt && t2 == TInt 
      then Right TBool 
      else Left "Erro: Comparação exige dois inteiros"
inferType ctx (If e1 e2 e3) = do 
    tCond <- inferType ctx e1 
    tThen <- inferType ctx e2 
    tElse <- inferType ctx e3 
    if tCond /= TBool 
      then Left "Erro: a condição do 'if' deve ser Booleana"
      else if tThen /= tElse 
             then Left "Erro: Ramos do 'if' devem ter o mesmo tipo"
             else Right tThen 

-- LAMBDA
inferType ctx (Var x) = case lookup x ctx of
    Just t  -> Right t
    Nothing -> Left ("Erro: variável não definida: " ++ x)

inferType ctx (Lam x t body) = do
    tBody <- inferType ((x, t) : ctx) body
    Right (TFun t tBody)

inferType ctx (App e1 e2) = do
    t1 <- inferType ctx e1
    t2 <- inferType ctx e2
    case t1 of
      TFun tArg tRes -> if tArg == t2
                          then Right tRes
                          else Left "Erro: argumento com tipo errado"
      _ -> Left "Erro: só é possível aplicar uma função"

-- LET
inferType ctx (Let x e1 e2) = do
    t1 <- inferType ctx e1
    inferType ((x, t1) : ctx) e2      

-- TUPLAS
inferType ctx (Tuple e1 e2) = do
    t1 <- inferType ctx e1
    t2 <- inferType ctx e2
    Right (TTuple t1 t2)

inferType ctx (Fst e) = do
    t <- inferType ctx e
    case t of
      TTuple t1 _ -> Right t1
      _           -> Left "Erro: fst exige uma tupla"

inferType ctx (Snd e) = do
    t <- inferType ctx e
    case t of
      TTuple _ t2 -> Right t2
      _           -> Left "Erro: snd exige uma tupla"

    
typecheck :: Expr -> Expr 
typecheck e = case inferType [] e of 
                Right _  -> e 
                Left err -> error ("Type error: " ++ err)

       