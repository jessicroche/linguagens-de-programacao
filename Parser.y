{
module Parser where
import Lexer 
}

%name parser
%tokentype { Token }
%error { parseError }

%token 
    num     { TokNum $$ }
    '+'     { TokSum }
    '*'     { TokMult }
    '('     { TokOpenPar }
    ')'     { TokClosePar }
    '-'     { TokSub }
    '/'     { TokDiv }
    '=='    { TokEqual }
    '!='    { TokDiff }
    '&&'    { TokAnd }
    '||'    { TokOr }
    '>'     { TokMaior }
    '>='    { TokMaiorIgual}
    '<'     { TokMenor }
    '<='    { TokMenorIgual }
    '!'     { TokNot }
    'if'    { TokIf }
    'then'  { TokThen }
    'else'  { TokElse }
    'true'  { TokTrue }
    'false' { TokFalse }
    var     { TokVar $$ }
    'lam'   { TokLam }
    'let'   { TokLet }
    ':'     { TokColon }
    '.'     { TokDot }
    '->'    { TokArrow }
    'Int'   { TokTInt }
    'Bool'  { TokTBool }
    '='     { TokAssign }
    'in'    { TokIn }
    ','     { TokComma }
    'fst'   { TokFst }
    'snd'   { TokSnd }


%right '.' 'else' 'in'
%left '||'
%left '&&'
%left '=='
%left '!='
%left '>'
%left '<'
%left '>='
%left '<='
%left '+' '-'
%left '*' '/'
%left '!' 'fst' 'snd'
%right '->'
%nonassoc num var 'true' 'false' '(' 'lam' 'if' 'let'
%left APP

%% 

Exp : num               { Num $1 }
    | Exp '+' Exp       { Sum $1 $3 }
    | Exp '*' Exp       { Mult $1 $3 }
    | Exp '-' Exp       { Sub $1 $3 }
    | Exp '/' Exp       { Div $1 $3 }
    | Exp '==' Exp       { Equal $1 $3 }
    | '(' Exp ')'       { $2 }
    | Exp '&&' Exp      { And $1 $3 }
    | '!' Exp            { Not $2 }
    | Exp '||' Exp      { Or $1 $3 }
    | Exp '!=' Exp      { Diff $1 $3 }
    | Exp '>' Exp       { Maior $1 $3 }
    | Exp '<' Exp       { Menor $1 $3 }
    | Exp '>=' Exp      { MaiorIgual $1 $3 }
    | Exp '<=' Exp      { MenorIgual $1 $3 }
    | 'if' Exp 'then' Exp 'else' Exp {If $2 $4 $6}
    | 'true'  { Boolean True }
    | 'false' { Boolean  False }
    | var { Var $1 }
    | 'lam' var ':' Ty '.' Exp   { Lam $2 $4 $6 }
    | Exp Exp %prec APP          { App $1 $2 }
    | 'let' var '=' Exp 'in' Exp   { Let $2 $4 $6 }
    | '(' Exp ',' Exp ')'   { Tuple $2 $4 }
    | 'fst' Exp             { Fst $2 }
    | 'snd' Exp             { Snd $2 }
    
Ty : 'Int'          { TInt }
   | 'Bool'         { TBool }
   | Ty '->' Ty     { TFun $1 $3 }
   | '(' Ty ')'     { $2 }
   | '(' Ty ',' Ty ')'  { TTuple $2 $4 }

{ 
parseError :: [Token] -> a 
parseError _ = error "Erro sintatico!"
}
