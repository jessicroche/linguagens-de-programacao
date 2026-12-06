{-# OPTIONS_GHC -w #-}
module Parser where
import Lexer
import qualified Data.Array as Happy_Data_Array
import qualified Data.Bits as Bits
import Control.Applicative(Applicative(..))
import Control.Monad (ap)

-- parser produced by Happy Version 1.19.12

data HappyAbsSyn t4 t5
	= HappyTerminal (Token)
	| HappyErrorToken Int
	| HappyAbsSyn4 t4
	| HappyAbsSyn5 t5

happyExpList :: Happy_Data_Array.Array Int Int
happyExpList = Happy_Data_Array.listArray (0,347) ([288,3888,256,0,0,0,49152,32763,30,18,243,144,1944,1152,15552,0,0,0,0,0,0,0,0,256,0,16384,56832,63487,36864,36864,32775,65535,60,0,0,288,3888,2304,31104,18432,52224,16387,24578,30,18,243,144,1944,1152,15552,9216,58880,8193,12289,15,32777,121,72,972,576,7776,56832,62208,61440,40198,32775,57399,60,49596,487,32224,3903,61184,31225,30720,53187,49155,32347,30,18,243,1232,1944,1152,15552,13312,58881,1,0,0,32777,121,64,49152,0,32768,4097,0,48,0,0,0,0,65468,503,288,3888,4096,0,18436,52224,3,2,1536,0,2048,65264,1951,0,0,48128,59391,1,0
	])

{-# NOINLINE happyExpListPerState #-}
happyExpListPerState st =
    token_strs_expected
  where token_strs = ["error","%dummy","%start_parser","Exp","Ty","num","'+'","'*'","'('","')'","'-'","'/'","'=='","'!='","'&&'","'||'","'>'","'>='","'<'","'<='","'!'","'if'","'then'","'else'","'true'","'false'","var","'lam'","'let'","':'","'.'","'->'","'Int'","'Bool'","%eof"]
        bit_start = st * 35
        bit_end = (st + 1) * 35
        read_bit = readArrayBit happyExpList
        bits = map read_bit [bit_start..bit_end - 1]
        bits_indexed = zip bits [0..34]
        token_strs_expected = concatMap f bits_indexed
        f (False, _) = []
        f (True, nr) = [token_strs !! nr]

action_0 (6) = happyShift action_2
action_0 (9) = happyShift action_4
action_0 (21) = happyShift action_5
action_0 (22) = happyShift action_6
action_0 (25) = happyShift action_7
action_0 (26) = happyShift action_8
action_0 (27) = happyShift action_9
action_0 (28) = happyShift action_10
action_0 (4) = happyGoto action_3
action_0 _ = happyFail (happyExpListPerState 0)

action_1 (6) = happyShift action_2
action_1 _ = happyFail (happyExpListPerState 1)

action_2 _ = happyReduce_1

action_3 (6) = happyShift action_2
action_3 (7) = happyShift action_16
action_3 (8) = happyShift action_17
action_3 (9) = happyShift action_4
action_3 (11) = happyShift action_18
action_3 (12) = happyShift action_19
action_3 (13) = happyShift action_20
action_3 (14) = happyShift action_21
action_3 (15) = happyShift action_22
action_3 (16) = happyShift action_23
action_3 (17) = happyShift action_24
action_3 (18) = happyShift action_25
action_3 (19) = happyShift action_26
action_3 (20) = happyShift action_27
action_3 (21) = happyShift action_5
action_3 (22) = happyShift action_6
action_3 (25) = happyShift action_7
action_3 (26) = happyShift action_8
action_3 (27) = happyShift action_9
action_3 (28) = happyShift action_10
action_3 (35) = happyAccept
action_3 (4) = happyGoto action_15
action_3 _ = happyFail (happyExpListPerState 3)

action_4 (6) = happyShift action_2
action_4 (9) = happyShift action_4
action_4 (21) = happyShift action_5
action_4 (22) = happyShift action_6
action_4 (25) = happyShift action_7
action_4 (26) = happyShift action_8
action_4 (27) = happyShift action_9
action_4 (28) = happyShift action_10
action_4 (4) = happyGoto action_14
action_4 _ = happyFail (happyExpListPerState 4)

action_5 (6) = happyShift action_2
action_5 (9) = happyShift action_4
action_5 (21) = happyShift action_5
action_5 (22) = happyShift action_6
action_5 (25) = happyShift action_7
action_5 (26) = happyShift action_8
action_5 (27) = happyShift action_9
action_5 (28) = happyShift action_10
action_5 (4) = happyGoto action_13
action_5 _ = happyFail (happyExpListPerState 5)

action_6 (6) = happyShift action_2
action_6 (9) = happyShift action_4
action_6 (21) = happyShift action_5
action_6 (22) = happyShift action_6
action_6 (25) = happyShift action_7
action_6 (26) = happyShift action_8
action_6 (27) = happyShift action_9
action_6 (28) = happyShift action_10
action_6 (4) = happyGoto action_12
action_6 _ = happyFail (happyExpListPerState 6)

action_7 _ = happyReduce_17

action_8 _ = happyReduce_18

action_9 _ = happyReduce_19

action_10 (27) = happyShift action_11
action_10 _ = happyFail (happyExpListPerState 10)

action_11 (30) = happyShift action_42
action_11 _ = happyFail (happyExpListPerState 11)

action_12 (6) = happyShift action_2
action_12 (7) = happyShift action_16
action_12 (8) = happyShift action_17
action_12 (9) = happyShift action_4
action_12 (11) = happyShift action_18
action_12 (12) = happyShift action_19
action_12 (13) = happyShift action_20
action_12 (14) = happyShift action_21
action_12 (15) = happyShift action_22
action_12 (16) = happyShift action_23
action_12 (17) = happyShift action_24
action_12 (18) = happyShift action_25
action_12 (19) = happyShift action_26
action_12 (20) = happyShift action_27
action_12 (21) = happyShift action_5
action_12 (22) = happyShift action_6
action_12 (23) = happyShift action_41
action_12 (25) = happyShift action_7
action_12 (26) = happyShift action_8
action_12 (27) = happyShift action_9
action_12 (28) = happyShift action_10
action_12 (4) = happyGoto action_15
action_12 _ = happyFail (happyExpListPerState 12)

action_13 (6) = happyShift action_2
action_13 (9) = happyShift action_4
action_13 (22) = happyShift action_6
action_13 (25) = happyShift action_7
action_13 (26) = happyShift action_8
action_13 (27) = happyShift action_9
action_13 (28) = happyShift action_10
action_13 (4) = happyGoto action_15
action_13 _ = happyReduce_9

action_14 (6) = happyShift action_2
action_14 (7) = happyShift action_16
action_14 (8) = happyShift action_17
action_14 (9) = happyShift action_4
action_14 (10) = happyShift action_40
action_14 (11) = happyShift action_18
action_14 (12) = happyShift action_19
action_14 (13) = happyShift action_20
action_14 (14) = happyShift action_21
action_14 (15) = happyShift action_22
action_14 (16) = happyShift action_23
action_14 (17) = happyShift action_24
action_14 (18) = happyShift action_25
action_14 (19) = happyShift action_26
action_14 (20) = happyShift action_27
action_14 (21) = happyShift action_5
action_14 (22) = happyShift action_6
action_14 (25) = happyShift action_7
action_14 (26) = happyShift action_8
action_14 (27) = happyShift action_9
action_14 (28) = happyShift action_10
action_14 (4) = happyGoto action_15
action_14 _ = happyFail (happyExpListPerState 14)

action_15 (4) = happyGoto action_15
action_15 _ = happyReduce_21

action_16 (6) = happyShift action_2
action_16 (9) = happyShift action_4
action_16 (21) = happyShift action_5
action_16 (22) = happyShift action_6
action_16 (25) = happyShift action_7
action_16 (26) = happyShift action_8
action_16 (27) = happyShift action_9
action_16 (28) = happyShift action_10
action_16 (4) = happyGoto action_39
action_16 _ = happyFail (happyExpListPerState 16)

action_17 (6) = happyShift action_2
action_17 (9) = happyShift action_4
action_17 (21) = happyShift action_5
action_17 (22) = happyShift action_6
action_17 (25) = happyShift action_7
action_17 (26) = happyShift action_8
action_17 (27) = happyShift action_9
action_17 (28) = happyShift action_10
action_17 (4) = happyGoto action_38
action_17 _ = happyFail (happyExpListPerState 17)

action_18 (6) = happyShift action_2
action_18 (9) = happyShift action_4
action_18 (21) = happyShift action_5
action_18 (22) = happyShift action_6
action_18 (25) = happyShift action_7
action_18 (26) = happyShift action_8
action_18 (27) = happyShift action_9
action_18 (28) = happyShift action_10
action_18 (4) = happyGoto action_37
action_18 _ = happyFail (happyExpListPerState 18)

action_19 (6) = happyShift action_2
action_19 (9) = happyShift action_4
action_19 (21) = happyShift action_5
action_19 (22) = happyShift action_6
action_19 (25) = happyShift action_7
action_19 (26) = happyShift action_8
action_19 (27) = happyShift action_9
action_19 (28) = happyShift action_10
action_19 (4) = happyGoto action_36
action_19 _ = happyFail (happyExpListPerState 19)

action_20 (6) = happyShift action_2
action_20 (9) = happyShift action_4
action_20 (21) = happyShift action_5
action_20 (22) = happyShift action_6
action_20 (25) = happyShift action_7
action_20 (26) = happyShift action_8
action_20 (27) = happyShift action_9
action_20 (28) = happyShift action_10
action_20 (4) = happyGoto action_35
action_20 _ = happyFail (happyExpListPerState 20)

action_21 (6) = happyShift action_2
action_21 (9) = happyShift action_4
action_21 (21) = happyShift action_5
action_21 (22) = happyShift action_6
action_21 (25) = happyShift action_7
action_21 (26) = happyShift action_8
action_21 (27) = happyShift action_9
action_21 (28) = happyShift action_10
action_21 (4) = happyGoto action_34
action_21 _ = happyFail (happyExpListPerState 21)

action_22 (6) = happyShift action_2
action_22 (9) = happyShift action_4
action_22 (21) = happyShift action_5
action_22 (22) = happyShift action_6
action_22 (25) = happyShift action_7
action_22 (26) = happyShift action_8
action_22 (27) = happyShift action_9
action_22 (28) = happyShift action_10
action_22 (4) = happyGoto action_33
action_22 _ = happyFail (happyExpListPerState 22)

action_23 (6) = happyShift action_2
action_23 (9) = happyShift action_4
action_23 (21) = happyShift action_5
action_23 (22) = happyShift action_6
action_23 (25) = happyShift action_7
action_23 (26) = happyShift action_8
action_23 (27) = happyShift action_9
action_23 (28) = happyShift action_10
action_23 (4) = happyGoto action_32
action_23 _ = happyFail (happyExpListPerState 23)

action_24 (6) = happyShift action_2
action_24 (9) = happyShift action_4
action_24 (21) = happyShift action_5
action_24 (22) = happyShift action_6
action_24 (25) = happyShift action_7
action_24 (26) = happyShift action_8
action_24 (27) = happyShift action_9
action_24 (28) = happyShift action_10
action_24 (4) = happyGoto action_31
action_24 _ = happyFail (happyExpListPerState 24)

action_25 (6) = happyShift action_2
action_25 (9) = happyShift action_4
action_25 (21) = happyShift action_5
action_25 (22) = happyShift action_6
action_25 (25) = happyShift action_7
action_25 (26) = happyShift action_8
action_25 (27) = happyShift action_9
action_25 (28) = happyShift action_10
action_25 (4) = happyGoto action_30
action_25 _ = happyFail (happyExpListPerState 25)

action_26 (6) = happyShift action_2
action_26 (9) = happyShift action_4
action_26 (21) = happyShift action_5
action_26 (22) = happyShift action_6
action_26 (25) = happyShift action_7
action_26 (26) = happyShift action_8
action_26 (27) = happyShift action_9
action_26 (28) = happyShift action_10
action_26 (4) = happyGoto action_29
action_26 _ = happyFail (happyExpListPerState 26)

action_27 (6) = happyShift action_2
action_27 (9) = happyShift action_4
action_27 (21) = happyShift action_5
action_27 (22) = happyShift action_6
action_27 (25) = happyShift action_7
action_27 (26) = happyShift action_8
action_27 (27) = happyShift action_9
action_27 (28) = happyShift action_10
action_27 (4) = happyGoto action_28
action_27 _ = happyFail (happyExpListPerState 27)

action_28 (6) = happyShift action_2
action_28 (7) = happyShift action_16
action_28 (8) = happyShift action_17
action_28 (9) = happyShift action_4
action_28 (11) = happyShift action_18
action_28 (12) = happyShift action_19
action_28 (21) = happyShift action_5
action_28 (22) = happyShift action_6
action_28 (25) = happyShift action_7
action_28 (26) = happyShift action_8
action_28 (27) = happyShift action_9
action_28 (28) = happyShift action_10
action_28 (4) = happyGoto action_15
action_28 _ = happyReduce_15

action_29 (6) = happyShift action_2
action_29 (7) = happyShift action_16
action_29 (8) = happyShift action_17
action_29 (9) = happyShift action_4
action_29 (11) = happyShift action_18
action_29 (12) = happyShift action_19
action_29 (18) = happyShift action_25
action_29 (20) = happyShift action_27
action_29 (21) = happyShift action_5
action_29 (22) = happyShift action_6
action_29 (25) = happyShift action_7
action_29 (26) = happyShift action_8
action_29 (27) = happyShift action_9
action_29 (28) = happyShift action_10
action_29 (4) = happyGoto action_15
action_29 _ = happyReduce_13

action_30 (6) = happyShift action_2
action_30 (7) = happyShift action_16
action_30 (8) = happyShift action_17
action_30 (9) = happyShift action_4
action_30 (11) = happyShift action_18
action_30 (12) = happyShift action_19
action_30 (20) = happyShift action_27
action_30 (21) = happyShift action_5
action_30 (22) = happyShift action_6
action_30 (25) = happyShift action_7
action_30 (26) = happyShift action_8
action_30 (27) = happyShift action_9
action_30 (28) = happyShift action_10
action_30 (4) = happyGoto action_15
action_30 _ = happyReduce_14

action_31 (6) = happyShift action_2
action_31 (7) = happyShift action_16
action_31 (8) = happyShift action_17
action_31 (9) = happyShift action_4
action_31 (11) = happyShift action_18
action_31 (12) = happyShift action_19
action_31 (18) = happyShift action_25
action_31 (19) = happyShift action_26
action_31 (20) = happyShift action_27
action_31 (21) = happyShift action_5
action_31 (22) = happyShift action_6
action_31 (25) = happyShift action_7
action_31 (26) = happyShift action_8
action_31 (27) = happyShift action_9
action_31 (28) = happyShift action_10
action_31 (4) = happyGoto action_15
action_31 _ = happyReduce_12

action_32 (6) = happyShift action_2
action_32 (7) = happyShift action_16
action_32 (8) = happyShift action_17
action_32 (9) = happyShift action_4
action_32 (11) = happyShift action_18
action_32 (12) = happyShift action_19
action_32 (13) = happyShift action_20
action_32 (14) = happyShift action_21
action_32 (15) = happyShift action_22
action_32 (17) = happyShift action_24
action_32 (18) = happyShift action_25
action_32 (19) = happyShift action_26
action_32 (20) = happyShift action_27
action_32 (21) = happyShift action_5
action_32 (22) = happyShift action_6
action_32 (25) = happyShift action_7
action_32 (26) = happyShift action_8
action_32 (27) = happyShift action_9
action_32 (28) = happyShift action_10
action_32 (4) = happyGoto action_15
action_32 _ = happyReduce_10

action_33 (6) = happyShift action_2
action_33 (7) = happyShift action_16
action_33 (8) = happyShift action_17
action_33 (9) = happyShift action_4
action_33 (11) = happyShift action_18
action_33 (12) = happyShift action_19
action_33 (13) = happyShift action_20
action_33 (14) = happyShift action_21
action_33 (17) = happyShift action_24
action_33 (18) = happyShift action_25
action_33 (19) = happyShift action_26
action_33 (20) = happyShift action_27
action_33 (21) = happyShift action_5
action_33 (22) = happyShift action_6
action_33 (25) = happyShift action_7
action_33 (26) = happyShift action_8
action_33 (27) = happyShift action_9
action_33 (28) = happyShift action_10
action_33 (4) = happyGoto action_15
action_33 _ = happyReduce_8

action_34 (6) = happyShift action_2
action_34 (7) = happyShift action_16
action_34 (8) = happyShift action_17
action_34 (9) = happyShift action_4
action_34 (11) = happyShift action_18
action_34 (12) = happyShift action_19
action_34 (17) = happyShift action_24
action_34 (18) = happyShift action_25
action_34 (19) = happyShift action_26
action_34 (20) = happyShift action_27
action_34 (21) = happyShift action_5
action_34 (22) = happyShift action_6
action_34 (25) = happyShift action_7
action_34 (26) = happyShift action_8
action_34 (27) = happyShift action_9
action_34 (28) = happyShift action_10
action_34 (4) = happyGoto action_15
action_34 _ = happyReduce_11

action_35 (6) = happyShift action_2
action_35 (7) = happyShift action_16
action_35 (8) = happyShift action_17
action_35 (9) = happyShift action_4
action_35 (11) = happyShift action_18
action_35 (12) = happyShift action_19
action_35 (14) = happyShift action_21
action_35 (17) = happyShift action_24
action_35 (18) = happyShift action_25
action_35 (19) = happyShift action_26
action_35 (20) = happyShift action_27
action_35 (21) = happyShift action_5
action_35 (22) = happyShift action_6
action_35 (25) = happyShift action_7
action_35 (26) = happyShift action_8
action_35 (27) = happyShift action_9
action_35 (28) = happyShift action_10
action_35 (4) = happyGoto action_15
action_35 _ = happyReduce_6

action_36 (6) = happyShift action_2
action_36 (9) = happyShift action_4
action_36 (21) = happyShift action_5
action_36 (22) = happyShift action_6
action_36 (25) = happyShift action_7
action_36 (26) = happyShift action_8
action_36 (27) = happyShift action_9
action_36 (28) = happyShift action_10
action_36 (4) = happyGoto action_15
action_36 _ = happyReduce_5

action_37 (6) = happyShift action_2
action_37 (8) = happyShift action_17
action_37 (9) = happyShift action_4
action_37 (12) = happyShift action_19
action_37 (21) = happyShift action_5
action_37 (22) = happyShift action_6
action_37 (25) = happyShift action_7
action_37 (26) = happyShift action_8
action_37 (27) = happyShift action_9
action_37 (28) = happyShift action_10
action_37 (4) = happyGoto action_15
action_37 _ = happyReduce_4

action_38 (6) = happyShift action_2
action_38 (9) = happyShift action_4
action_38 (21) = happyShift action_5
action_38 (22) = happyShift action_6
action_38 (25) = happyShift action_7
action_38 (26) = happyShift action_8
action_38 (27) = happyShift action_9
action_38 (28) = happyShift action_10
action_38 (4) = happyGoto action_15
action_38 _ = happyReduce_3

action_39 (6) = happyShift action_2
action_39 (8) = happyShift action_17
action_39 (9) = happyShift action_4
action_39 (12) = happyShift action_19
action_39 (21) = happyShift action_5
action_39 (22) = happyShift action_6
action_39 (25) = happyShift action_7
action_39 (26) = happyShift action_8
action_39 (27) = happyShift action_9
action_39 (28) = happyShift action_10
action_39 (4) = happyGoto action_15
action_39 _ = happyReduce_2

action_40 _ = happyReduce_7

action_41 (6) = happyShift action_2
action_41 (9) = happyShift action_4
action_41 (21) = happyShift action_5
action_41 (22) = happyShift action_6
action_41 (25) = happyShift action_7
action_41 (26) = happyShift action_8
action_41 (27) = happyShift action_9
action_41 (28) = happyShift action_10
action_41 (4) = happyGoto action_47
action_41 _ = happyFail (happyExpListPerState 41)

action_42 (9) = happyShift action_44
action_42 (33) = happyShift action_45
action_42 (34) = happyShift action_46
action_42 (5) = happyGoto action_43
action_42 _ = happyFail (happyExpListPerState 42)

action_43 (31) = happyShift action_50
action_43 (32) = happyShift action_51
action_43 _ = happyFail (happyExpListPerState 43)

action_44 (9) = happyShift action_44
action_44 (33) = happyShift action_45
action_44 (34) = happyShift action_46
action_44 (5) = happyGoto action_49
action_44 _ = happyFail (happyExpListPerState 44)

action_45 _ = happyReduce_22

action_46 _ = happyReduce_23

action_47 (6) = happyShift action_2
action_47 (7) = happyShift action_16
action_47 (8) = happyShift action_17
action_47 (9) = happyShift action_4
action_47 (11) = happyShift action_18
action_47 (12) = happyShift action_19
action_47 (13) = happyShift action_20
action_47 (14) = happyShift action_21
action_47 (15) = happyShift action_22
action_47 (16) = happyShift action_23
action_47 (17) = happyShift action_24
action_47 (18) = happyShift action_25
action_47 (19) = happyShift action_26
action_47 (20) = happyShift action_27
action_47 (21) = happyShift action_5
action_47 (22) = happyShift action_6
action_47 (24) = happyShift action_48
action_47 (25) = happyShift action_7
action_47 (26) = happyShift action_8
action_47 (27) = happyShift action_9
action_47 (28) = happyShift action_10
action_47 (4) = happyGoto action_15
action_47 _ = happyFail (happyExpListPerState 47)

action_48 (6) = happyShift action_2
action_48 (9) = happyShift action_4
action_48 (21) = happyShift action_5
action_48 (22) = happyShift action_6
action_48 (25) = happyShift action_7
action_48 (26) = happyShift action_8
action_48 (27) = happyShift action_9
action_48 (28) = happyShift action_10
action_48 (4) = happyGoto action_55
action_48 _ = happyFail (happyExpListPerState 48)

action_49 (10) = happyShift action_54
action_49 (32) = happyShift action_51
action_49 _ = happyFail (happyExpListPerState 49)

action_50 (6) = happyShift action_2
action_50 (9) = happyShift action_4
action_50 (21) = happyShift action_5
action_50 (22) = happyShift action_6
action_50 (25) = happyShift action_7
action_50 (26) = happyShift action_8
action_50 (27) = happyShift action_9
action_50 (28) = happyShift action_10
action_50 (4) = happyGoto action_53
action_50 _ = happyFail (happyExpListPerState 50)

action_51 (9) = happyShift action_44
action_51 (33) = happyShift action_45
action_51 (34) = happyShift action_46
action_51 (5) = happyGoto action_52
action_51 _ = happyFail (happyExpListPerState 51)

action_52 (32) = happyShift action_51
action_52 _ = happyReduce_24

action_53 (6) = happyShift action_2
action_53 (7) = happyShift action_16
action_53 (8) = happyShift action_17
action_53 (9) = happyShift action_4
action_53 (11) = happyShift action_18
action_53 (12) = happyShift action_19
action_53 (13) = happyShift action_20
action_53 (14) = happyShift action_21
action_53 (15) = happyShift action_22
action_53 (16) = happyShift action_23
action_53 (17) = happyShift action_24
action_53 (18) = happyShift action_25
action_53 (19) = happyShift action_26
action_53 (20) = happyShift action_27
action_53 (21) = happyShift action_5
action_53 (22) = happyShift action_6
action_53 (25) = happyShift action_7
action_53 (26) = happyShift action_8
action_53 (27) = happyShift action_9
action_53 (28) = happyShift action_10
action_53 (4) = happyGoto action_15
action_53 _ = happyReduce_20

action_54 _ = happyReduce_25

action_55 (6) = happyShift action_2
action_55 (7) = happyShift action_16
action_55 (8) = happyShift action_17
action_55 (9) = happyShift action_4
action_55 (11) = happyShift action_18
action_55 (12) = happyShift action_19
action_55 (13) = happyShift action_20
action_55 (14) = happyShift action_21
action_55 (15) = happyShift action_22
action_55 (16) = happyShift action_23
action_55 (17) = happyShift action_24
action_55 (18) = happyShift action_25
action_55 (19) = happyShift action_26
action_55 (20) = happyShift action_27
action_55 (21) = happyShift action_5
action_55 (22) = happyShift action_6
action_55 (25) = happyShift action_7
action_55 (26) = happyShift action_8
action_55 (27) = happyShift action_9
action_55 (28) = happyShift action_10
action_55 (4) = happyGoto action_15
action_55 _ = happyReduce_16

happyReduce_1 = happySpecReduce_1  4 happyReduction_1
happyReduction_1 (HappyTerminal (TokNum happy_var_1))
	 =  HappyAbsSyn4
		 (Num happy_var_1
	)
happyReduction_1 _  = notHappyAtAll 

happyReduce_2 = happySpecReduce_3  4 happyReduction_2
happyReduction_2 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Sum happy_var_1 happy_var_3
	)
happyReduction_2 _ _ _  = notHappyAtAll 

happyReduce_3 = happySpecReduce_3  4 happyReduction_3
happyReduction_3 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Mult happy_var_1 happy_var_3
	)
