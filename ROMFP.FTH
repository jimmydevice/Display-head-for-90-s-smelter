( ROMable Software Floating Point                11:35 05/12/90 )
( For use with 32-bit Metacompiler targets.                     )
                                                               
( The original version of package was written by Martin Tracy.  )
( It was adapted for 32-bit Forth by Rick Wilton and modified   )
( for ROMability by Ray Duncan.                                 )
( Modified by Jim Davis for reentrancy with the RTE multitasker )
                                                               
( Copyright 1984-1989 Laboratory Microsystems Inc.              )
( and Micromotion Inc.  All Rights Reserved                     )
( Copyright 1990, Real Time Engineering                         )                                                               
                                                               
( NOTES on the SFP extension                   09:27 11/14/85 )
                                                               
( Each floating-point number [fp] has a packed 32-bit mantissa  )
( and a signed 16-bit exponent [sign-extended to 32 bits]. The  )
( exponent is assumed to be on top of the stack, with the       )
( mantissa directly underneath.                                 )
                                                               
( The format of the mantissa is:                                )
                                                               
(   bit     31: sign bit.                                       )
(   bits 30->0: unsigned normalized [bit 30=1] value.           )
                                                               
( This format gives 9+ digits of precision, the same as a doubl )
( number.  The range is virtually unlimited.                    )
                                                               
                                                               
( NOTES on the SFP extension                     11:36 05/12/90 )
                                                               
( Zero is always generated with all bits zeroed.  Functions     )
( which test for zero test bits 31->16 only [OVER 0=].          )
( This means that neither -zero nor denormalized numbers are    )
( generated or allowed.                                         )
                                                               
