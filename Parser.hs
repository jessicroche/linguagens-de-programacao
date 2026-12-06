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
happyExpList = Happy_Data_Array.listArray (0,535) ([288,7984,8288,0,0,0,0,57344,16381,24607,288,7984,8288,12289,24607,288,7984,96,0,0,0,0,0,0,0,0,1024,0,0,4,288,7984,8288,12289,24607,288,7968,8192,8193,31,0,0,4,0,32,64992,8063,8288,8193,31,65504,7999,112,0,0,288,7984,8288,12289,24607,288,7984,8288,12289,24607,288,7984,8288,12289,24607,288,7984,8288,12289,24607,288,7984,8288,12289,24607,288,7984,8288,12289,24607,3552,7984,57440,14861,24607,3552,7992,57440,15885,24607,32224,7999,57440,16189,24607,3552,7999,57440,16173,24607,288,7984,41056,12297,24607,288,7984,41056,12297,24607,0,0,8192,12289,24607,288,7984,96,1,768,288,7984,57440,16381,26655,0,49152,0,1,768,0,0,0,0,0,64992,8127,57440,16383,24607,0,0,8192,12289,24607,512,32768,8208,12289,24607,256,0,8195,12289,24607,64992,7999,96,0,128,64992,7999,96,0,0,256,0,57347,16381,24607,512,32768,0,0,0,0
	])