happyReduction_3 _ _ _  = notHappyAtAll 

happyReduce_4 = happySpecReduce_3  4 happyReduction_4
happyReduction_4 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Sub happy_var_1 happy_var_3
	)
happyReduction_4 _ _ _  = notHappyAtAll 

happyReduce_5 = happySpecReduce_3  4 happyReduction_5
happyReduction_5 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Div happy_var_1 happy_var_3
	)
happyReduction_5 _ _ _  = notHappyAtAll 

happyReduce_6 = happySpecReduce_3  4 happyReduction_6
happyReduction_6 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Equal happy_var_1 happy_var_3
	)
happyReduction_6 _ _ _  = notHappyAtAll 

happyReduce_7 = happySpecReduce_3  4 happyReduction_7
happyReduction_7 _
	(HappyAbsSyn4  happy_var_2)
	_
	 =  HappyAbsSyn4
		 (happy_var_2
	)
happyReduction_7 _ _ _  = notHappyAtAll 

happyReduce_8 = happySpecReduce_3  4 happyReduction_8
happyReduction_8 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (And happy_var_1 happy_var_3
	)
happyReduction_8 _ _ _  = notHappyAtAll 

happyReduce_9 = happySpecReduce_2  4 happyReduction_9
happyReduction_9 (HappyAbsSyn4  happy_var_2)
	_
	 =  HappyAbsSyn4
		 (Not happy_var_2
	)