( Reference:  "The FVG Standard Floating-Point Extension",      )
(                   Dr. Dobb's Journal, September 1984.         )
                                                               
: U2/ ( n1 -- n2 )  -1 SHIFT ;                                 
                                                               
: >SHIFT  ( n1 u -- n2 )      ( denormalize: signed right shift )
   0 MAX  32 MIN  0 ?DO  2/  LOOP ;                            
                                                               
( FP stack and memory operators                  11:36 05/12/90 )
HEADERS HEX                                                    
                                                               
                                                               
8 CONSTANT F#BYTES   ( # of bytes per floating point number.    )
        ( cell 0:  hi: zero  low: exponent                      )
        ( cell 1:  hi: hi-order mantissa                        )
        (          lo: lo-order mantissa.                       )
                                                               
-HEADERS                                                       
7FFFFFFF CONSTANT POSMAX       ( maximum positive 32-bit number )
80000000 CONSTANT NEGMIN       ( minimum negative 32-bit number )
HEADERS                                                        
                                                               
DECIMAL                                                        
( FP stack and memory operators                09:04 11/14/85 )
                                                               
( these definitions assume F#BYTES = 8                          )
                                                               
: F@  ( addr -- r )   2@ ;                                     
: F!  ( r addr --)    2! ;                                     
: FDUP   2DUP ;                                                
: FDROP  2DROP ;                                               
: FSWAP  2SWAP ;                                               
: FOVER  2OVER ;                                               
: FROT   2ROT ;                                                
: FPICK  1+ 2* DUP PICK SWAP 1- PICK ;                         
: FROLL  1+ 2* DUP ROLL SWAP 1- ROLL ;                         
                                                               
( FP data structures                           09:06 11/14/85 )
                                                               
: FCONSTANT  2CONSTANT ;                                       
: FVARIABLE  2VARIABLE ;                                       
                                                               
: FTABLE  ( compile: -- )                                      
          ( execute: n -- r )                                  
  CREATE                                                       
  DOES>   SWAP F#BYTES * +  F@  ;                              
                                                               
                                                               
( Sign primitives                                11:36 05/12/90 )
-HEADERS                                                       
                                                               
: EXTRACT-SIGN ( mant -- unsigned_mant sign )                  
   DUP POSMAX AND                           ( set sign bit to 0 )
   SWAP NEGMIN AND ;                         ( isolate sign bit )
                                                               
: +SIGN  ( m x -- um x s )                                     
( Removes sign bit from mantissa m.                             )
( Leaves mantissa denormalized one bit [bit 31 is 0].           )
( Sign s is either 80000000h [negative] or 0 [positive].        )
( Used by EXACT? and F>DX10.                                    )
   >R  EXTRACT-SIGN                  ( stack: -- abs[mant] sign )
   R>  SWAP ;                                                  
                                                               
HEADERS                                                        
( Sign primitives                              09:57 11/14/85 )
                                                               
: FABS     ( r1 -- r2 )                  ( absolute value of r1 )
   >R POSMAX AND R> ;                                          
                                                               
: FNEGATE  ( r1 -- r2 )                ( two's complement of r1 )
   OVER 0<>                                      ( ignore +zero )
   IF >R NEGMIN XOR R> THEN ;                 ( toggle sign bit )
                                                               
                                                               
( Sign primitives                                11:36 05/12/90 )
-HEADERS                                                       
                                                               
: +SIGNS  ( mA mB n1 n2 -- umA umB n1 n2 sA sB )               
( Removes sign bits from mantissas mA and mB.                   )
( sA and sB are either 80000000 [negative] or 0 [positive].     )
( Leaves mantissas denormalized one bit [bit 31 is 0].          )
( Used by F+ and F-.                                            )
   >R >R                      ( preserve exponents on ret stack )
   >R EXTRACT-SIGN                           ( stack: -- umA sA )
   R> EXTRACT-SIGN                    ( stack: -- umA sA umB sB )
   ROT SWAP                           ( stack: -- umA umB sA sB )
   R> R> 2SWAP ;                    ( swap exponents with signs )
                                                               
HEADERS                                                        
                                                               
( Error conditions                                   18FEB84MJT )
                                                               
                                                               
( floating point status word:                                   )
                                                               
( bit 0: overflow.     bit 1: underflow.                        )
( bit 2: zero divide.                                           )
( bit 3: conv. ovflo.  bit 4: conv. unflo.                      )
( bit 5: logarithm=0.  bit 6: logarithm<0.                      )
( bit 7: x^1/2 <0.     bit 8: arcsin/arcos domain.              )
                                                               
                                                               
( Error conditions                               11:36 05/12/90 )
HEX -HEADERS                                                   
                                                               
: (FPERR)  ( r1 err# -- r2 )                                   
( set FPSTAT and force FBIG or FSMALL as needed.                )
   DUP FPSTAT @ OR FPSTAT !                                    
(  DUP 4  AND ABORT" divide real by zero"                       )
(  DUP 80 AND ABORT" sqrt of negative real"                     )
   DUP 2D AND                           ( overflow, log=0, zdiv )
   IF  2DROP 0<         ( drop err# and exponent, test mantissa )
       IF -1 ELSE POSMAX THEN      ( leave appropriate mantissa )
       7FFF EXIT                                 ( new exponent )
   THEN                                                        
   12 AND IF  FDROP  0. THEN ;                      ( underflow )
                                                               
DECIMAL                                                        
( Error conditions                               11:36 05/12/90 )
                                                               
                                                               
HEADERS                                                        
                                                               
( r1 err-bit# -- r2;  fp error action. )                       
: FPERR     'FPERR PERFORM ;                                   
                                                               
                                                               
( Error conditions                             08:42 11/23/84 )
                                                               
: .FPERR        FPSTAT @                                       
                DUP 1   AND IF CR ." overflow"  THEN           
                DUP 2   AND IF CR ." underflow" THEN           
                DUP 4   AND IF CR ." zero divide" THEN         
                DUP 8   AND IF CR ." conversion overflow" THEN 
                DUP 16  AND IF CR ." conversion underflow" THEN
                DUP 32  AND IF CR ." log of zero" THEN         
                DUP 64  AND IF CR ." log of n<0" THEN          
                DUP 128 AND IF CR ." sqrt of n<0" THEN         
                DUP 256 AND IF CR ." arcsin/arccos domain" THEN
                IF CR THEN ;                                   
                                                               
                                                               
                                                               
( A<B?  used by F+ and F-                        11:36 05/12/90 )
-HEADERS                                                       
: M<M?  ( mA mB -- mA mB flag )                                
( non-destructive compare of mA and mB--true if mA < mB.        )
( Magnitude only comparison --the sign bits are ignored.        )
   OVER POSMAX AND  OVER POSMAX AND  < ;                       
                                                               
: A<B?  ( mA mB xA xB -- mA mB xA xB flag )                    
( non-destructive exact compare.  TRUE if A<B.                  )
( Signed compare is done on exponents.                          )
( If equal, magnitude only compare is done on mantissas.        )
( Assumes that neither A nor B is zero.                         )
   2DUP  <>                                           ( xA<>xB? )
   IF  2DUP < EXIT THEN             ( yes, so compare exponents )
   >R >R  M<M?  R> R>  ROT  ;                                  
                                                               
( Normalize and denormalize                    16:35 11/14/85 )
                                                               
: +EXP  ( m1 x1 n -- m1 x2 )                                   
( Adds n to exponent x1, checking overflow.                     )
   2DUP XOR 0<                                 ( signs unequal? )
   IF   +                               ( yes, just add them up )
   ELSE OVER +                                     ( no, add .. )
        TUCK XOR 0<          ( .. signs changed?  If yes, error )
        IF DUP 0<                                              
           IF 1 ELSE 2 THEN           ( 1=overflow, 2=underflow )
           FPERR                           ( call error routine )
        THEN                                                   
   THEN  ;                                                     
                                                               
                                                               
                                                               
( Repack number                                11:39 11/14/85 )
                                                               
: UNORM   ( um1 x1 -- um2 x2 )                                 
( renormalizes mantissa until bit 31=1, adjusting exponent.     )
( Assumes um1 is not zero.                                      )
   BEGIN  OVER 0< NOT                             ( bit 31 off? )
   WHILE  >R 2*  R> 1-                                         
   REPEAT  ;                                                   
                                                               
( Repack number                                11:51 11/14/85 )
                                                               
: REPACK  ( um x1 s -- m x2 )                                  
( renormalizes mantissa, adjusting exponent.                    )
( Rotates sign bit into mantissa um.                            )
( Zeroes are forced positive, with exponent zeroed.             )
   2 PICK 0=                                 ( is mantissa = 0? )
   IF   2DROP 0           ( yes, drop sign and old exp, leave 0 )
   ELSE >R >R             ( move sign and exponent to ret stack )
        1 UNORM                            ( stack: -- mant exp )
        R> +EXP                               ( adjust exponent )
        SWAP U2/                           ( stack: exp mant>>1 )
        R> OR                            ( set sign bit in mant )
        SWAP                              ( restore stack order )
   THEN ;                                                      
                                                               
( F+                                             11:36 05/12/90 )
HEADERS                                                        
: F+ ( r1 r2 -- r3 )                            ( adds r1 to r2 )
   OVER   0= IF FDROP EXIT THEN                ( exit if r2 = 0 )
   3 PICK 0= IF FSWAP FDROP EXIT THEN          ( exit if r1 = 0 )
   ROT SWAP A<B?   ( nondestructive compare, flag=true if r1<r2 )
   IF  SWAP 2SWAP SWAP 2SWAP THEN               ( force r1 > r2 )
   OVER  >R - R>                   ( stack: -- m1 m2 [x1-x2] x1 )
   +SIGNS                    ( stack: -- m1 m2 [x1-x2] x1 s1 s2 )
   OVER >R                                        ( rstk: -- s1 )
   XOR SWAP                ( stack: -- m1 m2 [x1-x2] [s1Xs2] x1 )
   >R >R      ( stack: -- m1 m2 [x1-x2], rstk: -- s1 x1 [s1Xs2] )
   >SHIFT                             ( stack: -- m1 shifted_m2 )
   R> IF - ELSE + THEN    ( if signs differ, subtract mantissas )
   R> R> REPACK ;                     ( restore exponent & sign )
                                                               
( F-                                           16:42 11/14/85 )
                                                               
: F- ( r1 r2 -- r3 )                                           
   FNEGATE                                        ( change sign )
   F+  ;                                                  ( add )
                                                               
                                                               
( F*                                           17:05 11/14/85 )
                                                               
: F* ( r1 r2 -- r3 )                      ( multiplies r1 by r2 )
   OVER   0= IF FDROP FDROP 0 0 EXIT THEN        ( if r1=0 exit )
   3 PICK 0= IF FDROP FDROP 0 0 EXIT THEN        ( if r2=0 exit )
   ROT SWAP +SIGNS                ( stack: -- m1 m2 x1 x2 s1 s2 )
   XOR >R             ( stack: -- m1 m2 x1 x2, rstk: -- [s1Xs2] )
   +EXP >R            ( stack: m1 m2,  rstk: -- [s1Xx2] [x1+x2] )
   2*                              ( avoids exponent adjustment )
   UM* SWAP DROP          ( multiply, preserve lo-order 32 bits )
   R> R> REPACK  ;                                             
                                                               
( F/                                           17:14 11/14/85 )
                                                               
: F/ ( r1 r2 -- r3 )                         ( divides r1 by r2 )
   OVER   0= IF FDROP 4 FPERR EXIT THEN         ( error if r2=0 )
   3 PICK 0= IF FDROP         EXIT THEN        ( r1=0, result=0 )
   ROT SWAP +SIGNS                ( stack: -- m1 m2 x1 x2 s1 s2 )
   XOR >R             ( stack: -- m1 m2 x1 x2, rstk: -- [s1Xs2] )
   NEGATE                    ( change sign of x2, then multiply )
   +EXP >R            ( stack: m1 m2,  rstk: -- [s1Xx2] [x1+x2] )
   2*       ( guarantees umA < umB to prevent division overflow )
   0 ROT ROT UM/MOD SWAP DROP                 ( unsigned divide )
   R> R> REPACK  ;                                             
                                                               
( Output conversion table                        10:31 05/12/90 )
HEX -HEADERS                                                   
FTABLE XTWOS                                                   
( mant.    2^ 10^ packed   position                             )
 77359400  -1  09 COMBINE  , ,  ( 2**-31 = OFFSET )            
 66666667  -2 -01 COMBINE  , ,  ( 2**1 )                       
 66666667  -1 -01 COMBINE  , ,  ( 2**2 )                       
 51EB851F  -2 -02 COMBINE  , ,  ( 2**4 )                       
 4189374C  -1 -03 COMBINE  , ,  ( 2**8 )                       
 431BDE83  -3 -06 COMBINE  , ,  ( 2**16 )                      
 6DF37F68  -1 -0A COMBINE  , ,  ( 2**32 )                      
 5E728432  -2 -14 COMBINE  , ,  ( 2**64 )                      
 571CBEC6  -1 -27 COMBINE  , ,  ( 2**128 )                     
 586F329C  -3  4C COMBINE  , ,  ( 2**-256 )                    
                                                               
( Conversion primitives                          11:36 05/12/90 )
                                                               
: HBIT#  ( n1 -- n2 index )                                    
( finds and deletes hi-order bit, leaving its index.            )
( 0 has index 0, 1 has index 1, etc.                            )
   0 OVER                                                      
   IF   BEGIN  OVER 8000 <                                     
        WHILE  SWAP 2* SWAP 1+                                 
        REPEAT >R  7FFF AND  R@ >SHIFT  10 R> -                
   THEN  ;                                                     
                                                               
( propagate sign bit of 8-bit number; byte -- n )              
: B>S       0FF AND DUP 80 AND                                 
            IF -100 OR THEN ;                                  
                                                               
                                                               
( #00                                          09:49 11/15/85 )
                                                               
DECIMAL                                                        
: #00  ( n x -- n x #zeros )                                   
( counts number of low-order zero bits in n.                    )
   >R                                              ( preserve x )
   DUP  0                                   ( initial count = 0 )
   32 0 DO                                                     
    OVER 1 AND IF  LEAVE  THEN     ( exit if low-order bit <> 0 )
    >R  2/                                  ( shift n rightward )
    R> 1+                                     ( increment count )
        LOOP                                                   
   SWAP DROP                        ( get rid of shifted number )
   R> SWAP ;                          ( put exponent onto stack )
                                                               
                                                               
( EXACT?  shortcut for exact conversions         11:36 05/12/90 )
                                                               
: EXACT?  ( m x -- m x false | n 0 true )                      
( true if r can be exactly converted to n.                      )
( If true, r is converted to n and exponent is zeroed.          )
( Zero has an exponent of zero and is exact.                    )
   DUP 32 < OVER 0< NOT AND  DUP             ( 0<=x<32 if exact )
   IF  DROP                        ( get rid of comparison flag )
       #00 31 SWAP -                                           
       OVER > NOT DUP                          ( enough zeroes? )
       IF   DROP                   ( get rid of comparison flag )
            31 SWAP -  +SIGN >R  >SHIFT                        
            R> 0< IF NEGATE THEN  0 TRUE                       
       THEN                                                    
   THEN ;                                                      
                                                               
( UNPACK  primitive for output conversion        11:36 05/12/90 )
                                                               
: UNPACK  ( r -- n x10 )    ( converts r to integer mantissa .. )
                                   ( .. and exponent of base 10 )
   EXACT?  IF EXIT THEN     ( convert to full-precision integer )
   0 XTWOS SPLIT  B>S X10 !  B>S F*              ( 2**31 offset )
   DUP  255 > IF   9 FPERR  EXIT  THEN    ( conversion overflow )
   DUP -256 < IF  18 FPERR  EXIT  THEN   ( conversion underflow )
   SPLIT NEGATE COMBINE                 ( 9-bit absolute number )
   BEGIN DUP 0>           ( F* by each 2**hi-order-exponent-bit )
   WHILE  HBIT# XTWOS SPLIT B>S X10 +!  B>S F*                 
   REPEAT                                                      
   +SIGN >R  NEGATE >SHIFT               ( convert m to integer )
   R>  0< IF NEGATE THEN                          ( adjust sign )
   X10 @  NEGATE ;                                ( power of 10 )
                                                               
( Input conversion table                         11:36 05/12/90 )
HEX                                                            
                                                               
FTABLE XTENS                                                   
 50000000    4  , ,  ( 10**1 )                                 
 64000000    7  , ,  ( 10**2 )                                 
 4E200000    E  , ,  ( 10**4 )                                 
 5F5E1000   1B  , ,  ( 10**8 )                                 
 470DE4E0   36  , ,  ( 10**16 )                                
 4EE2D6D4   6B  , ,  ( 10**32 )                                
 613C0FA5   D5  , ,  ( 10**64 )                                
 6EE8233E -1A9  , ,  ( 10**-128 )                              
                                                               
                                                               
                                                               
                                                               
( Primitive for input conversion                 11:36 05/12/90 )
                                                               
: PACK ( n x10 -- r )        ( converts integer mantissa and .. )
                                     ( .. base 10 exponent to r )
   >R  DUP >R  ABS  1F                  ( convert n to mantissa )
   R>  NEGMIN AND   REPACK  R>                                 
   DUP  7F > IF DROP 1 FPERR  EXIT  THEN             ( overflow )
   DUP -80 < IF DROP 2 FPERR  EXIT  THEN            ( underflow )
   0FF AND                              ( 8-bit absolute number )
   BEGIN  HBIT# DUP      ( F* by each 10**hi-order-exponent-bit )
   WHILE  SWAP >R  1- XTENS F*  R>                             
   REPEAT 2DROP  ;                                             
                                                               
DECIMAL                                                        
                                                               
                                                               
( FIX and FLOAT                                12:21 11/15/85 )
                                                               
: (FIX)  ( r -- n #bits )   ( converts r to integer if possible )
   OVER 0= IF             EXIT  THEN                     ( zero )
   DUP  0< IF  FDROP  0 0 EXIT  THEN ( negative exponent, use 0 )
   31 SWAP -                             ( #bits to shift right )
   DUP 0<                                      ( if r > 2^31 .. )
   IF   8 FPERR 0=                  ( .. it's an overflow error )
   THEN ;                                                      
                                                               
                                                               
( INT  FIX                                       11:36 05/12/90 )
HEADERS                                                        
                                                               
: INT    ( r -- d )                            ( r is truncated )
   (FIX) +SIGN >R              ( stack: -- u x, rstack: -- sign )
   NEGATE SHIFT  R> 0< IF NEGATE THEN      ( convert to integer )
   S>D ;    ( convert to long integer for symmetry with 8087 .. )
                                                               
: FIX    ( r -- d )                              ( r is rounded )
   (FIX)  +SIGN >R                                             
   ?DUP                                 ( if non-zero, round it )
   IF  1- NEGATE SHIFT  1+ 2/  THEN                            
   R> 0< IF NEGATE                                             
   THEN S>D  ;              ( set sign, convert to long integer )
                                                               
                                                               
( FLOAT                                          11:36 05/12/90 )
DECIMAL -HEADERS                                               
                                                               
: DPACK ( d x10 -- r )                                         
   BEGIN >R                          ( save x10 on return stack )
         2DUP DABS POSMAX 0 D>   ( is characteristic > 32 bits? )
   WHILE 10 D/                    ( divide characteristic by 10 )
         R> 1+                           ( increase power of 10 )
   REPEAT                                                      
   DROP                              ( discard hi-order 32 bits )
   R>                                             ( power of 10 )
   PACK ;                                     ( convert to real )
                                                               
HEADERS                                                        
: FLOAT ( d -- r )  0 DPACK ;                     ( power of 10 )
                                                               
( S>F  D>F  F>D  F>S                           13:41 11/15/85 )
                                                               
( n -- r )                                                     
: S>F   0 PACK ;                                               
                                                               
( d --- r )                                                    
: D>F   FLOAT ;                                                
                                                               
( r --- d )                                                    
: F>D   FIX ;                                                  
                                                               
( r --- n )                                                    
: F>S   FIX DROP ;                                             
                                                               
                                                               
                                                               
( Input                                          11:36 05/12/90 )
-HEADERS                                                       
                                                               
                                                               
: CHSIGN ( ^str -- ^str )              ( detect signs in string )
   DUP 1+ C@                                    ( get character )
   DUP ASCII - =                           ( is character = '-' )
   DUP -CHF !                                       ( save flag )
   IF   DROP 1+     ( '-' found, so increment pointer to string )
   ELSE ASCII + =                          ( is character a '+' )
        IF 1+ THEN                      ( yes, so point past it )
   THEN ;                                                      
                                                               
                                                               
                                                               
( ?D>S                                         15:14 11/15/85 )
                                                               
: ?D>S ( d -- n flag )              ( converts double to single )
                            ( flag is false if conversion is ok )
   OVER 0<        ( -1 if low 32 bits of D is < 0, or 0 if >= 0 )
   XOR 0<> ;         ( 0 if hi 32 bits = 0 and low 32 bits >= 0 )
                     (                      OR                  )
                     (      hi 32 bits = -1 and low 32 bits < 0 )
                                                               
: ?BAD-EOS ( addr -- flag )           ( flag is true if char .. )
   C@ DUP BL <>               ( .. at addr is not null or blank )
      SWAP 0<> AND ;                                           
                                                               
                                                               
( CONV-EXP                                       11:36 05/12/90 )
                                                               
: CONV-EXP ( d addr -- d x10 TRUE | d FALSE )                  
   CHSIGN                                ( check for '+' or '-' )
   >R 0. R> CONVERT                    ( convert exponent value )
   >R  -CHF @ 0< IF DNEGATE THEN     ( change sign if necessary )
   ?D>S                              ( convert result to single )
   IF   -CHF @ IF 2 ELSE 1 THEN           ( 2=under, 1=overflow )
        FPERR                          ( stack: d x err# -- d x )
        R> DROP FALSE                ( discard addr, leave flag )
   ELSE DPL @ 0 MAX  -       ( subtract decimal places from x10 )
        R> ?BAD-EOS           ( string must end with BL or null )
        IF   DROP FALSE                     ( stack: -- d FALSE )
        ELSE TRUE THEN                   ( stack: -- d x10 TRUE )
   THEN ;                                                      
                                                               
( Input                                          11:36 05/12/90 )
                                                               
: CONV-CHARC ( ^string -- d addr )                             
( converts characteristic to long integer, sets DPL             )
                                                               
   -1 DPL !                         ( presume no decimal places )
   CHSIGN                    ( check for sign of characteristic )
   >R 0. R> CONVERT                ( convert 1st part of string )
   DUP C@ ASCII . =        ( was end of string a decimal point? )
   IF   DUP >R                   ( yes, so preserve dec pt addr )
        CONVERT                ( convert digits right of dec pt )
        DUP R> - 1- DPL !    ( save # digits right of dec point )
   THEN                                                        
   >R  -CHF @ 0< IF DNEGATE THEN R> ;   ( chg sign if necessary )
                                                               
                                                               
( NUMBER?'                                       11:36 05/12/90 )
                                                               
: fnumber?  ( ^string -- d 0  <or>  d -1  <or>  r 1 )          
( Converts string to long integer or real.                      )
( Returns -1 if d; 1 if r; 0 if invalid string.                 )
                                                               
   CONV-CHARC                          ( convert characteristic )
   DUP C@ ASCII E =             ( look for an exponent to parse )
   IF   CONV-EXP                             ( convert exponent )
        IF   DPACK 1                            ( stack: -- r 1 )
        ELSE 0                                  ( stack: -- d 0 )
        THEN                                                   
   ELSE ?BAD-EOS NOT                  ( stack: -- d 0 <or> d -1 )
   THEN ;                                                      
                                                               
                                                               
( Input                                          11:36 05/12/90 )
HEADERS                                                        
                                                               
: FNUMBER? ( ^str -- r flag )                                  
( floating point analog of system word NUMBER?                  )
   fnumber?                    ( call all-purpose input routine )
   0> ;                     ( if a real was input, flag is true )
                                                               
: FNUMBER  ( ^str --- r ; aborts if illegal string )           
   FNUMBER? 0= ABORT" real number syntax error" ;              
                                                               
                                                               
( Input                                          11:36 05/12/90 )
( these are analogs of the normal System NUMBER, and /NUMBER ) 
( they must be vectored in at the same times as NUMBER?' )     
                                                               
-HEADERS                                                       
                                                               
( xx 0 | d -1 | r 1 --- )                                      
: fnumber,      DUP 0= ?UNDEF                    ( not a number )
                1 =                                            
                IF    [COMPILE] DLITERAL         ( compile real )
                ELSE  DPL @ 0<              ( DPL=-1 if integer )
                      IF   DROP [COMPILE] LITERAL              
                      ELSE      [COMPILE] DLITERAL             
                      THEN                                     
                THEN ;                                         
                                                               
( Input                                          11:36 05/12/90 )
                                                               
( xx 0 | d -1 | r 1 --- )                                      
: f/number      DUP 0= ?UNDEF                    ( not a number )
                -1 =                ( if it's a long integer .. )
                IF    DPL @ 0<        ( .. and no decimal point )
                      IF   DROP      ( .. discard hi-order word )
                      THEN                                     
                THEN ;                                         
                                                               
                                                               
( Output                                       10:37 11/16/85 )
                                                               
: (G.)  ( r -- sign length x10 )                               
( All significant digits in mantissa are stored as a string     )
( left-justified in PAD.  Used by [E.] and [F.].                )
   24 FPSTAT CRESET              ( clear conversion error flags )
   UNPACK >R                     ( stack: -- mant, rstk: -- x10 )
   DUP ABS 0 <# #S #>                           ( create string )
   >R                                     ( rstk: -- x10 length )
   PAD R@ CMOVE                            ( copy string to PAD )
   R> R>  ;                                                    
                                                               
( VTYPE                                          12:25 10/29/86 )
                                                               
: $.R ( addr len fieldwidth -- )                               
   BASE @ 10 <> ABORT" BASE must be decimal"                   
   OVER - 0 MAX SPACES TYPE ;                                  
                                                               
: ?ConvErr ( -- flag ) FPSTAT C@ 8 AND 0<> ;                   
                                                               
: vtype ( addr len fieldwidth -- )                             
   ?ConvErr IF  >R  DROP F#PLACES @ 2+                         
                2DUP ASCII * FILL  R>  THEN                    
   $.R ;                                                       
                                                               
: VTYPE  ( addr len -- )                                       
   ?ConvErr IF  2DUP ASCII * FILL THEN  DUP $.R ;              
                                                               
( [E.R]                                          15:01 10/28/86 )
                                                               
( formats f in string in exponent form.                         )
( #places are generated to the right of the decimal point.      )
                                                               
: (E.R)  ( f #places -- string)                                
   F#PLACES @ >R                                               
   PAD R@ 1+ ASCII 0 FILL                                      
   (G.)                          ( mantissa is formatted at PAD )
   +  1- DUP ABS 0                                   ( s ud-x10 )
   <# #S  ROT SIGN  ASCII E HOLD                   ( format x10 )
   R>  1 MAX  PAD OVER + 1+ SWAP 0     ( add mantissa to string )
   DO  1- DUP C@ HOLD  LOOP                                    
   ASCII . HOLD 1- C@ HOLD  ROT SIGN #> ;                      
                                                               
                                                               
( [F.R]                                          14:47 10/28/86 )
( formats f in string in fixed-point form.                      )
( #places are generated to the right of the decimal point.      )
: (F.R)  ( f -- addr len )                                     
   DUP  64 > IF  (E.R) EXIT  THEN                              
   F#PLACES @ >R  (G.)     <#    ( mantissa is formatted at PAD )
   R@ +  R>  OVER  0 MAX  0                  ( rightmost zeroes )
   ?DO   ASCII 0 HOLD  1- DUP 0= IF  ASCII . HOLD  THEN        
   LOOP  -ROT OVER + MIN 0 MAX                                 
   PAD OVER +  SWAP  0                               ( mantissa )
   ?DO  1- DUP             C@ HOLD        SWAP                 
        1- DUP 0= IF  ASCII . HOLD  THEN  SWAP                 
   LOOP  DROP  0 MAX    ?DUP                  ( leftmost zeroes )
   IF  0 DO    ASCII 0 HOLD                                    
         LOOP  ASCII . HOLD                                    
   THEN        SIGN  0 0  #>  ;                                
( PLACES  E.  E.R  F.  F.R                       10:32 05/12/90 )
HEADERS                                                        
                                                               
: PLACES ( n -- )  0 MAX  F#PLACES ! ;                         
                                                               
: E.  ( f -- )     (E.R) VTYPE SPACE ;                         
                                                               
: E.R ( f n -- )   >R (E.R)  R> vtype ;                        
                                                               
: F.  ( f -- )     (F.R) VTYPE SPACE ;                         
                                                               
: F.R ( f n -- )   >R (F.R)  R> vtype ;                        
                                                               
                                                               
                                                               
                                                               
( Comparisons                                  11:12 11/16/85 )
( these ignore the least significant digit in the mantissa)    
                                                               
: F=  ( r1 r2 -- flag )                                        
   2 PICK OVER MAX >R F- R> - -27 < SWAP 0= OR ;               
                                                               
: F<  ( r1 r2 -- flag )                                        
   2 PICK OVER MAX >R F- R> - -28 > SWAP 0< AND ;              
                                                               
: F>  ( r1 r2 -- flag )  FSWAP F< ;                            
                                                               
                                                               
( Comparisons                                  21:39 11/23/84 )
( these ignore the least significant digit in the mantissa)    
                                                               
: F>= ( r1 r2 -- flag )   F< NOT ;                             
                                                               
: F<= ( r1 r2 -- flag )   F> NOT ;                             
                                                               
: F<> ( r1 r2 -- flag )   F= NOT ;                             
                                                               
: F0=    ( r -- f )     OR 0= ;                                
                                                               
: F0<    ( r -- f )     DROP 0< ;                              
                                                               
: F0>    ( r -- f )     FDUP  F0= >R  F0<  R>  OR NOT ;        
                                                               
: F0<>   ( r -- f )     F0= NOT ;                              
                                                               
: FMAX  ( r1 r2 -- r-max )                                     
   FOVER FOVER F< IF  FSWAP  THEN  FDROP  ;                    
                                                               
: FMIN  ( r1 r2 -- r-min )                                     
   FOVER FOVER F> IF  FSWAP  THEN  FDROP  ;                    
                                                               
                                                               
( Logarithms                                     11:36 05/12/90 )
HEX -HEADERS                                                   
( This algorithm for computing logarithms is from               )
( N. Grossman in Forth Dimensions 5[5]:11-17 [1984].            )
05C551D95 1 2CONSTANT 1/LN2                                    
                                                               
CREATE LOGAS       ( log2[1/[1-2**[-i]]]                        )
 351FF2E2 ,  18A8980A ,                                        
 0BEB024A ,  05DCE533 ,                                        
 02E87DD1 ,  0172C7B9 ,                                        
 00B906CD ,  005C6C3A ,                                        
 002E3054 ,  001716B8 ,                                        
 000B8AFF ,  0005C568 ,                                        
 0002E2AF ,  00017155 ,                                        
                                                               
( Logarithms                                   10:06 11/18/85 )
                                                               
: FYL2X  ( x y -- y*log2x )    ( computes y*log2[r] given 0<r<1 )
   FSWAP  OVER 0= IF 20 FPERR  FNEGATE  F* EXIT THEN      ( x=0 )
          OVER 0< IF 40 FPERR  FABS  THEN                 ( x<0 )
   -1 +EXP  >R                                 ( characteristic )
   XTWO OFF   0                                   ( accumulator )
   SWAP  3FFFFFFF AND                                          
   BEGIN DUP DUP                                               
         IF  DROP 0 UNORM NOT XTWO +!  U2/  XTWO @ 0F <  THEN  
   WHILE DUP  XTWO @ >SHIFT  40000000 OR  M<M?                 
         IF >R 2* R> 1 XTWO +!  THEN                           
         - SWAP  XTWO @ 2- 4* LOGAS + @  + SWAP                
   REPEAT   0 SWAP  1 XTWO @ - 0 MIN    ( adjust with remainder )
   1/LN2  F* F+   R> S>F F+  F*  ;                             
                                                               
( Exponentiation                               09:11 11/18/85 )
( This algorithm for computing exponents is adapted from        )
( R. Feynman in Knuth's Fundamental Algorithms p.26 [ex. 28].   )
                                                               
058B90C00 0 2CONSTANT LN2/1                                    
                                                               
CREATE LOGBS  ( log2[1+2**[-i]]]                                )
 4AE00D22 ,  2934F098 ,                                        
 15C01A3B ,  0B31FB7E ,                                        
 05AEB4DE ,  02DCF2D1 ,                                        
 016FE50C ,  00B84E24 ,                                        
 005C3E10 ,  002E24CB ,                                        
 001713D7 ,  000B8A48 ,                                        
 0005C53C ,  0002E2A4 ,                                        
 00017154 ,                                                    
                                                               
( Exponentiation                               10:16 11/18/85 )
                                                               
: (2^X)  ( r -- 2**[r])            ( computes 2**r for 0<=r<1/2 )
   NEGATE >SHIFT  40000000                        ( accumulator )
   SWAP  XTWO OFF                                              
   BEGIN DUP DUP                                               
         IF  DROP XTWO @ 0F <  THEN                            
   WHILE XTWO @ 4* LOGBS +  @  M<M?                            
         IF   DROP  1 XTWO +!                                  
         ELSE -  SWAP DUP  XTWO @ 1+ >SHIFT  + SWAP            
         THEN                                                  
   REPEAT                                                      
   1 SWAP  0 0 REPACK                   ( float Y and remainder )
   LN2/1 F*  FOVER F* F+ ;              ( adjust with remainder )
                                                               
                                                               
( Tangent and arctangent                       10:30 11/18/85 )
( The algorithms for computing tangent and arctangent are from  )
( W. Cody in Software Manual for the Elementary Functions.      )
                                                               
40000000 1  2CONSTANT 1.E0                                     
40000000 0  2CONSTANT 0.5E0                                    
                                                               
FTABLE  TANS              ( used by TAN:                        )
 46761A74 -9  , ,  ( P2 )                                      
 F208BBC0 -3  , ,  ( P1 )                                      
 416D50CE -5  , ,  ( Q2 )                                      
 B8EBC21F  0  , ,  ( Q1 )                                      
                                                               
                                                               
( Tangent and arctangent                         11:36 05/12/90 )
HEADERS                                                        
                                                               
: 1/F  ( r1 -- r2 ) 1.E0  FSWAP  F/  ;                         
                                                               
: FPTAN   ( r -- y x )  ( computes tan[r]=y/x for 0 <= r < pi/4 )
   OVER 0> OVER -10 > AND                        ( r > epsilon? )
   IF   FDUP FDUP F*  FSWAP FOVER                       ( g f g )
        FDUP  0 TANS F*  1 TANS F+  F*  1.E0 F+          ( P[g] )
        F* FSWAP                                               
        FDUP  2 TANS F*  3 TANS F+  F*  1.E0 F+          ( Q[g] )
   ELSE 1.E0                                                   
   THEN ;                                                      
                                                               
                                                               
                                                               
( Tangent and arctangent                         11:36 05/12/90 )
-HEADERS                                                       
                                                               
FTABLE ATANS           ( used by ATAN:                          )
 4498517A -1  , ,   ( 2-SQRT[3]                                 )
 5DB3D742  0  , ,   ( SQRT[3]-1                                 )
 6ED9EBA1  1  , ,   ( SQRT[3]                                   )
                                                               
 DC29D6F8  0  , ,   ( P1                                        )
 DC2A53C6  1  , ,   ( P0                                        )
 4C091DFB  3  , ,   ( Q1                                        )
 451FBEE1  3  , ,   ( Q0                                        )
 430548E2  0  , ,   ( A1                                        )
 6487ED4E  1  , ,   ( A2                                        )
 430548E2  1  , ,   ( A3                                        )
                                                               
( Tangent and arctangent                       11:10 11/18/85 )
                                                               
: (ATAN)  ( r -- atan[r] )       ( computes arctan[r] for 0 < r )
   DUP 0> IF  1/F 2  ELSE  0 THEN  >R                          
   FDUP 0 ATANS F< NOT                        ( f > 2-sqrt[3] ? )
   IF   R> 1+ >R                                               
        FDUP  1 ATANS F*  1.E0 F-  FOVER F+                    
        FSWAP 2 ATANS F+  F/        ( f*[sqrt[3]-1]/[sqrt[3]+f] )
   THEN DUP -10 >                                ( r > epsilon? )
   IF   FDUP  FDUP F*        FDUP  FDUP 3 ATANS    F*          
        4 ATANS F+ F*  ( P[g] )  FSWAP FDUP 5 ATANS F+ F*      
        6 ATANS F+     ( Q[g] )  F/ FOVER F* F+                
   THEN                                                        
   R@  1 > IF  FNEGATE  THEN                                   
   R> ?DUP IF  6 + ATANS F+  THEN  ;                           
                                                               
( Square root                                    11:36 05/12/90 )
FTABLE SQRS                                                    
 4B8A5CE6  0  , ,   ( P0                                        )
 6AD4D400 -1  , ,   ( P1                                        )
 5A82799A  0  , ,   ( sqrt[1/2]                                 )
                                                               
HEADERS                                                        
: FSQRT  ( x -- x^.5 )      ( square root using Newton's method )
   OVER  0= IF           EXIT  THEN                            
   OVER  0< IF 80 FPERR  FABS  THEN                            
   >R  0                          ( save and then zero exponent )
   FDUP  0 SQRS F*  1 SQRS F+                              ( y0 )
   FOVER FOVER F/ F+                                        ( z )
   FSWAP FOVER F/ FSWAP 2- F+                              ( y2 )
   R@ 1 AND  DUP  R> + >R                              ( N odd? )
   IF  2 SQRS  F*  THEN  R> 2/ +  ;                            
( Trigonometric functions                      11:21 11/18/85 )
                                                               
6487ED4E 2 2CONSTANT FPI                                       
FPI 1-     2CONSTANT FPI/2                                     
FPI 2-     2CONSTANT FPI/4                                     
                                                               
: DEG>RAD  ( r-degrees -- r-radians)                           
   477D1A89 -5 F* ;                                 ( * 2PI/360 )
                                                               
: RAD>DEG  ( r-radians -- r-degrees)                           
   7297706A  6 F* ;                                 ( * 360/2PI )
                                                               
                                                               
( Trigonometric functions                        10:33 05/12/90 )
DECIMAL -HEADERS                                               
                                                               
                                                               
HEADERS                                                        
                                                               
( --- ; assume angles are degrees for trig functions )         
: DEGREES       DFLAG ON ;                                     
                                                               
( --- ; assume angles are radians for trig functions )         
: RADIANS       DFLAG OFF ;                                    
                                                               
( Trigonometric functions                        11:36 05/12/90 )
-HEADERS                                                       
                                                               
( degrees --- radians | radians --- radians )                  
: ?DEG>RAD      DFLAG @ IF DEG>RAD THEN ;                      
                                                               
( radians --- degrees | radians --- radians )                  
: ?RAD>DEG      DFLAG @ IF RAD>DEG THEN ;                      
                                                               
( --- ; enforce radians for hyperbolic functions )             
: !RADIANS      DFLAG @ ABORT" argument must be radians" ;     
                                                               
                                                               
( Trigonometric functions                      11:23 11/18/85 )
                                                               
: /OCT  ( r1 -- r2 octant# )                                   
( Convert r1 radians such that 0 <= r2 < pi/4.                  )
( INT may force a conversion overflow/underflow condition here. )
   OVER 0= IF  0 EXIT  THEN                                    
   OVER >R FABS                                     ( save sign )
   FDUP  FPI/4 F/  INT OVER 8 MOD >R              ( save octant )
   FLOAT FPI/4 F* F-                                           
   R>  R> 0<                                                   
   IF  >R FNEGATE FPI/4 F+  7 R> -  THEN  ;                    
                                                               
                                                               
( Trigonometric functions                            11/23/84 )
                                                               
: (SIN)  FPTAN FOVER FDUP       F* FSWAP FDUP F* F+ FSQRT F/  ;
: (COS)  FPTAN FSWAP FOVER FDUP F* FSWAP FDUP F* F+ FSQRT F/  ;
                                                               
CREATE SINS  ( one operation per octant:                        )
' (SIN) ,  ' (COS) ,  ' (COS) ,  ' (SIN) ,                     
' (SIN) ,  ' (COS) ,  ' (COS) ,  ' (SIN) ,                     
                                                               
                                                               
                                                               
( Trigonometric functions                        11:36 05/12/90 )
                                                               
: (FSIN) ( r-radians -- sine )                                 
        /OCT  DUP >R  1 AND IF  FPI/4  FSWAP F-  THEN          
        R@ 4* SINS + @ EXECUTE                                 
        R>  3 >   IF  FNEGATE  THEN  ;                         
                                                               
HEADERS                                                        
                                                               
: FSIN  ( angle --- sine )                                     
        ?DEG>RAD (FSIN) ;                                      
                                                               
: FCOS  ( angle -- cosine )                                    
        ?DEG>RAD FPI 1-                                  ( PI/2 )
        F+  (FSIN) ;                                           
                                                               
( Trigonometric functions                            11/23/84 )
                                                               
: FTAN  ( r-radians -- tangent)                                
   ?DEG>RAD  /OCT  DUP                                         
   >R    1 AND IF  FPI/4 FSWAP F- THEN  FPTAN F/               
   R@ 1+ 2 AND IF  1/F            THEN                         
   R>    2 AND IF  FNEGATE        THEN  ;                      
                                                               
                                                               
( Trigonometric functions                        10:34 05/12/90 )
-HEADERS                                                       
                                                               
: (FATAN) ( r1 -- r2 )                                         
( returns the arctangent of r1.  Based on [ATAN].               )
   OVER 0= IF  EXIT  THEN                                      
   OVER >R FABS  (ATAN)  R> 0< IF  FNEGATE  THEN  ;            
                                                               
HEADERS                                                        
                                                               
: FATAN  ( r1 -- r2 )                                          
  (FATAN) ?RAD>DEG ;                                           
                                                               
( Trigonometric functions                            11/23/84 )
                                                               
: FASIN  ( r1 -- r2 )               ( returns the arcsine of r1 )
   OVER >R FABS                                                
   1.E0 FOVER F< IF  256 FPERR  1.E0 FMIN  THEN    ( bad arcsin )
   1.E0 FOVER FDUP F* F- FSQRT F/ (FATAN)                      
   R> 0< IF  FNEGATE  THEN  ?RAD>DEG ;                         
                                                               
: FACOS  ( r1 -- r2 )             ( returns the arccosine of r1 )
   OVER >R FABS                                                
   1.E0 FOVER F< IF  256 FPERR  1.E0 FMIN  THEN    ( bad arccos )
   1.E0 FOVER FDUP F* F- FSQRT FSWAP F/ (FATAN)                
   R> 0< IF  FPI FSWAP F- THEN  ?RAD>DEG ;                     
                                                               
( Logarithmic and exponential functions          11:36 05/12/90 )
                                                               
: 2^X   ( x -- 2^x )                ( raises 2 to the xth power )
   DUP 15 >                               ( underflow/overflow? )
   IF  OVER 0<  IF 2 ELSE 1 THEN  FPERR EXIT  THEN             
   OVER >R FABS  FDUP INT  OVER ( N)                           
   >R  FLOAT F-  (2^X)  R> + R> 0< IF  1/F  THEN  ;            
                                                               
: F**    ( x y -- x**[y] )                                     
   OVER 0=                                          ( is y = 0? )
   IF FDROP FDROP 1.E0 EXIT THEN             ( yes, result is 1 )
   3 PICK                                                      
   IF   FYL2X 2^X                                      ( x <> 0 )
   ELSE FDROP THEN ;                                    ( x = 0 )
                                                               
                                                               
( Logarithmic and exponential functions        14:37 11/18/85 )
 HEX                                                           
                                                               
: FLN   ( r -- ln[r] )                                  ( 0 < r )
   LN2/1       FYL2X ;                                  ( ln[2] )
                                                               
: FLOG  ( r -- log[r] )                                 ( 0 < r )
   4D104D43 -1 FYL2X ;                                 ( log[2] )
                                                               
: FALN   ( r -- e**[r] )                                       
   1/LN2       F* 2^X ;                               ( 1/ln[2] )
                                                               
: FALOG  ( r -- 10**[r] )                                      
   6A4D3C26 2  F* 2^X ;                              ( 1/log[2] )
                                                               
                                                               
( Hyperbolic functions                         10:49 11/23/84 )
                                                               
DECIMAL                                                        
                                                               
: FSINH  ( r1 -- r2 )    !RADIANS                              
   FDUP FALN FSWAP FNEGATE FALN F- 0.5E0 F*  ;                 
                                                               
: FCOSH  ( r1 -- r2 )    !RADIANS                              
   FDUP FALN FSWAP FNEGATE FALN F+ 0.5E0 F*  ;                 
                                                               
: FTANH  ( r1 -- r2 )    !RADIANS                              
   FDUP FSINH FSWAP FCOSH F/  ;                                
                                                               
                                                               
                                                               
                                                               
( Hyperbolic functions                         10:36 11/23/84 )
                                                               
( inverse hyperbolic sine: r1 --- r2 )                         
: FASINH        !RADIANS FDUP FDUP F* 1.E0 F+ FSQRT F+ FLN ;   
                                                               
( inverse hyperbolic cosine: r1 --- r2 )                       
: FACOSH        !RADIANS                                       
                FDUP 1.E0 F<  ABORT" illegal argument FACOSH"  
                FDUP FDUP F* 1.E0 F- FSQRT F+ FLN ;            
                                                               
( inverse hyperbolic tangent: r1 --- r2 )                      
: FATANH        !RADIANS                                       
                FDUP 1.E0 F< NOT ABORT" illegal argument FATANH"
                FDUP 1.E0 F+ FSWAP 1.E0 FSWAP F-               
                F/ FLN 0.5E0 F* ;                              
                                                               
( installation                                   17:00 05/11/90 )
                                                               
: SFP   ['] fnumber? vNUMBER? !     ( install vectors           )
        ['] f/number v/NUMBER !                                
        ['] fnumber, vNUMBER, !                                
        FPSTAT OFF                  ( clear error flags         )
        DEGREES                     ( default for trig          )
        8 F#PLACES !                ( default # of output digit )
        ['] (FPERR)  'FPERR  !  ;   ( default error action      ) 



                                                               
                                                               
                                                               
                                                               
                                                               
                                                               
                                                               