{-# NOINLINE happyExpListPerState #-}
happyExpListPerState st =
    token_strs_expected
  where token_strs = ["error","%dummy","%start_parser","Exp","Ty","num","'+'","'*'","'('","')'","'-'","'/'","'=='","'!='","'&&'","'||'","'>'","'>='","'<'","'<='","'!'","'if'","'then'","'else'","'true'","'false'","var","'lam'","'let'","':'","'.'","'->'","'Int'","'Bool'","'='","'in'","','","'fst'","'snd'","%eof"]
        bit_start = st * 40
        bit_end = (st + 1) * 40
        read_bit = readArrayBit happyExpList
        bits = map read_bit [bit_start..bit_end - 1]
        bits_indexed = zip bits [0..39]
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
action_0 (29) = happyShift action_11
action_0 (38) = happyShift action_12
action_0 (39) = happyShift action_13
action_0 (4) = happyGoto action_3
action_0 _ = happyFail (happyExpListPerState 0)

action_1 (6) = happyShift action_2
action_1 _ = happyFail (happyExpListPerState 1)

action_2 _ = happyReduce_1

action_3 (6) = happyShift action_2
action_3 (7) = happyShift action_22
action_3 (8) = happyShift action_23
action_3 (9) = happyShift action_4
action_3 (11) = happyShift action_24
action_3 (12) = happyShift action_25
action_3 (13) = happyShift action_26
action_3 (14) = happyShift action_27
action_3 (15) = happyShift action_28
action_3 (16) = happyShift action_29
action_3 (17) = happyShift action_30
action_3 (18) = happyShift action_31
action_3 (19) = happyShift action_32
action_3 (20) = happyShift action_33
action_3 (21) = happyShift action_5
action_3 (22) = happyShift action_6
action_3 (25) = happyShift action_7
action_3 (26) = happyShift action_8
action_3 (27) = happyShift action_9
action_3 (28) = happyShift action_10
action_3 (29) = happyShift action_11
action_3 (38) = happyShift action_12
action_3 (39) = happyShift action_13
action_3 (40) = happyAccept
action_3 (4) = happyGoto action_21
action_3 _ = happyFail (happyExpListPerState 3)

action_4 (6) = happyShift action_2
action_4 (9) = happyShift action_4
action_4 (21) = happyShift action_5
action_4 (22) = happyShift action_6
action_4 (25) = happyShift action_7
action_4 (26) = happyShift action_8
action_4 (27) = happyShift action_9
action_4 (28) = happyShift action_10
action_4 (29) = happyShift action_11
action_4 (38) = happyShift action_12
action_4 (39) = happyShift action_13
action_4 (4) = happyGoto action_20
action_4 _ = happyFail (happyExpListPerState 4)

action_5 (6) = happyShift action_2
action_5 (9) = happyShift action_4
action_5 (21) = happyShift action_5
action_5 (22) = happyShift action_6
action_5 (25) = happyShift action_7
action_5 (26) = happyShift action_8
action_5 (27) = happyShift action_9
action_5 (28) = happyShift action_10
action_5 (29) = happyShift action_11
action_5 (38) = happyShift action_12
action_5 (39) = happyShift action_13
action_5 (4) = happyGoto action_19
action_5 _ = happyFail (happyExpListPerState 5)

action_6 (6) = happyShift action_2
action_6 (9) = happyShift action_4
action_6 (21) = happyShift action_5
action_6 (22) = happyShift action_6
action_6 (25) = happyShift action_7
action_6 (26) = happyShift action_8
action_6 (27) = happyShift action_9
action_6 (28) = happyShift action_10
action_6 (29) = happyShift action_11
action_6 (38) = happyShift action_12
action_6 (39) = happyShift action_13
action_6 (4) = happyGoto action_18
action_6 _ = happyFail (happyExpListPerState 6)

action_7 _ = happyReduce_17

action_8 _ = happyReduce_18

action_9 _ = happyReduce_19

action_10 (27) = happyShift action_17
action_10 _ = happyFail (happyExpListPerState 10)

action_11 (27) = happyShift action_16
action_11 _ = happyFail (happyExpListPerState 11)

action_12 (6) = happyShift action_2
action_12 (9) = happyShift action_4
action_12 (21) = happyShift action_5
action_12 (22) = happyShift action_6
action_12 (25) = happyShift action_7
action_12 (26) = happyShift action_8
action_12 (27) = happyShift action_9
action_12 (28) = happyShift action_10
action_12 (29) = happyShift action_11
action_12 (38) = happyShift action_12
action_12 (39) = happyShift action_13
action_12 (4) = happyGoto action_15
action_12 _ = happyFail (happyExpListPerState 12)

action_13 (6) = happyShift action_2
action_13 (9) = happyShift action_4
action_13 (21) = happyShift action_5
action_13 (22) = happyShift action_6
action_13 (25) = happyShift action_7
action_13 (26) = happyShift action_8
action_13 (27) = happyShift action_9
action_13 (28) = happyShift action_10
action_13 (29) = happyShift action_11
action_13 (38) = happyShift action_12
action_13 (39) = happyShift action_13
action_13 (4) = happyGoto action_14
action_13 _ = happyFail (happyExpListPerState 13)

action_14 (6) = happyShift action_2
action_14 (9) = happyShift action_4
action_14 (22) = happyShift action_6
action_14 (25) = happyShift action_7
action_14 (26) = happyShift action_8
action_14 (27) = happyShift action_9
action_14 (28) = happyShift action_10
action_14 (29) = happyShift action_11
action_14 (4) = happyGoto action_21
action_14 _ = happyReduce_25

action_15 (6) = happyShift action_2
action_15 (9) = happyShift action_4
action_15 (22) = happyShift action_6
action_15 (25) = happyShift action_7
action_15 (26) = happyShift action_8
action_15 (27) = happyShift action_9
action_15 (28) = happyShift action_10
action_15 (29) = happyShift action_11
action_15 (4) = happyGoto action_21
action_15 _ = happyReduce_24

action_16 (35) = happyShift action_50
action_16 _ = happyFail (happyExpListPerState 16)

action_17 (30) = happyShift action_49
action_17 _ = happyFail (happyExpListPerState 17)

action_18 (6) = happyShift action_2
action_18 (7) = happyShift action_22
action_18 (8) = happyShift action_23
action_18 (9) = happyShift action_4
action_18 (11) = happyShift action_24
action_18 (12) = happyShift action_25
action_18 (13) = happyShift action_26
action_18 (14) = happyShift action_27
action_18 (15) = happyShift action_28
action_18 (16) = happyShift action_29
action_18 (17) = happyShift action_30
action_18 (18) = happyShift action_31
action_18 (19) = happyShift action_32
action_18 (20) = happyShift action_33
action_18 (21) = happyShift action_5
action_18 (22) = happyShift action_6
action_18 (23) = happyShift action_48
action_18 (25) = happyShift action_7
action_18 (26) = happyShift action_8
action_18 (27) = happyShift action_9
action_18 (28) = happyShift action_10
action_18 (29) = happyShift action_11
action_18 (38) = happyShift action_12
action_18 (39) = happyShift action_13
action_18 (4) = happyGoto action_21
action_18 _ = happyFail (happyExpListPerState 18)

action_19 (6) = happyShift action_2
action_19 (9) = happyShift action_4
action_19 (22) = happyShift action_6
action_19 (25) = happyShift action_7
action_19 (26) = happyShift action_8
action_19 (27) = happyShift action_9
action_19 (28) = happyShift action_10
action_19 (29) = happyShift action_11
action_19 (4) = happyGoto action_21
action_19 _ = happyReduce_9

action_20 (6) = happyShift action_2
action_20 (7) = happyShift action_22
action_20 (8) = happyShift action_23
action_20 (9) = happyShift action_4
action_20 (10) = happyShift action_46
action_20 (11) = happyShift action_24
action_20 (12) = happyShift action_25
action_20 (13) = happyShift action_26
action_20 (14) = happyShift action_27
action_20 (15) = happyShift action_28
action_20 (16) = happyShift action_29
action_20 (17) = happyShift action_30
action_20 (18) = happyShift action_31
action_20 (19) = happyShift action_32
action_20 (20) = happyShift action_33
action_20 (21) = happyShift action_5
action_20 (22) = happyShift action_6
action_20 (25) = happyShift action_7
action_20 (26) = happyShift action_8
action_20 (27) = happyShift action_9
action_20 (28) = happyShift action_10
action_20 (29) = happyShift action_11
action_20 (37) = happyShift action_47
action_20 (38) = happyShift action_12
action_20 (39) = happyShift action_13
action_20 (4) = happyGoto action_21
action_20 _ = happyFail (happyExpListPerState 20)

action_21 (4) = happyGoto action_21
action_21 _ = happyReduce_21

action_22 (6) = happyShift action_2
action_22 (9) = happyShift action_4
action_22 (21) = happyShift action_5
action_22 (22) = happyShift action_6
action_22 (25) = happyShift action_7
action_22 (26) = happyShift action_8
action_22 (27) = happyShift action_9
action_22 (28) = happyShift action_10
action_22 (29) = happyShift action_11
action_22 (38) = happyShift action_12
action_22 (39) = happyShift action_13
action_22 (4) = happyGoto action_45
action_22 _ = happyFail (happyExpListPerState 22)

action_23 (6) = happyShift action_2
action_23 (9) = happyShift action_4
action_23 (21) = happyShift action_5
action_23 (22) = happyShift action_6
action_23 (25) = happyShift action_7
action_23 (26) = happyShift action_8
action_23 (27) = happyShift action_9
action_23 (28) = happyShift action_10
action_23 (29) = happyShift action_11
action_23 (38) = happyShift action_12
action_23 (39) = happyShift action_13
action_23 (4) = happyGoto action_44
action_23 _ = happyFail (happyExpListPerState 23)

action_24 (6) = happyShift action_2
action_24 (9) = happyShift action_4
action_24 (21) = happyShift action_5
action_24 (22) = happyShift action_6
action_24 (25) = happyShift action_7
action_24 (26) = happyShift action_8
action_24 (27) = happyShift action_9
action_24 (28) = happyShift action_10
action_24 (29) = happyShift action_11
action_24 (38) = happyShift action_12
action_24 (39) = happyShift action_13
action_24 (4) = happyGoto action_43
action_24 _ = happyFail (happyExpListPerState 24)

action_25 (6) = happyShift action_2
action_25 (9) = happyShift action_4
action_25 (21) = happyShift action_5
action_25 (22) = happyShift action_6
action_25 (25) = happyShift action_7
action_25 (26) = happyShift action_8
action_25 (27) = happyShift action_9
action_25 (28) = happyShift action_10
action_25 (29) = happyShift action_11
action_25 (38) = happyShift action_12
action_25 (39) = happyShift action_13
action_25 (4) = happyGoto action_42
action_25 _ = happyFail (happyExpListPerState 25)

action_26 (6) = happyShift action_2
action_26 (9) = happyShift action_4
action_26 (21) = happyShift action_5
action_26 (22) = happyShift action_6
action_26 (25) = happyShift action_7
action_26 (26) = happyShift action_8
action_26 (27) = happyShift action_9
action_26 (28) = happyShift action_10
action_26 (29) = happyShift action_11
action_26 (38) = happyShift action_12
action_26 (39) = happyShift action_13
action_26 (4) = happyGoto action_41
action_26 _ = happyFail (happyExpListPerState 26)

action_27 (6) = happyShift action_2
action_27 (9) = happyShift action_4
action_27 (21) = happyShift action_5
action_27 (22) = happyShift action_6
action_27 (25) = happyShift action_7
action_27 (26) = happyShift action_8
action_27 (27) = happyShift action_9
action_27 (28) = happyShift action_10
action_27 (29) = happyShift action_11
action_27 (38) = happyShift action_12
action_27 (39) = happyShift action_13
action_27 (4) = happyGoto action_40
action_27 _ = happyFail (happyExpListPerState 27)

action_28 (6) = happyShift action_2
action_28 (9) = happyShift action_4
action_28 (21) = happyShift action_5
action_28 (22) = happyShift action_6
action_28 (25) = happyShift action_7
action_28 (26) = happyShift action_8
action_28 (27) = happyShift action_9
action_28 (28) = happyShift action_10
action_28 (29) = happyShift action_11
action_28 (38) = happyShift action_12
action_28 (39) = happyShift action_13
action_28 (4) = happyGoto action_39
action_28 _ = happyFail (happyExpListPerState 28)

action_29 (6) = happyShift action_2
action_29 (9) = happyShift action_4
action_29 (21) = happyShift action_5
action_29 (22) = happyShift action_6
action_29 (25) = happyShift action_7
action_29 (26) = happyShift action_8
action_29 (27) = happyShift action_9
action_29 (28) = happyShift action_10
action_29 (29) = happyShift action_11
action_29 (38) = happyShift action_12
action_29 (39) = happyShift action_13
action_29 (4) = happyGoto action_38
action_29 _ = happyFail (happyExpListPerState 29)

action_30 (6) = happyShift action_2
action_30 (9) = happyShift action_4
action_30 (21) = happyShift action_5
action_30 (22) = happyShift action_6
action_30 (25) = happyShift action_7
action_30 (26) = happyShift action_8
action_30 (27) = happyShift action_9
action_30 (28) = happyShift action_10
action_30 (29) = happyShift action_11
action_30 (38) = happyShift action_12
action_30 (39) = happyShift action_13
action_30 (4) = happyGoto action_37
action_30 _ = happyFail (happyExpListPerState 30)

action_31 (6) = happyShift action_2
action_31 (9) = happyShift action_4
action_31 (21) = happyShift action_5
action_31 (22) = happyShift action_6
action_31 (25) = happyShift action_7
action_31 (26) = happyShift action_8
action_31 (27) = happyShift action_9
action_31 (28) = happyShift action_10
action_31 (29) = happyShift action_11
action_31 (38) = happyShift action_12
action_31 (39) = happyShift action_13
action_31 (4) = happyGoto action_36
action_31 _ = happyFail (happyExpListPerState 31)

action_32 (6) = happyShift action_2
action_32 (9) = happyShift action_4
action_32 (21) = happyShift action_5
action_32 (22) = happyShift action_6
action_32 (25) = happyShift action_7
action_32 (26) = happyShift action_8
action_32 (27) = happyShift action_9
action_32 (28) = happyShift action_10
action_32 (29) = happyShift action_11
action_32 (38) = happyShift action_12
action_32 (39) = happyShift action_13
action_32 (4) = happyGoto action_35
action_32 _ = happyFail (happyExpListPerState 32)

action_33 (6) = happyShift action_2
action_33 (9) = happyShift action_4
action_33 (21) = happyShift action_5
action_33 (22) = happyShift action_6
action_33 (25) = happyShift action_7
action_33 (26) = happyShift action_8
action_33 (27) = happyShift action_9
action_33 (28) = happyShift action_10
action_33 (29) = happyShift action_11
action_33 (38) = happyShift action_12
action_33 (39) = happyShift action_13
action_33 (4) = happyGoto action_34
action_33 _ = happyFail (happyExpListPerState 33)

action_34 (6) = happyShift action_2
action_34 (7) = happyShift action_22
action_34 (8) = happyShift action_23
action_34 (9) = happyShift action_4
action_34 (11) = happyShift action_24
action_34 (12) = happyShift action_25
action_34 (21) = happyShift action_5
action_34 (22) = happyShift action_6
action_34 (25) = happyShift action_7
action_34 (26) = happyShift action_8
action_34 (27) = happyShift action_9
action_34 (28) = happyShift action_10
action_34 (29) = happyShift action_11
action_34 (38) = happyShift action_12
action_34 (39) = happyShift action_13
action_34 (4) = happyGoto action_21
action_34 _ = happyReduce_15

action_35 (6) = happyShift action_2
action_35 (7) = happyShift action_22
action_35 (8) = happyShift action_23
action_35 (9) = happyShift action_4
action_35 (11) = happyShift action_24
action_35 (12) = happyShift action_25
action_35 (18) = happyShift action_31
action_35 (20) = happyShift action_33
action_35 (21) = happyShift action_5
action_35 (22) = happyShift action_6
action_35 (25) = happyShift action_7
action_35 (26) = happyShift action_8
action_35 (27) = happyShift action_9
action_35 (28) = happyShift action_10
action_35 (29) = happyShift action_11
action_35 (38) = happyShift action_12
action_35 (39) = happyShift action_13
action_35 (4) = happyGoto action_21
action_35 _ = happyReduce_13

action_36 (6) = happyShift action_2
action_36 (7) = happyShift action_22
action_36 (8) = happyShift action_23
action_36 (9) = happyShift action_4
action_36 (11) = happyShift action_24
action_36 (12) = happyShift action_25
action_36 (20) = happyShift action_33
action_36 (21) = happyShift action_5
action_36 (22) = happyShift action_6
action_36 (25) = happyShift action_7
action_36 (26) = happyShift action_8
action_36 (27) = happyShift action_9
action_36 (28) = happyShift action_10
action_36 (29) = happyShift action_11
action_36 (38) = happyShift action_12
action_36 (39) = happyShift action_13
action_36 (4) = happyGoto action_21
action_36 _ = happyReduce_14

action_37 (6) = happyShift action_2
action_37 (7) = happyShift action_22
action_37 (8) = happyShift action_23
action_37 (9) = happyShift action_4
action_37 (11) = happyShift action_24
action_37 (12) = happyShift action_25
action_37 (18) = happyShift action_31
action_37 (19) = happyShift action_32
action_37 (20) = happyShift action_33
action_37 (21) = happyShift action_5
action_37 (22) = happyShift action_6
action_37 (25) = happyShift action_7
action_37 (26) = happyShift action_8
action_37 (27) = happyShift action_9
action_37 (28) = happyShift action_10
action_37 (29) = happyShift action_11
action_37 (38) = happyShift action_12
action_37 (39) = happyShift action_13
action_37 (4) = happyGoto action_21
action_37 _ = happyReduce_12

action_38 (6) = happyShift action_2
action_38 (7) = happyShift action_22
action_38 (8) = happyShift action_23
action_38 (9) = happyShift action_4
action_38 (11) = happyShift action_24
action_38 (12) = happyShift action_25
action_38 (13) = happyShift action_26
action_38 (14) = happyShift action_27
action_38 (15) = happyShift action_28
action_38 (17) = happyShift action_30
action_38 (18) = happyShift action_31
action_38 (19) = happyShift action_32
action_38 (20) = happyShift action_33
action_38 (21) = happyShift action_5
action_38 (22) = happyShift action_6
action_38 (25) = happyShift action_7
action_38 (26) = happyShift action_8
action_38 (27) = happyShift action_9
action_38 (28) = happyShift action_10
action_38 (29) = happyShift action_11
action_38 (38) = happyShift action_12
action_38 (39) = happyShift action_13
action_38 (4) = happyGoto action_21
action_38 _ = happyReduce_10

action_39 (6) = happyShift action_2
action_39 (7) = happyShift action_22
action_39 (8) = happyShift action_23
action_39 (9) = happyShift action_4
action_39 (11) = happyShift action_24
action_39 (12) = happyShift action_25
action_39 (13) = happyShift action_26
action_39 (14) = happyShift action_27
action_39 (17) = happyShift action_30
action_39 (18) = happyShift action_31
action_39 (19) = happyShift action_32
action_39 (20) = happyShift action_33
action_39 (21) = happyShift action_5
action_39 (22) = happyShift action_6
action_39 (25) = happyShift action_7
action_39 (26) = happyShift action_8
action_39 (27) = happyShift action_9
action_39 (28) = happyShift action_10
action_39 (29) = happyShift action_11
action_39 (38) = happyShift action_12
action_39 (39) = happyShift action_13
action_39 (4) = happyGoto action_21
action_39 _ = happyReduce_8

action_40 (6) = happyShift action_2
action_40 (7) = happyShift action_22
action_40 (8) = happyShift action_23
action_40 (9) = happyShift action_4
action_40 (11) = happyShift action_24
action_40 (12) = happyShift action_25
action_40 (17) = happyShift action_30
action_40 (18) = happyShift action_31
action_40 (19) = happyShift action_32
action_40 (20) = happyShift action_33
action_40 (21) = happyShift action_5
action_40 (22) = happyShift action_6
action_40 (25) = happyShift action_7
action_40 (26) = happyShift action_8
action_40 (27) = happyShift action_9
action_40 (28) = happyShift action_10
action_40 (29) = happyShift action_11
action_40 (38) = happyShift action_12
action_40 (39) = happyShift action_13
action_40 (4) = happyGoto action_21
action_40 _ = happyReduce_11

action_41 (6) = happyShift action_2
action_41 (7) = happyShift action_22
action_41 (8) = happyShift action_23
action_41 (9) = happyShift action_4
action_41 (11) = happyShift action_24
action_41 (12) = happyShift action_25
action_41 (14) = happyShift action_27
action_41 (17) = happyShift action_30
action_41 (18) = happyShift action_31
action_41 (19) = happyShift action_32
action_41 (20) = happyShift action_33
action_41 (21) = happyShift action_5
action_41 (22) = happyShift action_6
action_41 (25) = happyShift action_7
action_41 (26) = happyShift action_8
action_41 (27) = happyShift action_9
action_41 (28) = happyShift action_10
action_41 (29) = happyShift action_11
action_41 (38) = happyShift action_12
action_41 (39) = happyShift action_13
action_41 (4) = happyGoto action_21
action_41 _ = happyReduce_6

action_42 (6) = happyShift action_2
action_42 (9) = happyShift action_4
action_42 (21) = happyShift action_5
action_42 (22) = happyShift action_6
action_42 (25) = happyShift action_7
action_42 (26) = happyShift action_8
action_42 (27) = happyShift action_9
action_42 (28) = happyShift action_10
action_42 (29) = happyShift action_11
action_42 (38) = happyShift action_12
action_42 (39) = happyShift action_13
action_42 (4) = happyGoto action_21
action_42 _ = happyReduce_5

action_43 (6) = happyShift action_2
action_43 (8) = happyShift action_23
action_43 (9) = happyShift action_4
action_43 (12) = happyShift action_25
action_43 (21) = happyShift action_5
action_43 (22) = happyShift action_6
action_43 (25) = happyShift action_7
action_43 (26) = happyShift action_8
action_43 (27) = happyShift action_9
action_43 (28) = happyShift action_10
action_43 (29) = happyShift action_11
action_43 (38) = happyShift action_12
action_43 (39) = happyShift action_13
action_43 (4) = happyGoto action_21
action_43 _ = happyReduce_4

action_44 (6) = happyShift action_2
action_44 (9) = happyShift action_4
action_44 (21) = happyShift action_5
action_44 (22) = happyShift action_6
action_44 (25) = happyShift action_7
action_44 (26) = happyShift action_8
action_44 (27) = happyShift action_9
action_44 (28) = happyShift action_10
action_44 (29) = happyShift action_11
action_44 (38) = happyShift action_12
action_44 (39) = happyShift action_13
action_44 (4) = happyGoto action_21
action_44 _ = happyReduce_3

action_45 (6) = happyShift action_2
action_45 (8) = happyShift action_23
action_45 (9) = happyShift action_4
action_45 (12) = happyShift action_25
action_45 (21) = happyShift action_5
action_45 (22) = happyShift action_6
action_45 (25) = happyShift action_7
action_45 (26) = happyShift action_8
action_45 (27) = happyShift action_9
action_45 (28) = happyShift action_10
action_45 (29) = happyShift action_11
action_45 (38) = happyShift action_12
action_45 (39) = happyShift action_13
action_45 (4) = happyGoto action_21
action_45 _ = happyReduce_2

action_46 _ = happyReduce_7

action_47 (6) = happyShift action_2
action_47 (9) = happyShift action_4
action_47 (21) = happyShift action_5
action_47 (22) = happyShift action_6
action_47 (25) = happyShift action_7
action_47 (26) = happyShift action_8
action_47 (27) = happyShift action_9
action_47 (28) = happyShift action_10
action_47 (29) = happyShift action_11
action_47 (38) = happyShift action_12
action_47 (39) = happyShift action_13
action_47 (4) = happyGoto action_57
action_47 _ = happyFail (happyExpListPerState 47)

action_48 (6) = happyShift action_2
action_48 (9) = happyShift action_4
action_48 (21) = happyShift action_5
action_48 (22) = happyShift action_6
action_48 (25) = happyShift action_7
action_48 (26) = happyShift action_8
action_48 (27) = happyShift action_9
action_48 (28) = happyShift action_10
action_48 (29) = happyShift action_11
action_48 (38) = happyShift action_12
action_48 (39) = happyShift action_13
action_48 (4) = happyGoto action_56
action_48 _ = happyFail (happyExpListPerState 48)

action_49 (9) = happyShift action_53
action_49 (33) = happyShift action_54
action_49 (34) = happyShift action_55
action_49 (5) = happyGoto action_52
action_49 _ = happyFail (happyExpListPerState 49)

action_50 (6) = happyShift action_2
action_50 (9) = happyShift action_4
action_50 (21) = happyShift action_5
action_50 (22) = happyShift action_6
action_50 (25) = happyShift action_7
action_50 (26) = happyShift action_8
action_50 (27) = happyShift action_9
action_50 (28) = happyShift action_10
action_50 (29) = happyShift action_11
action_50 (38) = happyShift action_12
action_50 (39) = happyShift action_13
action_50 (4) = happyGoto action_51
action_50 _ = happyFail (happyExpListPerState 50)

action_51 (6) = happyShift action_2
action_51 (7) = happyShift action_22
action_51 (8) = happyShift action_23
action_51 (9) = happyShift action_4
action_51 (11) = happyShift action_24
action_51 (12) = happyShift action_25
action_51 (13) = happyShift action_26
action_51 (14) = happyShift action_27
action_51 (15) = happyShift action_28
action_51 (16) = happyShift action_29
action_51 (17) = happyShift action_30
action_51 (18) = happyShift action_31
action_51 (19) = happyShift action_32
action_51 (20) = happyShift action_33
action_51 (21) = happyShift action_5
action_51 (22) = happyShift action_6
action_51 (25) = happyShift action_7
action_51 (26) = happyShift action_8
action_51 (27) = happyShift action_9
action_51 (28) = happyShift action_10
action_51 (29) = happyShift action_11
action_51 (36) = happyShift action_63
action_51 (38) = happyShift action_12
action_51 (39) = happyShift action_13
action_51 (4) = happyGoto action_21
action_51 _ = happyFail (happyExpListPerState 51)

action_52 (31) = happyShift action_61
action_52 (32) = happyShift action_62
action_52 _ = happyFail (happyExpListPerState 52)

action_53 (9) = happyShift action_53
action_53 (33) = happyShift action_54
action_53 (34) = happyShift action_55
action_53 (5) = happyGoto action_60
action_53 _ = happyFail (happyExpListPerState 53)

action_54 _ = happyReduce_26

action_55 _ = happyReduce_27

action_56 (6) = happyShift action_2
action_56 (7) = happyShift action_22
action_56 (8) = happyShift action_23
action_56 (9) = happyShift action_4
action_56 (11) = happyShift action_24
action_56 (12) = happyShift action_25
action_56 (13) = happyShift action_26
action_56 (14) = happyShift action_27
action_56 (15) = happyShift action_28
action_56 (16) = happyShift action_29
action_56 (17) = happyShift action_30
action_56 (18) = happyShift action_31
action_56 (19) = happyShift action_32
action_56 (20) = happyShift action_33
action_56 (21) = happyShift action_5
action_56 (22) = happyShift action_6
action_56 (24) = happyShift action_59
action_56 (25) = happyShift action_7
action_56 (26) = happyShift action_8
action_56 (27) = happyShift action_9
action_56 (28) = happyShift action_10
action_56 (29) = happyShift action_11
action_56 (38) = happyShift action_12
action_56 (39) = happyShift action_13
action_56 (4) = happyGoto action_21
action_56 _ = happyFail (happyExpListPerState 56)

action_57 (6) = happyShift action_2
action_57 (7) = happyShift action_22
action_57 (8) = happyShift action_23
action_57 (9) = happyShift action_4
action_57 (10) = happyShift action_58
action_57 (11) = happyShift action_24
action_57 (12) = happyShift action_25
action_57 (13) = happyShift action_26
action_57 (14) = happyShift action_27
action_57 (15) = happyShift action_28
action_57 (16) = happyShift action_29
action_57 (17) = happyShift action_30
action_57 (18) = happyShift action_31
action_57 (19) = happyShift action_32
action_57 (20) = happyShift action_33
action_57 (21) = happyShift action_5
action_57 (22) = happyShift action_6
action_57 (25) = happyShift action_7
action_57 (26) = happyShift action_8
action_57 (27) = happyShift action_9
action_57 (28) = happyShift action_10
action_57 (29) = happyShift action_11
action_57 (38) = happyShift action_12
action_57 (39) = happyShift action_13
action_57 (4) = happyGoto action_21
action_57 _ = happyFail (happyExpListPerState 57)

action_58 _ = happyReduce_23

action_59 (6) = happyShift action_2
action_59 (9) = happyShift action_4
action_59 (21) = happyShift action_5
action_59 (22) = happyShift action_6
action_59 (25) = happyShift action_7
action_59 (26) = happyShift action_8
action_59 (27) = happyShift action_9
action_59 (28) = happyShift action_10
action_59 (29) = happyShift action_11
action_59 (38) = happyShift action_12
action_59 (39) = happyShift action_13
action_59 (4) = happyGoto action_69
action_59 _ = happyFail (happyExpListPerState 59)

action_60 (10) = happyShift action_67
action_60 (32) = happyShift action_62
action_60 (37) = happyShift action_68
action_60 _ = happyFail (happyExpListPerState 60)

action_61 (6) = happyShift action_2
action_61 (9) = happyShift action_4
action_61 (21) = happyShift action_5
action_61 (22) = happyShift action_6
action_61 (25) = happyShift action_7
action_61 (26) = happyShift action_8
action_61 (27) = happyShift action_9
action_61 (28) = happyShift action_10
action_61 (29) = happyShift action_11
action_61 (38) = happyShift action_12
action_61 (39) = happyShift action_13
action_61 (4) = happyGoto action_66
action_61 _ = happyFail (happyExpListPerState 61)

action_62 (9) = happyShift action_53
action_62 (33) = happyShift action_54
action_62 (34) = happyShift action_55
action_62 (5) = happyGoto action_65
action_62 _ = happyFail (happyExpListPerState 62)

action_63 (6) = happyShift action_2
action_63 (9) = happyShift action_4
action_63 (21) = happyShift action_5
action_63 (22) = happyShift action_6
action_63 (25) = happyShift action_7
action_63 (26) = happyShift action_8
action_63 (27) = happyShift action_9
action_63 (28) = happyShift action_10
action_63 (29) = happyShift action_11
action_63 (38) = happyShift action_12
action_63 (39) = happyShift action_13
action_63 (4) = happyGoto action_64
action_63 _ = happyFail (happyExpListPerState 63)

action_64 (6) = happyShift action_2
action_64 (7) = happyShift action_22
action_64 (8) = happyShift action_23
action_64 (9) = happyShift action_4
action_64 (11) = happyShift action_24
action_64 (12) = happyShift action_25
action_64 (13) = happyShift action_26
action_64 (14) = happyShift action_27
action_64 (15) = happyShift action_28
action_64 (16) = happyShift action_29
action_64 (17) = happyShift action_30
action_64 (18) = happyShift action_31
action_64 (19) = happyShift action_32
action_64 (20) = happyShift action_33
action_64 (21) = happyShift action_5
action_64 (22) = happyShift action_6
action_64 (25) = happyShift action_7
action_64 (26) = happyShift action_8
action_64 (27) = happyShift action_9
action_64 (28) = happyShift action_10
action_64 (29) = happyShift action_11
action_64 (38) = happyShift action_12
action_64 (39) = happyShift action_13
action_64 (4) = happyGoto action_21
action_64 _ = happyReduce_22

action_65 (32) = happyShift action_62
action_65 _ = happyReduce_28

action_66 (6) = happyShift action_2
action_66 (7) = happyShift action_22
action_66 (8) = happyShift action_23
action_66 (9) = happyShift action_4
action_66 (11) = happyShift action_24
action_66 (12) = happyShift action_25
action_66 (13) = happyShift action_26
action_66 (14) = happyShift action_27
action_66 (15) = happyShift action_28
action_66 (16) = happyShift action_29
action_66 (17) = happyShift action_30
action_66 (18) = happyShift action_31
action_66 (19) = happyShift action_32
action_66 (20) = happyShift action_33
action_66 (21) = happyShift action_5
action_66 (22) = happyShift action_6
action_66 (25) = happyShift action_7
action_66 (26) = happyShift action_8
action_66 (27) = happyShift action_9
action_66 (28) = happyShift action_10
action_66 (29) = happyShift action_11
action_66 (38) = happyShift action_12
action_66 (39) = happyShift action_13
action_66 (4) = happyGoto action_21
action_66 _ = happyReduce_20

action_67 _ = happyReduce_29

action_68 (9) = happyShift action_53
action_68 (33) = happyShift action_54
action_68 (34) = happyShift action_55
action_68 (5) = happyGoto action_70
action_68 _ = happyFail (happyExpListPerState 68)

action_69 (6) = happyShift action_2
action_69 (7) = happyShift action_22
action_69 (8) = happyShift action_23
action_69 (9) = happyShift action_4
action_69 (11) = happyShift action_24
action_69 (12) = happyShift action_25
action_69 (13) = happyShift action_26
action_69 (14) = happyShift action_27
action_69 (15) = happyShift action_28
action_69 (16) = happyShift action_29
action_69 (17) = happyShift action_30
action_69 (18) = happyShift action_31
action_69 (19) = happyShift action_32
action_69 (20) = happyShift action_33
action_69 (21) = happyShift action_5
action_69 (22) = happyShift action_6
action_69 (25) = happyShift action_7
action_69 (26) = happyShift action_8
action_69 (27) = happyShift action_9
action_69 (28) = happyShift action_10
action_69 (29) = happyShift action_11
action_69 (38) = happyShift action_12
action_69 (39) = happyShift action_13
action_69 (4) = happyGoto action_21
action_69 _ = happyReduce_16

action_70 (10) = happyShift action_71
action_70 (32) = happyShift action_62
action_70 _ = happyFail (happyExpListPerState 70)

action_71 _ = happyReduce_30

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

happyReduce_22 = happyReduce 6 4 happyReduction_22
happyReduction_22 ((HappyAbsSyn4  happy_var_6) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyTerminal (TokVar happy_var_2)) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (Let happy_var_2 happy_var_4 happy_var_6
	) `HappyStk` happyRest

happyReduce_23 = happyReduce 5 4 happyReduction_23
happyReduction_23 (_ `HappyStk`
	(HappyAbsSyn4  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn4  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn4
		 (Tuple happy_var_2 happy_var_4
	) `HappyStk` happyRest

happyReduce_24 = happySpecReduce_2  4 happyReduction_24
happyReduction_24 (HappyAbsSyn4  happy_var_2)
	_
	 =  HappyAbsSyn4
		 (Fst happy_var_2
	)
happyReduction_24 _ _  = notHappyAtAll 

happyReduce_25 = happySpecReduce_2  4 happyReduction_25
happyReduction_25 (HappyAbsSyn4  happy_var_2)
	_
	 =  HappyAbsSyn4
		 (Snd happy_var_2
	)
happyReduction_25 _ _  = notHappyAtAll 

happyReduce_26 = happySpecReduce_1  5 happyReduction_26
happyReduction_26 _
	 =  HappyAbsSyn5
		 (TInt
	)

happyReduce_27 = happySpecReduce_1  5 happyReduction_27
happyReduction_27 _
	 =  HappyAbsSyn5
		 (TBool
	)

happyReduce_28 = happySpecReduce_3  5 happyReduction_28
happyReduction_28 (HappyAbsSyn5  happy_var_3)
	_
	(HappyAbsSyn5  happy_var_1)
	 =  HappyAbsSyn5
		 (TFun happy_var_1 happy_var_3
	)
happyReduction_28 _ _ _  = notHappyAtAll 

happyReduce_29 = happySpecReduce_3  5 happyReduction_29
happyReduction_29 _
	(HappyAbsSyn5  happy_var_2)
	_
	 =  HappyAbsSyn5
		 (happy_var_2
	)
happyReduction_29 _ _ _  = notHappyAtAll 

happyReduce_30 = happyReduce 5 5 happyReduction_30
happyReduction_30 (_ `HappyStk`
	(HappyAbsSyn5  happy_var_4) `HappyStk`
	_ `HappyStk`
	(HappyAbsSyn5  happy_var_2) `HappyStk`
	_ `HappyStk`
	happyRest)
	 = HappyAbsSyn5
		 (TTuple happy_var_2 happy_var_4
	) `HappyStk` happyRest

happyNewToken action sts stk [] =
	action 40 40 notHappyAtAll (HappyState action) sts stk []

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
	TokAssign -> cont 35;
	TokIn -> cont 36;
	TokComma -> cont 37;
	TokFst -> cont 38;
	TokSnd -> cont 39;
	_ -> happyError' ((tk:tks), [])
	}

happyError_ explist 40 tk tks = happyError' (tks, explist)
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
