( Copyright, REALTIME ENGINEERING, 1989 By JD )

( BIG FAT WARNING!!! all of these routines are coded for reentrancy.)
( Do not use global variables if you plan on modifying any routines.)
( Local variable space is defined in the module TASK68KP.FTH and is )
( local for each task. )
EVEN

HEX

40     CONSTANT XSIZE			( screen x size in bytes )
200 	CONSTANT XPIXSIZE		( screen x size in pixels )
100 	CONSTANT YPIXSIZE		( screen y size )
3      CONSTANT NPAGES 	  	( 0-3 PAGES OR # PAGES - 1 ) 

VARIABLE DISPLAYPAGE 	    	( selects page to display to, phys addr )
VARIABLE TONE          		( FREQ of beep )

XPIXSIZE 1+ YPIXSIZE 1+ * 8 / CONSTANT PAGESIZE	( # BYTES A PAGE OCCUPIES ) 

( DRAWTO/PLOTTO MODE SELECTORS )

: DRAWMODEX ['] XORDRAW DRAWMODE ! ;
: DRAWMODE0 ['] DRAW0 DRAWMODE ! ;
: DRAWMODE1 ['] DRAW1 DRAWMODE ! ;
: PLOTMODEX ['] XORPLOT PLOTMODE ! ;
: PLOTMODE0 ['] PLOT0 PLOTMODE ! ;
: PLOTMODE1 ['] PLOT1 PLOTMODE ! ;


PROC plotprep
	(SP)+ D0 L. MOVE,			( get y position )
	(SP)+ D1 L. MOVE,			( get x position )
	8 # D0 LSL,
	1 # D0 LSL, 				( y * 40 * 8 )
	D1 D0 L. ADD, 				( compute screen address, discard low 3 bits )
	03 # D0 L. LSR,				( divide by 08 = # of bit positions )
 	ACTIVETASK L. , A0 MOVEA,		( get drawpage address )
	drawpage d(A0) A0 L. MOVEA,
	D1 B. NOT,					( Complement bit address )
	RTS,

CODE PLOT1		( X Y <-- TOS )
	plotprep BSR,				( calc position )
   D1 0 d(A0, D0) BSET,		( Put it in the displayed page ) 
NEXT, END-CODE

CODE PLOT0		( X Y <-- TOS )
	plotprep BSR,				( calc position )
   D1 0 d(A0, D0) BCLR,		( Put it in the displayed page ) 
NEXT, END-CODE

CODE XORPLOT	( X Y <-- TOS )
	plotprep BSR,				( calc position )
   D1 0 d(A0, D0) BCHG,		( Put it in the displayed page ) 
NEXT, END-CODE

CODE RPIXEL	( X Y <-- TOS, PIXEL-1/0 <-- TOS )
	plotprep W. BSR,				( calc position )
	-(SP) L. CLR,				( zero bit flag )
   D1 0 d(A0, D0) BTST,		( get the pixel from draw page page ) 
	bitclr BEQ,					( Bit cleared )
	1 # (SP) L. MOVE,			( set bit flag )
L: bitclr
NEXT, 
END-CODE


: SETLASTXY
		LASTY ! LASTX !
;

DECIMAL
: PLOT 
		PLOTMODE PERFORM 
;	

: DRAWTO	( x1,y1 <-- TOS )
	>R >R LASTX @ LASTY @ R> R@ OVER >R
	DRAWMODE PERFORM
	['] XORDRAW DRAWMODE @ =
	IF
		LASTX @ LASTY @ XORPLOT
	THEN
	R> R> LASTY ! LASTX !
;

: DRAW 
		DRAWMODE PERFORM ;	( do drawing operation selected )


( CHECK XY FOR MAX AND MIN ALLOWABLE VALUES )

( bresenhams #2, in forth setup / machine drawer )

HEX

PROC  deltacalc
( Stack = opt pat, X2 Y2 X1 Y1 <-- TOS )

	ACTIVETASK L. , A1 MOVEA,		    ( get drawpage address )
	drawpage d(A1) A0 L. MOVEA,

( A0 = BASE, A1=PAGE )

	(SP) D0 L. MOVE,		            ( D0 = Y get y position )
   D0 D4 L. MOVE,                      ( Save Y )
	8 # D0 L. ASL,		 		
	1 # D0 L. ASL,		 				( y * 40 * 8 )
	1 WSIZE * d(SP) D0 L. ADD,  		( get x position, inside pixel )

( D0 = Y1 * 200 + X1, D4 = Y1 ) 

   1 # D7 MOVE,                        ( set DXD to 1 initially )
	03 WSIZE * d(SP) D3 L. MOVE,		( D3 = X2 )
	01 WSIZE * d(SP) D3 L. SUB, 		( D3 = W = X2 - X1 Get the increment )
   nowneg BGE,                         ( W > 0, ok )
   D3 L. NEG,                          ( else D3 = -D3 )
   D7 L. NEG,                          ( And DXD = -1 )
L: nowneg

   D7 D5 L. MOVE,                      ( DXYN = DXD )

( D7 = DXD = +-1 , D3 = W = ABS[ X2-X1 ], D5 = D7 = DXD )

   200 # D6 L. MOVE,                   ( set DyD to 512 initially )
	02 WSIZE * d(SP) D2 L. MOVE,		( D2 = Y2 )
	D4 D2 L. SUB, 		                ( D2 = H = Y2 - Y1, is NDINC / 2  )
   nohneg BGE,                         ( h > 0, ok )
   D2 NEG,                             ( and h = D2 = -D2 )
   D6 NEG,                             ( else DyD = -512 )
L: nohneg

( D2 = H = ABS[ Y2 - Y1], D5 = D7 = DXD, D6 = DYD )

   D2 D3 L. CMP,                       ( W < H ? use biggest and set )
   nowhswap BGE,                       ( No, don't swap )
   D3 D2 EXG,                          ( Swap H / W )
   D6 D5 L. MOVE,                      ( DXYN = DYD else = DXD )

( IF W - H < 0 THEN SWAP D3 [W] AND D2 [H], D5 = DYD )

L: nowhswap 
   D7 D6 L. ADD,                       ( add deltas: DYD * 512 + DXD )   
   D2 D1 L. MOVE,                      ( Save NDINC )
	D1 D1 L. ADD,		 			    ( NDINC = H * 2 )
   D1 D4 L. MOVE,                      ( D = NDINC - W )
   D3 D4 L. SUB,                       
   D4 D2 L. MOVE,                      ( DINC = D - W )
   D3 D2 L. SUB,                       
   4 WSIZE * # SP ADDA,                ( POP STACK, EXCEPT FOR OPT PATTERN )

	RTS,
END-PROC

CODE DRAW1	( x2,y2 x1,y1 <-- TOS  )

( Stack = pattern, X2 Y2 X1 Y1 <-- TOS )
	deltacalc W. BSR,
L:	drawloop					( this is the drawing loop for lines )
	D0 D7 L. MOVE,				( get position )
	03 # D7 L. ASR,				( divide by 08 = # of bit positions )
	D0 B. NOT,
   D0 0 d(A0, D7) BSET,		( Put it in the displayed page ) 
	D0 B. NOT,
	D4 W. TST,					( D < 0 ?? )
	stepdiag BPL,				( Step NON diagonal )
	D5 D0 L. ADD,				( POS = Y+X+ DYN )
	D1 D4 L. ADD,				( D = D + NDINC )
	nextstep BRA,
L:	stepdiag					( stepping diag )
	D6 D0 L. ADD,				( POS = Y+X + DXD ) 
	D2 D4 L. ADD,				( D = D + DINC )
L:	nextstep
	D3 drawloop DBRA,
NEXT, END-CODE

CODE DRAW0	( x2,y2 x1,y1 <-- TOS )

	deltacalc W. BSR,
L:	drawloop0					( this is the drawing loop for lines )
	D0 D7 L. MOVE,				( get position )
	03 # D7 L. ASR,				( divide by 08 = # of bit positions )
	D0 B. NOT,
    D0 0 d(A0, D7) BCLR,		( Put it in the displayed page ) 
	D0 B. NOT,
	D4 W. TST,					( D < 0 ?? )
	stepdiag0 BPL,				( Step NON diagonal )
	D5 D0 L. ADD,				( POS = Y+X+ DYN )
	D1 D4 L. ADD,				( D = D + NDINC )
	nextstep0 BRA,
L:	stepdiag0					( stepping diag )
	D6 D0 L. ADD,				( POS = Y+X + DXD ) 
	D2 D4 L. ADD,				( D = D + DINC )
L:	nextstep0
	D3 drawloop0 DBRA,
NEXT, END-CODE


CODE XORDRAW  ( x2,y2 x1,y1 <-- TOS )
	deltacalc W. BSR,
L:	drawloopx					( this is the drawing loop for lines )
	D0 D7 L. MOVE,				( get position )
	03 # D7 L. ASR,				( divide by 08 = # of bit positions )
	D0 B. NOT,
    D0 0 d(A0, D7) BCHG,		( Put it in the displayed page ) 
	D0 B. NOT,
	D4 W. TST,					( D < 0 ?? )
	stepdiagx BPL,				( Step NON diagonal )
	D5 D0 L. ADD,				( POS = Y+X+ DYN )
	D1 D4 L. ADD,				( D = D + NDINC )
	nextstepx BRA,
L:	stepdiagx					( stepping diag )
	D6 D0 L. ADD,				( POS = Y+X + DXD ) 
	D2 D4 L. ADD,				( D = D + DINC )
L:	nextstepx
	D3 drawloopx DBRA,
NEXT, END-CODE


CODE PATDRAW	( pattern, x2,y2 x1,y1 <-- TOS )
	deltacalc W. BSR,
	(SP) A2 L. MOVEA,	        ( get pattern )
L:	drawloopp					( this is the drawing loop for lines )
	D7 A2 EXG,
	1 # D7 L. ROR,				( rotate pattern )
	D7 A2 EXG,
	nopatdraw BCC,
	D0 D7 L. MOVE,				( get position )
	03 # D7 L. ASR,				( divide by 08 = # of bit positions )
	D0 B. NOT,
   D0 0 d(A0, D7) BSET,		( Put it in the displayed page ) 
	D0 B. NOT,
L:	nopatdraw
	D4 W. TST,					( D < 0 ?? )
	stepdiagp BPL,				( Step NON diagonal )
	D5 D0 L. ADD,				( POS = Y+X+ DYN )
	D1 D4 L. ADD,				( D = D + NDINC )
	nextstepp BRA,
L:	stepdiagp					( stepping diag )
	D6 D0 L. ADD,				( POS = Y+X + DXD ) 
	D2 D4 L. ADD,				( D = D + DINC )
L:	nextstepp
	D3 drawloopp DBRA,
	A2 (SP) MOVE,	            ( save pattern )
NEXT, END-CODE


HEX

( RECTPREP, Calculates size, edge masks, control vals for rect, scroll )

: RECTPREP
	( AUXLONG, x1,y1,x2,y2 <-- TOS )
	3 PICK 2 PICK > IF 3 1 PSWAP THEN	( IF XL > XH SWAP X AND X )
	2 PICK 1 PICK > IF 2 0 PSWAP THEN	( IF YL > YH SWAP Y AND Y )
	3 PICK 8/ 1+ 3 PICK 
		64* 
	+ DRAWPAGE @ + 	( Main Address )
	( Pat, x1,y1,x2,y2,mainadd <-- TOS )
	DUP 1-      		( Floored left mask line )
	( Pat, x1,y1,x2,y2,mainadd,maskAl <-- TOS )
	3 PICK 8/ 5 PICK 
		64* 
	+ DRAWPAGE @ + 	( Ceiling Right mask line )
	( Pat, x1,y1,x2,y2,mainadd,maskAl,maskAr <-- TOS )
	6 PICK LEFTMASK
	5 PICK RIGHTMASK
	( Pat, x1,y1,x2,y2,mainadd,maskAl,maskAr,Lmask,Rmask <-- TOS )
	5 PICK 8 PICK - 		( Y line count )
	( Pat, x1,y1,x2,y2,mainadd,maskAl,maskAr,Lmask,Rmask,ycnt <-- TOS )
	7 PICK 8/ 0A PICK 8/ ( X byte count )
	 - ( XMAX - XMIN, With boundry correction )

;

 ( Pat, x1,y1,x2,y2 <-- TOS --> Pat, x1,y1,x2,y2, Ycount)
PROC rectprep
   1 WSIZE * d(SP) D1 L. MOVE, ( Xh )
   3 # D1 L. ASR,
   2 WSIZE * d(SP) D2 L. MOVE, ( Yl )
   6 # D2 L. ASL,              ( YH * 64 )
  	ACTIVETASK L. , A5 MOVEA,	( get pointer to active task )
  	drawpage d(A5) A2 L. MOVEA,	( get starting address )
   D1 A2 L. ADDA,       
   D2 A2 L. ADDA,             ( SET UP ADDRESS )

   3 WSIZE * d(SP) D0 L. MOVE, ( Xl )
   3 # D0 L. ASR,
   2 WSIZE * d(SP) D2 L. MOVE, ( yl )
	D2 D7 L. MOVE,  	        ( Pattern offset  )
	07 # D7 W. ANDI, 			( setup pattern offset register )
   (SP) D5 L. MOVE,            ( Y HI )
   D2 D5 L. SUB,               ( YHI - YLOW = Y COUNT )
   6 # D2 L. ASL,              ( YL * 64 )
  	drawpage d(A5) A0 L. MOVEA,	( get starting address )
   D0 A0 L. ADDA,
   D2 A0 L. ADDA,              ( SET UP ADDRESS )
   A0 A1 L. MOVEA,             ( Left mask line )
   1 # A0 L. ADDQ,             ( XL / 8 + 1 )
   D0 D1 L. SUB,               ( XL/8 - YL/8 )
   D1 -(SP) L. MOVE,           ( save x count )
   
   4 WSIZE * d(SP) D0 L. MOVE, ( Xl )
	7 # D0 L. ANDI,				( Mask upper bits )
	0FF # D3 L. MOVE,			( get complement of MASK )
	D0 D3 B. LSR,				( move 0's into position )
	0FF # D3 L. ANDI,			( Mask high bits )

   2 WSIZE * d(SP) D0 L. MOVE, ( Xh )
	D0 B. NOT,					( negate count )
	7 # D0 L. ANDI,				( Mask upper bits )
	0FF # D4 L. MOVE,			( get complement of MASK )
	D0 D4 B. LSL,				( move 0's into position )
	0FF # D4 L. ANDI,			( Mask high bits )

	5 WSIZE * d(SP) A3 L. MOVEA, ( Pattern base address )
	XSIZE # A4 L. MOVEA,		( constant for X screen size inc )
	A4 A5 L. MOVEA,	
	(SP) A5 L. SUBA,			( X INC = XSIZE - NPIX )

	RTS,
END-PROC

HEX
CODE RECTFILL
   M< A4-A6 >M -(RP) L. MOVEM,  ( push context on stack )
	rectprep W. BSR,
	( do left mid right )
	A1 A2 L. CMPA,					( check if a little rect, <= 8 X )
	littlefastfill W. BEQ,			( little, doit )
	A0 A2 L. CMPA,					( check if medimum rect on border )
	medfastfill W. BEQ,				( medimum, doit )
	2 WSIZE * d(SP) D0 L. MOVE,		( check for boundry condition )
	4 WSIZE * d(SP) D1 L. MOVE,  	( check for boundry condition )
	D1 B. NOT,						( negate a position )
	D0 D1 B. AND,					( Mask together )
	0F # D1 B. ANDI,				( And the masks )
	0F # D1 B. CMPI,   				( check if == )
	borderfastfill W. BEQ, 			( if on a boundry, fill fast else )
	D3 D2 B. MOVE,					( make masks )
	D2 B. NOT,
	D4 D6 B. MOVE,
	D6 B. NOT,
	1 # A5 L. ADDA,
	2 # (SP) SUBQ,					( one less then actual )
L:	yscanloop						( start at top )
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	D3 D1 B. AND,					( Mask -> XXXXNNNN )
	D2 (A1) B. AND,					( mask byte, actual address )
	D1 (A1) B. OR,					( Back on the screen )
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	(SP) D0 L. MOVE,				( X count )
L:	xscanloop						  
	D1 (A0)+ B. MOVE,				( Write to bitmap )
	D0 xscanloop DBRA,				( More to draw )

	D4 D1 B. AND,					( Mask pattern -> XXXXNNNN )
	D6 (A2) B. AND,					( mask byte, actual address )
	D1 (A2) B. OR,					( Back on the screen )
	A4 A2 L. ADDA,					( Next scan line, right )
	A5 A0 L. ADDA,					( Next scan line, Mid )
	A4 A1 L. ADDA,					( Next scan line, right )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 yscanloop  DBRA,				( Another line )
L:	ffilexit 
	(RP)+ M< A4-A6 >M L. MOVEM, ( restore context Whats happening ?? )
   5 WSIZE * # SP L. ADDA,
	NEXT, 

L: littlefastfill					( for 1 byte rect on x )
	D4 D3 B. AND,					( combine the masks )
	D3 D6 B. MOVE,					( setup complement mask )
	D6 B. NOT,
L: lyscanloop
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	D3 D1 B. AND,					( Mask -> XXXNNNXX )
	D6 (A1) B. AND,					( mask byte, actual address )
	D1 (A1) B. OR,					( Back on the screen )
	A4 A1 L. ADDA,					( Next scan line, Mid )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 lyscanloop  DBRA, 			( Another line )
	ffilexit B. BRA,

L: medfastfill						( medimum fast fill )
	D3 D0 B. MOVE,					( setup the complement masks )
	D0 B. NOT,
	D4 D2 B. MOVE,
	D2 B. NOT,
L:	myscanloop						( start at top )
	0 d(A3, D7) D6 B. MOVE,			( get the pattern )
	D6 D1 B. MOVE,					( get pattern )
	D3 D1 B. AND,					( Mask -> XXXXNNNN )
	D0 (A1) B. AND,					( mask byte, actual address )
	D1 (A1) B. OR,					( Back on the screen )
	D6 D1 B. MOVE,					( get pattern )
	D4 D1 B. AND,					( Mask pattern -> XXXXNNNN )
	D2 (A2) B. AND,					( mask byte, actual address )
	D1 (A2) B. OR,					( Back on the screen )
	A4 A2 L. ADDA,					( Next scan line, right )
	A4 A1 L. ADDA,					( Next scan line, right )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 myscanloop  DBRA,   			( Another line )
	ffilexit B. BRA,	   			( Exit )

L: borderfastfill
	1 # A5 L. SUBQ,
	(SP) D2 L. MOVE,				( X count )
	1 # D2 W. ASR,					( COUNT / 2 )
L: yscanloopfil
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	D1 D0 B. MOVE,					( save pattern )
	8 # D1 W. LSL, 					( shift )
	D0 D1 B. OR,
	D2 D0 W. MOVE, 					( X count )
L:	xscanloopfil						  
	D1 (A1)+ W. MOVE,		   		( move pattern to bitmap )
	D0 xscanloopfil DBRA, 			( More to draw )
	A5 A1 L. ADDA,					( Next scan line, Mid )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 yscanloopfil DBRA,  			( Another line )
	ffilexit B. BRA,					( Exit )
END-CODE


CODE XORRECTFILL
    M< A4-A6 >M -(RP) L. MOVEM,  ( push context on stack )
	rectprep W. BSR,
	( do left mid right )
	A1 A2 L. CMPA,					( check if a little rect, <= 8 X )
	xlittlefastfill W. BEQ,			( little, doit )
	A0 A2 L. CMPA,					( check if medimum rect on border )
	xmedfastfill W. BEQ,				( medimum, doit )
	2 WSIZE * d(SP) D0 L. MOVE,		( check for boundry condition )
	4 WSIZE * d(SP) D1 L. MOVE,  	( check for boundry condition )
	D1 B. NOT,						( negate a position )
	D0 D1 B. AND,					( Mask together )
	0F # D1 B. ANDI,				( And the masks )
	0F # D1 B. CMPI,   				( check if == )
	xborderfastfill W. BEQ,  		( if on a boundry, fill fast else )
	1 # A5 L. ADDA,
	2 # (SP) SUBQ,					( one less then actual )
L:	xyscanloop						( start at top )
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	D3 D1 B. AND,					( Mask -> XXXXNNNN )
	D1 (A1) B. EOR,					( Back on the screen )
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	(SP) D0 L. MOVE,				( X count )
L:	xxscanloop						  
	D1 (A0)+ B. EOR,				( Write to bitmap )
	D0 xxscanloop DBRA,				( More to draw )

	D4 D1 B. AND,					( Mask pattern -> XXXXNNNN )
	D1 (A2) B. EOR,					( Back on the screen )
	A4 A2 L. ADDA,					( Next scan line, right )
	A5 A0 L. ADDA,					( Next scan line, Mid )
	A4 A1 L. ADDA,					( Next scan line, right )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 xyscanloop  DBRA,				( Another line )
L:	xffilexit 
	(RP)+ M< A4-A6 >M L. MOVEM, ( restore context Whats happening ?? )
   5 WSIZE * # SP L. ADDA,
	NEXT, 

L: xlittlefastfill					( for 1 byte rect on x )
	D4 D3 B. AND,					( combine the masks )
L: xlyscanloop
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	D3 D1 B. AND,					( Mask -> XXXNNNXX )
	D1 (A1) B. EOR,					( Back on the screen )
	A4 A1 L. ADDA,					( Next scan line, Mid )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 xlyscanloop  DBRA, 			( Another line )
	xffilexit B. BRA,

L: xmedfastfill					( medimum fast fill )
L:	xmyscanloop						( start at top )
	0 d(A3, D7) D6 B. MOVE,			( get the pattern )
	D6 D1 B. MOVE,					( get pattern )
	D3 D1 B. AND,					( Mask -> XXXXNNNN )
	D1 (A1) B. EOR,					( Back on the screen )
	D6 D1 B. MOVE,					( get pattern )
	D4 D1 B. AND,					( Mask pattern -> XXXXNNNN )
	D1 (A2) B. EOR,					( Back on the screen )
	A4 A2 L. ADDA,					( Next scan line, right )
	A4 A1 L. ADDA,					( Next scan line, right )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 xmyscanloop  DBRA,				( Another line )
	xffilexit B. BRA,					( Exit )

L: xborderfastfill
	(SP) D2 L. MOVE,				( X count )
	1 # D2 W. ASR,					( COUNT / 2 )
	1 # A5 L. SUBQ,
L: xyscanloopfil
	0 d(A3, D7) D1 B. MOVE,			( get the pattern )
	D1 D0 B. MOVE,					( save pattern )
	8 # D1 W. LSL, 					( shift )
	D0 D1 B. OR,
	D2 D0 L. MOVE, 					( X count )
L:	xxscanloopfil						  
	D1 (A1)+ W. EOR,		   		( move pattern to bitmap )
	D0 xxscanloopfil DBRA, 			( More to draw )
	A5 A1 L. ADDA,					( Next scan line, Mid )
	1 # D7 B. ADDQ,					( Inc the pattern pointer )
	07 # D7 B. ANDI,				( Mask for wrap around )
	D5 xyscanloopfil DBRA,  		( Another line )
	xffilexit B. BRA,				( Exit )
END-CODE

: COPYPAGE ( PAGEFROM PAGETO )
  PAGE>ADR SWAP PAGE>ADR SWAP PAGESIZE CMOVE
;


CODE SCROLLUP
	M< A4-A6 >M -(RP) L. MOVEM,  ( push context on stack )
	rectprep W. BSR,
   5 WSIZE * d(SP) D7 L. MOVE,     ( GET SIZE OF MOVE )
	( do left mid right )
	A1 A2 L. CMPA,					( check if a little rect, <= 8 X )
	littlefastscroll W. BEQ,			( little, doit )
	A0 A2 L. CMPA,					( check if medimum rect on border )
	medfastscroll W. BEQ,				( medimum, doit )
	2 WSIZE * d(SP) D0 L. MOVE,		( check for boundry condition )
	4 WSIZE * d(SP) D1 L. MOVE,  	( check for boundry condition )
	D1 B. NOT,						( negate a position )
	D0 D1 B. AND,					( Mask together )
	001F # D1 B. ANDI,				( And the masks )
	001F # D1 B. CMPI,  				( check if == )
	borderfastscroll W. BEQ, 		( if on a boundry, scroll fast else )
	D3 D2 B. MOVE,					( make masks )
	D2 B. NOT,
	D4 D6 B. MOVE,
	D6 B. NOT,
	1 # A5 L. ADDA,
	2 # (SP) SUBQ,					( one less then actual )
L:	yscrollloop						( start at top )
	0 d(A1, D7) D1 B. MOVE,			( get the byte )
	D3 D1 B. AND,					( Mask -> XXXXNNNN )
	D2 (A1) B. AND,					( mask byte, actual address )
	D1 (A1) B. OR,					( Back on the screen )
	(SP) D0 L. MOVE,				( X count )
L:	xscrollloop						  
	0 d(A0, D7) (A0)+ B. MOVE,	 		( Write to bitmap )
	D0 xscrollloop DBRA,				( More to draw )

	0 d(A2, D7) D1 B. MOVE,			( get the byte )
	D4 D1 B. AND,					( Mask pattern -> XXXXNNNN )
	D6 (A2) B. AND,					( mask byte, actual address )
	D1 (A2) B. OR,					( Back on the screen )
	A4 A2 L. ADDA,					( Next scroll line, right )
	A5 A0 L. ADDA,					( Next scroll line, Mid )
	A4 A1 L. ADDA,					( Next scroll line, right )
	D5 yscrollloop  DBRA,				( Another line )
L:	fscrlexit 
	(RP)+ M< A4-A6 >M L. MOVEM, ( restore context Whats happening ?? )
   5 WSIZE * # SP L. ADDA,
	NEXT, 

L: littlefastscroll					( for 1 byte rect on x )
	D4 D3 B. AND,					( combine the masks )
	D3 D6 B. MOVE,					( setup complement mask )
	D6 B. NOT,
L: lyscrollloop
	0 d(A1, D7) D1 B. MOVE,			( get the info )
	D3 D1 B. AND,					( Mask -> XXXNNNXX )
	D6 (A1) B. AND,					( mask byte, actual address )
	D1 (A1) B. OR,					( Back on the screen )
	A4 A1 L. ADDA,					( Next scroll line, Mid )
	D5 lyscrollloop  DBRA, 			( Another line )
	fscrlexit B. BRA,

L: medfastscroll						( medimum fast scroll )
	D3 D0 B. MOVE,					( setup the complement masks )
	D0 B. NOT,
	D4 D2 B. MOVE,
	D2 B. NOT,
L:	myscrollloop						( start at top )
	0 d(A1, D7) D1 B. MOVE,			( get the info )
	D3 D1 B. AND,					( Mask -> XXXXNNNN )
	D0 (A1) B. AND,					( mask byte, actual address )
	D1 (A1) B. OR,					( Back on the screen )
	0 d(A2, D7) D1 B. MOVE,			( get the info )
	D4 D1 B. AND,					( Mask pattern -> XXXXNNNN )
	D2 (A2) B. AND,					( mask byte, actual address )
	D1 (A2) B. OR,					( Back on the screen )
	A4 A2 L. ADDA,					( Next scroll line, right )
	A4 A1 L. ADDA,					( Next scroll line, right )
	D5 myscrollloop  DBRA,			( Another line )
	fscrlexit B. BRA,				( Exit )

L: borderfastscroll
	1 # A5 L. SUBQ,
	(SP) D2 L. MOVE,				( X count )
	2 # D2 L. LSR,					( COUNT / 4 )
	0 d(A1, D7) A2 LEA, 			( get address to move from )
L: yscrollloopfil
	D2 D0 L. MOVE, 					( X count )
L:	xscrollloopfil						  
	(A2)+ (A1)+ L. MOVE, 			( 4 uS. move to bitmap )
	D0 xscrollloopfil DBRA, 		( 1.8 uS. More to draw )
	A5 A1 L. ADDA,					( 1.2 uS. Next scroll line, Mid )
	A5 A2 L. ADDA,					( 1.2 uS. Next scroll line, Mid )
	D5 yscrollloopfil DBRA,  		( 1.8 uS. Another line )
	fscrlexit B. BRA,				( Exit )
END-CODE


				( x1,y1,x2,y2 )
: SCROLLRIGHT	( scroll a bitfield right )
	RECTPREP
	( x1,y1,x2,y2,mainadd,maskAl,maskAr,Lmask,Rmask,ycnt,xcnt <-- TOS )
	scrollright
;
				(  x1,y1,x2,y2 )
: SCROLLLEFT	( scroll a bitfield right ) 
	RECTPREP
	( x1,y1,x2,y2,mainadd,maskAl,maskAr,Lmask,Rmask,ycnt,xcnt <-- TOS )
	scrollleft
;

CODE scrollright
	( x1,y1,x2,y2,mainadd,maskAl,maskAr,Lmask,Rmask,ycnt,xcnt <-- TOS )
	5 WSIZE * d(SP) A0 L. MOVEA,	( Main address )
	1 WSIZE * d(SP) D0 L. MOVE,		( Y line count, Dec down )
	(SP) D1 L. MOVE,				( X count )
	XSIZE # A1 L. MOVEA,			( constant for X screen size inc )
	D1 A1 L. SUBA,					( X INC = XSIZE - NPIX ) 	
	1 # A1 L. SUBA,					( addrcount - 1 corrects offset and count )
	1 # D1 L. ASR,					( xcount / 2 - is words )
	1 # D1 L. SUBQ,					( xcount -1 = total count )
L:	yrscloop						( start at top )
	(A0)+ W. LSR,  					( shift word, actual address )
	D1 D2 L. MOVE,					( X count )

L:	xrscloop						  
	(A0)+ W. ROXR, 					( shift bitmap )
	D2 xrscloop DBRA,

	A1 A0 L. ADDA,					( Next scan line )
	D0 yrscloop DBRA,
   0B WSIZE * # SP ADDA,
	NEXT, 
END-CODE


CODE scrollleft
	( x1,y1,x2,y2,mainadd,maskAl,maskAr,Lmask,Rmask,ycnt,xcnt <-- TOS )
	4 WSIZE * d(SP) A0 L. MOVEA,	( Main address )
	1 WSIZE * d(SP) D0 L. MOVE,		( Y line count, Dec down )
	1 # A0 L. SUBA,					( get correct address )
	(SP) D1 L. MOVE,				( X count )
	XSIZE 1- # A1 L. MOVEA,			( constant for X screen size inc )
	D1 A1 L. ADDA,					( correction for screen )
	1 # D1 L. ASR,					( xcount / 2 - is words )
	1 # D1 L. SUBQ,					( xcount - 1 = correct count )

L:	ylscloop						( start at top )
	(A0) W. LSL,					( shift word, actual address )
	D1 D2 L. MOVE,					( X count )

L:	xlscloop						  
	-(A0) W. ROXL,	 				( shift bitmap )
	D2 xlscloop DBRA,

	A1 A0 L. ADDA,					( Next scan line )
	D0 ylscloop DBRA,
   0B WSIZE * # SP ADDA,
	NEXT, 
END-CODE



( left and right bit mask operators - returns left / right mask )

CODE LEFTMASK
	(SP) D0 L. MOVE,			( get Mask size )
	7 # D0 L. ANDI,				( Mask upper bits )
	0FF # D1 L. MOVE,			( get complement of MASK )
	D0 D1 B. LSR,				( move 0's into position )
	0FF # D1 L. ANDI,			( Mask high bits )
	D1 (SP) L. MOVE,			( save bit mask )
NEXT, END-CODE

CODE RIGHTMASK
	(SP) D0 L. MOVE,			( get Mask size )
	D0 B. NOT,					( negate count )
	7 # D0 L. ANDI,				( Mask upper bits )
	0FF # D1 L. MOVE,			( get complement of MASK )
	D0 D1 B. LSL,				( move 0's into position )
	0FF # D1 L. ANDI,			( Mask high bits )
	D1 (SP) L. MOVE, 			( save bit mask )
NEXT, END-CODE


: PAGE>ADR NPAGES AND 4000 * 60000 + ;

: ADR>PAGE	60000 - 4000 / ;

HEX


: RECT	( x1,y1 x2,y2 <-- TOS, RECTANGLE outline, calls fastdraw )
	3 PICK 3 PICK 3 PICK 1- 5 PICK  DRAW  ( X1,Y1 TO X2,Y1 )
	1 PICK 3 PICK 3 PICK 3 PICK 1-  DRAW  ( X2,Y1 TO X2,Y2 )
	1 PICK 1 PICK 5 PICK 1+ 3 PICK  DRAW  ( X2,Y2 TO X1,Y2 )
	3 PICK 1 PICK 5 PICK 5 PICK 1+  DRAW  ( X1,Y2 TO X1,Y1 )
	4 NDROP
;

  
: RECTF		( FAST DRAW RECTANGLE FILL 0 = CLEAR, 1 = SOLID )
	>R >R >R >R
	0 = IF AREAPAT ELSE AREAPAT 28 + THEN 
	R> R> R> R>
	RECTFILL
; 


: SETDRAW
	PAGE>ADR DRAWPAGE ! 
;

: SETDISP
  DUP PAGE>ADR DISPLAYPAGE !  
	4 SHIFT DUP 5000F C! NOT 5000E C!
;

: SETMASK
  PAGE>ADR MASKPAGE !  
;

: SETALT
  PAGE>ADR ALTDRAWPAGE !  
;

: SETACT DUP SETDISP SETDRAW ;

( INITDISP - initailize the display )

: INITDISP
	AREAPAT CLRPAT !  			( set the clear pattern to erase )
	AREAPAT 30 + FILLPAT !		( fill pattern )
	LINEPAT LINPAT !			( line pattern )
	LASTX OFF					( initialize lastx and y )
	LASTY OFF
  	0 SETATTR					( set character attributes )
  	0 SETDISP					( set display page )
	0 SETDRAW					( set the drawing page to the default )
	0 0 1FF 0FF WDOINIT			( initialize the windows )
	10 3 1FF 0FF MARGINIT  		( setup margin )
	['] SCROLL SCROLLVECT !    ( set the scroll vector address )
	['] DRAW1 DRAWMODE !		( set the drawing mode )
	['] PLOT1 PLOTMODE !		( and plot mode )
	5 RELEASEDELAY !	 		( RELEASE DELAY FROM ACTION )
   3 0 DO
   I SETDRAW CLS
   LOOP
	0 SETMASK	 				( set the mask page )
	1 SETALT			 		( set the alternate page )
   0 SETDRAW
	( add initilization here )
;

( CLEAR-SCREEN - clear screen )

: CLS
	CLRPAT @ XCLPL @ YCLPL @ XCLPH @ YCLPH @ RECTFILL 
;


: SCROLL	( Scroll the current window )
	CHARYSPACE @ >R R@ 64*	( compute size of move )
	XCLPL @ YCLPL @ XCLPH @ YCLPH @ R@ - SCROLLUP
	CLRPAT @ XCLPL @ YCLPH @ R> - XCLPH @ YCLPH @ RECTFILL
;

DECIMAL

: CHECKXCURS	 ( check the X cursor position returns T/Fx )
	    XCURS @	DUP XMARGH @ CHARXSPACE @  - >= ( compute limit of window )
		SWAP XMARGL @ < ( compute limit of window )
		OR		( outside if true )
;
		
: CHECKYCURS	 ( check the Y cursor position returns T/Fy )
	    YCURS @	DUP YMARGH @ CHARYSPACE @ - >= ( compute limit of window )
		SWAP YMARGL @ < ( compute limit of window )
		OR		( outside if true )
;

: CURSORUP		( CSET<-  Move cursor up a line, wrap at top )
		CHARYSPACE @ NEGATE YCURS +!
		CHECKYCURS			( Check if out of bounds )
		IF
			YMARGL @ YCURS !
		THEN
;			

: CURSORDN		( Move the cursor down a line )
		YCURS @ DUP CHARYSPACE @ + YCURS !
		CHECKYCURS			( Check if out of bounds )
		IF
			YCURS ! SCROLL
		ELSE
			DROP
		THEN
;

: CURSORLEFT	( Move the cursor left )
		CHARXSPACE @ NEGATE XCURS +!
		CHECKXCURS			( Check if out of bounds )
		IF
			XMARGL @ XCURS !
		THEN
;

: CURSORRIGHT	( Move the cursor right )
		CHARXSPACE @ XCURS +!
		CHECKXCURS			( Check if out of bounds )
		IF
		   XMARGH @ CHARXSPACE @ - XCURS !
		THEN
;

: CURSORRET		( Move the cursor down and to left I.E. CRET )
		XMARGL @ XCURS !
		CURSORDN
;


CODE CURSNEXT	( Move the cursor to the next character, RETURN 1 OR 0 )
		D3 L. CLR,					( flag register )
		ACTIVETASK L. ,  A0 MOVEA,	( get pointer to active task )
		xcurs d(A0) D0 L. MOVE,		( get xcurs )
		ycurs d(A0) D2 L. MOVE,		( get ycurs )
		charxspace d(A0) D0 L. ADD,	( move cursor to left )
		xmargh d(A0) D1 L. MOVE,	( get xclip high )
		charxspace d(A0) D1 L. SUB,	( get maximum allowable position for x )
		D0 D1 L. CMP,				( check if out of bounds )
		xcurok BGE,					( x position ok )
		xmargl d(A0) D0 L. MOVE,	( position cursor to left )
		charyspace d(A0) D2 L. ADD,	( move cursor down )
		ymargh d(A0) D1 L. MOVE,	( get yclip high )
		charyspace d(A0) D1 L. SUB,	( get maximum allowable position for y )
		D2 D1 L. CMP,				( check if out of bounds )
		xcurok BGT,					( y position ok )
		D3 L. NOT,					( set flag for scroll )
		ycurs d(A0) D2 L. MOVE,		( restore ycurs )
L:		xcurok		
		D0 xcurs d(A0) L. MOVE,		( restore the cursor, x position  )
		D2 ycurs d(A0) L. MOVE,		( restore x cursor )
		D3 -(SP) L. MOVE,			( push flag to stack )
NEXT,
END-CODE


: CURSORNEXT
	CURSNEXT IF SCROLL THEN ;


: CHARXY	( Move cursor to address, window relative )
  CHARYSPACE @ * YMARGL @ + YCURS !
  CHARXSPACE @ * XMARGL @ + XCURS !
;


HEX

: WDOINIT ( XL,YL,XH,YH <- TOS, INITIALIZE WINDOW )
	2OVER 2OVER MARGINIT
	YCLPH ! XCLPH !
	2DUP YCLPL ! XCLPL !
	YCURS ! XCURS !
;

: MARGINIT ( XL,YL,XH,YH <- TOS, INITIALIZE TEXT MARGINS )
	YMARGH ! XMARGH !
	2DUP YMARGL ! XMARGL !
	YCURS ! XCURS !
;

: CURSXY				( set cursor to X/Y )
     YCURS ! XCURS ! 
;

: BTNCURSXY				( set cursor to X/Y + BUTTON OFFSET )
   2 PICK 4+ W@ + YCURS !	    ( BTN Y LOW )
   OVER 6+ W@ + XCURS !     ( BTN X LOW )
;

: PUTCH				( put character on the screen )
       XCURS @ YCURS @ CHARMODE PERFORM
		CURSNEXT DROP ( don't scroll )
;

: HOME XMARGL @ XCURS ! YMARGL @ YCURS !  ( HOME ) ;


( Generic ansi window driver, usage - ['] PUTC UEMIT ! for redirection )

: PUTC                            ( ANSI window driver )
   DUP 20 >= OVER 80 < AND 
	IF							( NORMAL ASCII CHARACTER )
       			XCURS @ YCURS @ CHARMODE PERFORM
					CURSORNEXT EXIT
	    ELSE						( a control character )
					DUP 0B = IF	CURSORUP
		 ELSE 
					DUP 0A = IF	CURSORDN
		  ELSE
					DUP 08 = IF	CURSORLEFT
		   ELSE
					DUP 0C = IF	CURSORRIGHT
		    ELSE
					DUP 01E = IF HOME
		     ELSE
					DUP CRET = IF XMARGL @ XCURS ! 
		      ELSE
					DUP 01F = IF CURSORRET 			( carrage return )
		       ELSE
					DUP 07 = IF BEEP
		       THEN
		      THEN
		     THEN
		    THEN
		   THEN
		  THEN
		 THEN
		THEN
	THEN
DROP
;

PROC putbchar
	ACTIVETASK L. , A4 MOVEA, 	( get the char set base address )
   chset d(A4) A3 L. MOVEA,    ( Get the character set address )
   (A3)+ D5 W. MOVE,           ( Get character X size )
	(A3)+ D4 W. MOVE,			( get the Y count for charset ) 
	(SP)+ D2 L. MOVE,			( get y position )
	(SP)+ D1 L. MOVE,			( get x position )
	(SP)+ D3 L. MOVE,			( Get character position )
	20 # D3 B. SUBI,			( Char - 31 )
   (A3)+ D3  W. MULU, 			( Shift up for correct charcter, C * 20 )
	8 # D2 L. LSL,				( compute the screen address )
	1 # D2 L. LSL, 				( y * 40 * 8, )
   D1 D2 L. ADD, 				( compute screen address, discard low 3 bits )
	04 # D2 L. LSR,				( divide by 08 = # of bit positions )
   01 # D2 L. LSL,             ( Remove LSB )
	drawpage d(A4) A0 L. MOVEA,
	D2 A0 L. ADDA,				( get correct screen address )
	0F # D1 W. ANDI,			( mask rotation bits )
   10 # D7 MOVEQ,              ( Get right mask )
   D1 D7 W. SUB,               (  F - xpos = right shift )  
	(A3)+ D5 W. MOVE,			( mask for writeover )
	D5 D0 W. MOVE,				( mask for writeover )
   D1 D0 W. LSR,               ( get left mask )
	D7 D5 W. LSL,				( get right mask )
	D3 A3 L. ADDA,				( get the address )
	RTS,
END-PROC


CODE PUTBCHAR		( CHAR X Y  <-- TOS )
   A4 -(RP) L. MOVE,  ( push context on stack )
	putbchar W. BSR,
	D5 L. NOT,					( inverse of drawing mask )
	D0 L. NOT,					( inverse of drawing mask )
L: bcsloop
	(A3)+ D2 W. MOVE,			( get character scan line for draw )
   D2 D3 W. MOVE,              ( For high and low )
   D1 D2 W. LSR,               ( move into position )
   D7 D3 W. LSL,               ( Bottom of character )
   D0 (A0)  W. AND, 			( clear out area to write into ) 
   D2 (A0)+ W. OR, 			( Put it in the displayed page )
   D5 (A0)  W. AND,			( clear out area to write into ) 
   D3 (A0)  W. OR,  			( Put it in the displayed page ) 
	XSIZE 2 - # A0 L. ADDA,		( increment Count, 1+ pre inc )
	D4 bcsloop DBRA,   			( until done )
	(RP)+ A4 L. MOVEA, ( restore )
	NEXT, 
END-CODE


CODE PUTBINVCHAR  ( inverse character drawing, clears background )
    A4 -(RP) L. MOVE,          ( push context on stack )
	putbchar W. BSR,
L:  bcsinvloop
	(A3)+ D2 W. MOVE,			( get character scan line for draw )
   D2 D3 W. MOVE,              ( For high and low )
   D1 D2 W. LSR,               ( move into position )
   D7 D3 W. LSL,               ( Bottom of character )
   D0 (A0)  W. OR,				( clear out area to write into ) 
   D2 (A0)+ W. EOR, 			( Put it in the displayed page )
   D5 (A0)  W. OR,				( clear out area to write into ) 
   D3 (A0) W. EOR,  			( Put it in the displayed page ) 
	XSIZE 2 - # A0 L. ADDA,		( increment Count, 1+ pre inc )
	D4 bcsinvloop DBRA,   		( until done )
	(RP)+ A4 L. MOVEA,          ( restore )
	NEXT, 
END-CODE


CODE PUTBORCHAR		
   A4 -(RP) L. MOVE,  ( push context on stack )
	putbchar W. BSR,
L: orbcsloop
	(A3)+ D2 W. MOVE,			( get character scan line for draw )
   D2 D3 W. MOVE,              ( For high and low )
   D1 D2 W. LSR,               ( move into position )
   D7 D3 W. LSL,               ( Bottom of character )
   D2 (A0)+ W. OR,				( Put it in the displayed page ) 
   D3 (A0)  W. OR,				( Put it in the displayed page ) 
	XSIZE 2 - # A0 L. ADDA,		( increment Count, 1+ pre inc )
	D4 orbcsloop DBRA,  			( until done )
	(RP)+ A4 L. MOVEA, ( restore )
	NEXT, 
END-CODE

CODE PUTBXORCHAR		( CHAR X Y <-- TOS, XOR character writing )
   A4 -(RP) L. MOVE,  ( push context on stack )
	putbchar W. BSR,
L: xorbcsloop
	(A3)+ D2 W. MOVE,			( get character scan line for draw )
   D2 D3 W. MOVE,              ( For high and low )
   D1 D2 W. LSR,               ( move into position )
   D7 D3 W. LSL,               ( Bottom of character )
   D2 (A0)+ W. EOR, 			( Put it in the displayed page ) 
   D3 (A0)  W. EOR, 			( Put it in the displayed page ) 
	XSIZE 2 - # A0 L. ADDA,		( increment Count, 1+ pre inc )
	D4 xorbcsloop DBRA,   			( until done )
	(RP)+ A4 L. MOVEA, ( restore )
	NEXT, 
END-CODE
	

( PUTCHAR - PUT CHARACTER OF SELECTED SET AT X Y POSITION )

( PREP AND COMPUTE ADDRESSES FOR CHARACTER HANDLER )
PROC putchar
	(SP)+ D2 L. MOVE,			( get y position )
	(SP)+ D1 L. MOVE,			( get x position )
	ACTIVETASK L. , A4 MOVEA,	( get the char set base address )
	drawpage d(A4) A0 L. MOVEA,	( get drawing address )
	chset d(A4) A3 L. MOVEA,    ( Get the character set address )
   (A3)+ D5 W. MOVE,           ( Get character X size )
	(A3)+ D4 W. MOVE,			( get the Y count for charset )
	(SP)+ D3 L. MOVE,			( Get character position )
	20 # D3 B. SUBI,			( Char - 31 )
   (A3)+ D3 W. MULU,  			( Shift up for correct charcter, C * size )
	8 # D2 L. LSL,				( compute the screen address )
	D2 D2 L. ADD, 				( y * 40 * 8, )
	D1 D2 L. ADD, 				( compute screen address, discard low 3 bits )
	03 # D2 L. LSR,				( divide by 08 = # of bit positions )
	D2 A0 L. ADDA,				( get correct screen address )
	07 # D1 W. ANDI,			( mask rotation bits )
   08 # D7 MOVEQ,              ( Get right mask )
   D1 D7 W. SUB,               ( 8 - xpos = right shift )
	(A3)+ D5 W. MOVE,			( mask for writeover )
	D5 D0 W. MOVE,				( mask for writeover )
	D7 D5 W. LSL,				( get right mask )
   D1 D0 W. LSR,               ( get left mask )
	D3 A3 L. ADDA,				( get the address )
	RTS,						( DONE )
END-PROC


CODE PUTCHAR		( CHAR X Y <-- TOS )
   A4 -(RP) L. MOVE,  ( push context on stack )
	putchar B. BSR,
	D5 B. NOT,					( complement masks )
	D0 B. NOT,					( complement masks )
	XSIZE 1- # A2 L. MOVEA,		( increment Count, 1+ pre inc )
L: csloop
	(A3)+ D2 B. MOVE,			( get character scan line for draw )
   D2 D3 B. MOVE,              ( For high and low )
   D1 D2 B. LSR,               ( move into position )
   D7 D3 B. LSL,               ( Bottom of character )
   D0 (A0)  B. AND,			( clear out area to write into ) 
   D2 (A0)+ B. OR, 			( Put it in the displayed page )
   D5 (A0)  B. AND, 			( clear out area to write into ) 
   D3 (A0) B. OR,  			( Put it in the displayed page ) 
	A2 A0 L. ADDA,				( increment Count, 1+ pre inc )
	D4 csloop DBRA,   			( until done )
	(RP)+ A4 L. MOVEA, ( restore )
	NEXT, 
END-CODE


CODE PUTINVCHAR  ( inverse character drawing, clears background )
   A4 -(RP) L. MOVE,  ( push context on stack )
	putchar W. BSR,
L: csinvloop
	(A3)+ D2 B. MOVE,			( get character scan line for draw )
   D2 D3 B. MOVE,              ( For high and low )
   D1 D2 B. LSR,               ( move into position )
   D7 D3 B. LSL,               ( Bottom of character )
   D0 (A0)  B. OR,				( clear out area to write into ) 
   D2 (A0)+ B. EOR, 			( Put it in the displayed page )
   D5 (A0)  B. OR,				( clear out area to write into ) 
   D3 (A0) B. EOR,  			( Put it in the displayed page ) 
	XSIZE 1- # A0 L. ADDA,		( increment Count, 1+ pre inc )
	D4 csinvloop DBRA, 			( until done )
	(RP)+ A4 L. MOVEA,          ( restore )
	NEXT, 
END-CODE

CODE PUTORCHAR		
   A4 -(RP) L. MOVE,           ( push context on stack )
	putchar W. BSR,
L: orcsloop
	(A3)+ D2 B. MOVE,			( get character scan line for draw )
   D2 D3 B. MOVE,              ( For high and low )
   D1 D2 B. LSR,               ( move into position )
   D7 D3 B. LSL,               ( Bottom of character )
   D2 (A0)+ B. OR,				( Put it in the displayed page ) 
   D3 (A0)+ B. OR,				( Put it in the displayed page ) 
	XSIZE 2 - #  A0 L. ADDA,  	( increment Count, 1+ pre inc )
	D4 orcsloop DBRA,  			( until done )
	(RP)+ A4 L. MOVEA,          ( restore )
	NEXT, 
END-CODE

CODE PUTXORCHAR		( X Y char <-- TOS, XOR character writing )
   A4 -(RP) L. MOVE,  ( push context on stack )
	putchar W. BSR,
L: xorcsloop
	(A3)+ D2 B. MOVE,			( get character scan line for draw )
   D2 D3 B. MOVE,              ( For high and low )
   D1 D2 B. LSR,               ( move into position )
   D7 D3 B. LSL,               ( Bottom of character )
   D2 (A0)+ B. EOR, 			( Put it in the displayed page ) 
   D3 (A0)+ B. EOR, 			( Put it in the displayed page ) 
	XSIZE 2 - #  A0 L. ADDA,  	( increment Count, 1+ pre inc )
	D4 xorcsloop DBRA,   		( until done )
	(RP)+ A4 L. MOVEA, ( restore )
	NEXT, 
END-CODE

: PUTBNUM	  	( DISPLAY BIG NUMBERS AND PUNCT )
	DUP 20 = IF	( DO A SPACE AS A RECTANGLE )
		CLRPAT @ XCURS @ YCURS @ 
		2DUP CHARYSPACE @ + SWAP CHARXSPACE @ + SWAP RECTFILL ( CLR )
	ELSE
		DUP 2D = IF DROP 20 ELSE				( - ? )
			DUP 2E = IF DROP 21 ELSE			( . ? )
			 	0E -	( NORMALIZE TO CHARACTER 0-9 )
			THEN
		THEN
	   	DUP XCURS @ YCURS @ CHARMODE PERFORM
	   	DUP 21 > ( BIG CHARACTER ) 
	   	IF	
  			CURSORNEXT 
	   		DUP 0A + XCURS @ YCURS @ CHARMODE PERFORM
		THEN
	 THEN
	CURSORNEXT 
 	DROP	( DISGARD CHARACTER )
;

: PUTICON	  	( DISPLAY ICON )
	DUP 20 >= OVER 23 <= AND
		IF
			DUP 	 
			XCURS @ YCURS @ CHARMODE PERFORM
			4+ XCURS @ 16+ YCURS @ CHARMODE PERFORM
		ELSE
			DROP
		THEN
;

HEX

: SETATTR	( SET CHARACTER ATTRIBUTE )
	0A * CHARMODETBL +
	DUP @ CHSET !	( SETUP CHARACTER SET TYPE )
	DUP 4+ @ CHARMODE ! ( AND THE VECTOR )
	DUP 8+ C@ CHARXSPACE !	( CHARACTER X SPACING )
	9+ C@ CHARYSPACE !	( AND Y SPACING )
;

( A BOINGY BELL, USES PWM ON TWO DECAY RAMPS, CONSTANT FREQ )

: BEEP 
	TONE @   ( from 0 - 999 )
	DUP -1 DO   
		80 5000E C!
		DUP I DO LOOP ( ON RAMP #1 )
		80 5000F C! 
		I -2 DO LOOP  ( OFF RAMP # 2 )
	LOOP DROP 
; 

: PUTBIGCHAR   ( ZFACTX,ZFACTY, CHAR ZOOM IN ON A BITMAP CHARACTER )
   CHARXSPACE @ DUP >R 3 PICK * CHARXSPACE ! ( SAVE CHARACTER SIZE )
   CHARYSPACE @ DUP >R 2 PICK * CHARYSPACE !
   20 -
   CHSET @ 4+ W@ * CHSET @ + 8+ ( GET INTO CHARACTER SET )
   CHSET @ 4+ W@ 0
       DO  ( SCAN LOOP )
       DUP I +  ( GET CHARACTER BITMAP POINTER )
       CHSET @ W@ 0 
           DO ( BITMAP LOOP )
           I OVER 
           BITTEST           
           IF
             FILLPAT @ ELSE AREAPAT  
           THEN
             4 PICK I * XCURS @ + 
             4 PICK J * YCURS @ +
             OVER 7 PICK + OVER 7 PICK +
             RECTMODE PERFORM
          LOOP
       DROP
   LOOP
   3 NDROP
	CURSORNEXT
   R> CHARYSPACE ! R> CHARXSPACE ! ( RESTORE CHARACTER SIZE )
;

: PUTBC   ( CHAR ZOOM IN ON A BITMAP CHARACTER )
   20 -
   CHSET @ 4+ W@ * CHSET @ + 8+ ( GET INTO CHARACTER SET )
   CHSET @ 4+ W@ 0
   DO  ( SCAN LOOP )
       DUP I +  ( GET CHARACTER BITMAP POINTER )
       CHSET @ W@ 0 
       DO ( BITMAP LOOP )
           I OVER 
           BITTEST           
           IF
             FILLPAT @ ELSE AREAPAT 
           THEN
             I 2* XCURS @ + 
             J 3* YCURS @ +
             OVER 1+ OVER 2+
             RECTMODE PERFORM
       LOOP
       DROP
   LOOP
   DROP
	CURSORNEXT       
;
EVEN