happyReduction_9 _ _  = notHappyAtAll 

happyReduce_10 = happySpecReduce_3  4 happyReduction_10
happyReduction_10 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Or happy_var_1 happy_var_3
	)
happyReduction_10 _ _ _  = notHappyAtAll 

happyReduce_11 = happySpecReduce_3  4 happyReduction_11
happyReduction_11 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Diff happy_var_1 happy_var_3
	)
happyReduction_11 _ _ _  = notHappyAtAll 

happyReduce_12 = happySpecReduce_3  4 happyReduction_12
happyReduction_12 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Maior happy_var_1 happy_var_3
	)
happyReduction_12 _ _ _  = notHappyAtAll 

happyReduce_13 = happySpecReduce_3  4 happyReduction_13
happyReduction_13 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (Menor happy_var_1 happy_var_3
	)
happyReduction_13 _ _ _  = notHappyAtAll 

happyReduce_14 = happySpecReduce_3  4 happyReduction_14
happyReduction_14 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (MaiorIgual happy_var_1 happy_var_3
	)
happyReduction_14 _ _ _  = notHappyAtAll 

happyReduce_15 = happySpecReduce_3  4 happyReduction_15
happyReduction_15 (HappyAbsSyn4  happy_var_3)
	_
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (MenorIgual happy_var_1 happy_var_3
	)
happyReduction_15 _ _ _  = notHappyAtAll 

happyReduce_16 = happyReduce 6 4 happyReduction_16
happyReduction_16 ((HappyAbsSyn4  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (If happy_var_2 happy_var_4 happy_var_6
	) `HappyStk` happyRest

happyReduce_17 = happySpecReduce_1  4 happyReduction_17
happyReduction_17 _
	 =  HappyAbsSyn4
		 (Boolean True
	)

happyReduce_18 = happySpecReduce_1  4 happyReduction_18
happyReduction_18 _
	 =  HappyAbsSyn4
		 (Boolean  False
	)

happyReduce_19 = happySpecReduce_1  4 happyReduction_19
happyReduction_19 (HappyTerminal (TokVar happy_var_1))
	 =  HappyAbsSyn4
		 (Var happy_var_1
	)
happyReduction_19 _  = notHappyAtAll 

happyReduce_20 = happyReduce 6 4 happyReduction_20
happyReduction_20 ((HappyAbsSyn4  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn5  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TokVar happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (Lam happy_var_2 happy_var_4 happy_var_6
	) `HappyStk` happyRest

happyReduce_21 = happySpecReduce_2  4 happyReduction_21
happyReduction_21 (HappyAbsSyn4  happy_var_2)
	(HappyAbsSyn4  happy_var_1)
	 =  HappyAbsSyn4
		 (App happy_var_1 happy_var_2
	)
happyReduction_21 _ _  = notHappyAtAll 

happyReduce_22 = happySpecReduce_1  5 happyReduction_22
happyReduction_22 _
	 =  HappyAbsSyn5
		 (TInt
	)

happyReduce_23 = happySpecReduce_1  5 happyReduction_23
happyReduction_23 _
	 =  HappyAbsSyn5
		 (TBool
	)

happyReduce_24 = happySpecReduce_3  5 happyReduction_24
happyReduction_24 (HappyAbsSyn5  happy_var_3)
	_
	(HappyAbsSyn5  happy_var_1)
	 =  HappyAbsSyn5
		 (TFun happy_var_1 happy_var_3
	)
happyReduction_24 _ _ _  = notHappyAtAll 

happyReduce_25 = happySpecReduce_3  5 happyReduction_25
happyReduction_25 _
	(HappyAbsSyn5  happy_var_2)
	_
	 =  HappyAbsSyn5
		 (happy_var_2
	)
happyReduction_25 _ _ _  = notHappyAtAll 

happyNewToken action sts stk [] =
	action 35 35 notHappyAtAll (HappyState action) sts stk []

happyNewToken action sts stk (tk:tks) =
	let cont i = action i i tk (HappyState action) sts stk tks in
	case tk of {
	TokNum happy_dollar_dollar -> cont 6;
	TokSum -> cont 7;
	TokMult -> cont 8;
	TokOpenPar -> cont 9;
	TokClosePar -> cont 10;
	TokSub -> cont 11;
	TokDiv -> cont 12;
	TokEqual -> cont 13;
	TokDiff -> cont 14;
	TokAnd -> cont 15;
	TokOr -> cont 16;
	TokMaior -> cont 17;
	TokMaiorIgual -> cont 18;
	TokMenor -> cont 19;
	TokMenorIgual -> cont 20;
	TokNot -> cont 21;
	TokIf -> cont 22;
	TokThen -> cont 23;
	TokElse -> cont 24;
	TokTrue -> cont 25;
	TokFalse -> cont 26;
	TokVar happy_dollar_dollar -> cont 27;
	TokLam -> cont 28;
	TokLet -> cont 29;
	TokColon -> cont 30;
	TokDot -> cont 31;
	TokArrow -> cont 32;
	TokTInt -> cont 33;
	TokTBool -> cont 34;
	_ -> happyError' ((tk:tks), [])
	}

happyError_ explist 35 tk tks = happyError' (tks, explist)
happyError_ explist _ tk tks = happyError' ((tk:tks), explist)

newtype HappyIdentity a = HappyIdentity a
happyIdentity = HappyIdentity
happyRunIdentity (HappyIdentity a) = a

instance Functor HappyIdentity where
    fmap f (HappyIdentity a) = HappyIdentity (f a)

instance Applicative HappyIdentity where
    pure  = HappyIdentity
    (<*>) = ap
instance Monad HappyIdentity where
    return = pure
    (HappyIdentity p) >>= q = q p

happyThen :: () => HappyIdentity a -> (a -> HappyIdentity b) -> HappyIdentity b
happyThen = (>>=)
happyReturn :: () => a -> HappyIdentity a
happyReturn = (return)
happyThen1 m k tks = (>>=) m (\a -> k a tks)
happyReturn1 :: () => a -> b -> HappyIdentity a
happyReturn1 = \a tks -> (return) a
happyError' :: () => ([(Token)], [String]) -> HappyIdentity a
happyError' = HappyIdentity . (\(tokens, _) -> parseError tokens)
parser tks = happyRunIdentity happySomeParser where
 happySomeParser = happyThen (happyParse action_0 tks) (\x -> case x of {HappyAbsSyn4 z -> happyReturn z; _other -> notHappyAtAll })

happySeq = happyDontSeq


parseError :: [Token] -> a 
parseError _ = error "Erro sintatico!"
{-# LINE 1 "templates/GenericTemplate.hs" #-}
-- $Id: GenericTemplate.hs,v 1.26 2005/01/14 14:47:22 simonmar Exp $










































data Happy_IntList = HappyCons Int Happy_IntList








































infixr 9 `HappyStk`
data HappyStk a = HappyStk a (HappyStk a)

-----------------------------------------------------------------------------
-- starting the parse

happyParse start_state = happyNewToken start_state notHappyAtAll notHappyAtAll

-----------------------------------------------------------------------------
-- Accepting the parse

-- If the current token is ERROR_TOK, it means we've just accepted a partial
-- parse (a %partial parser).  We must ignore the saved token on the top of
-- the stack in this case.
happyAccept (1) tk st sts (_ `HappyStk` ans `HappyStk` _) =
        happyReturn1 ans
happyAccept j tk st sts (HappyStk ans _) = 
         (happyReturn1 ans)

-----------------------------------------------------------------------------
-- Arrays only: do the next action









































indexShortOffAddr arr off = arr Happy_Data_Array.! off


{-# INLINE happyLt #-}
happyLt x y = (x < y)






readArrayBit arr bit =
    Bits.testBit (indexShortOffAddr arr (bit `div` 16)) (bit `mod` 16)






-----------------------------------------------------------------------------
-- HappyState data type (not arrays)



newtype HappyState b c = HappyState
        (Int ->                    -- token number
         Int ->                    -- token number (yes, again)
         b ->                           -- token semantic value
         HappyState b c ->              -- current state
         [HappyState b c] ->            -- state stack
         c)



-----------------------------------------------------------------------------
-- Shifting a token

happyShift new_state (1) tk st sts stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--     trace "shifting the error token" $
     new_state i i tk (HappyState (new_state)) ((st):(sts)) (stk)

happyShift new_state i tk st sts stk =
     happyNewToken new_state ((st):(sts)) ((HappyTerminal (tk))`HappyStk`stk)

-- happyReduce is specialised for the common cases.

happySpecReduce_0 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_0 nt fn j tk st@((HappyState (action))) sts stk
     = action nt j tk st ((st):(sts)) (fn `HappyStk` stk)

happySpecReduce_1 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_1 nt fn j tk _ sts@(((st@(HappyState (action))):(_))) (v1`HappyStk`stk')
     = let r = fn v1 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_2 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_2 nt fn j tk _ ((_):(sts@(((st@(HappyState (action))):(_))))) (v1`HappyStk`v2`HappyStk`stk')
     = let r = fn v1 v2 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happySpecReduce_3 i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happySpecReduce_3 nt fn j tk _ ((_):(((_):(sts@(((st@(HappyState (action))):(_))))))) (v1`HappyStk`v2`HappyStk`v3`HappyStk`stk')
     = let r = fn v1 v2 v3 in
       happySeq r (action nt j tk st sts (r `HappyStk` stk'))

happyReduce k i fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyReduce k nt fn j tk st sts stk
     = case happyDrop (k - ((1) :: Int)) sts of
         sts1@(((st1@(HappyState (action))):(_))) ->
                let r = fn stk in  -- it doesn't hurt to always seq here...
                happyDoSeq r (action nt j tk st1 sts1 r)

happyMonadReduce k nt fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyMonadReduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
          let drop_stk = happyDropStk k stk in
          happyThen1 (fn stk tk) (\r -> action nt j tk st1 sts1 (r `HappyStk` drop_stk))

happyMonad2Reduce k nt fn (1) tk st sts stk
     = happyFail [] (1) tk st sts stk
happyMonad2Reduce k nt fn j tk st sts stk =
      case happyDrop k ((st):(sts)) of
        sts1@(((st1@(HappyState (action))):(_))) ->
         let drop_stk = happyDropStk k stk





             _ = nt :: Int
             new_state = action

          in
          happyThen1 (fn stk tk) (\r -> happyNewToken new_state sts1 (r `HappyStk` drop_stk))

happyDrop (0) l = l
happyDrop n ((_):(t)) = happyDrop (n - ((1) :: Int)) t

happyDropStk (0) l = l
happyDropStk n (x `HappyStk` xs) = happyDropStk (n - ((1)::Int)) xs

-----------------------------------------------------------------------------
-- Moving to a new state after a reduction









happyGoto action j tk st = action j j tk (HappyState action)


-----------------------------------------------------------------------------
-- Error recovery (ERROR_TOK is the error token)

-- parse error if we are in recovery and we fail again
happyFail explist (1) tk old_st _ stk@(x `HappyStk` _) =
     let i = (case x of { HappyErrorToken (i) -> i }) in
--      trace "failing" $ 
        happyError_ explist i tk

{-  We don't need state discarding for our restricted implementation of
    "error".  In fact, it can cause some bogus parses, so I've disabled it
    for now --SDM

-- discard a state
happyFail  ERROR_TOK tk old_st CONS(HAPPYSTATE(action),sts) 
                                                (saved_tok `HappyStk` _ `HappyStk` stk) =
--      trace ("discarding state, depth " ++ show (length stk))  $
        DO_ACTION(action,ERROR_TOK,tk,sts,(saved_tok`HappyStk`stk))
-}

-- Enter error recovery: generate an error token,
--                       save the old token and carry on.
happyFail explist i tk (HappyState (action)) sts stk =
--      trace "entering error recovery" $
        action (1) (1) tk (HappyState (action)) sts ((HappyErrorToken (i)) `HappyStk` stk)

-- Internal happy errors:

notHappyAtAll :: a
notHappyAtAll = error "Internal Happy error\n"

-----------------------------------------------------------------------------
-- Hack to get the typechecker to accept our action functions







-----------------------------------------------------------------------------
-- Seq-ing.  If the --strict flag is given, then Happy emits 
--      happySeq = happyDoSeq
-- otherwise it emits
--      happySeq = happyDontSeq

happyDoSeq, happyDontSeq :: a -> b -> b
happyDoSeq   a b = a `seq` b
happyDontSeq a b = b

-----------------------------------------------------------------------------
-- Don't inline any functions from the template.  GHC has a nasty habit
-- of deciding to inline happyGoto everywhere, which increases the size of
-- the generated parser quite a bit.









{-# NOINLINE happyShift #-}
{-# NOINLINE happySpecReduce_0 #-}
{-# NOINLINE happySpecReduce_1 #-}
{-# NOINLINE happySpecReduce_2 #-}
{-# NOINLINE happySpecReduce_3 #-}
{-# NOINLINE happyReduce #-}
{-# NOINLINE happyMonadReduce #-}
{-# NOINLINE happyGoto #-}
{-# NOINLINE happyFail #-}

-- end of Happy Template.
