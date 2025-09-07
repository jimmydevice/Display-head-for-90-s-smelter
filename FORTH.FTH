( FORTH.FTH                                 JPD 19:32 07/22/90  )
( 32-bit protected mode 680x0 FORTH for ROM      12:47 04/30/90 )
( Copyright 1989 RealTime Engineering Inc. all rights reserved  )      
( POTCOMPUTER - ver 7.0 for pot computer display support        )
( This code is licensed for use in embedded applications only.  )  

DECIMAL
 7 EQU RTE-REL           0 EQU RTE-VER     0 EQU RTE-REV        
 7 EQU REL-MON           19 EQU REL-DAY    90 EQU REL-YR         
HEX

( memory assignments                             11:35 05/12/90 )
FORTH DEFINITIONS HEX BYTESWAP                                 
                                                               
000000 020000 ROM                     ( origin & length of ROM )
020000 08000  RAM                     ( origin & length of RAM )
027FFC EQU     EM                     ( top addr to use in RAM )
                                                             
TRUE EQU COMPILER?                    ( include interpreter/compiler )
TRUE EQU DOUBLES?                     ( include double number support )
FALSE EQU SFP?                        ( support software floating point )
TRUE EQU DEBUG                        ( Strip out debug tools )
                                                               
FALSE EQU 68010?                      ( 68010 support )
FALSE EQU 68020?                      ( 68020 support )
FALSE EQU 68332?                      ( 68332 support )

( This information is local to the process, another task can access this )
( information by indexing from the TCB base + offset of var )
( Local variables are located in the TCB and are allocated to the process. )
( The system initializes the variables by copying the spawning task's local )
( The system accesses the local variables by computing the address from )
( the base [ ACTIVETASK ] and the offset location, see below: )

( Table of offsets for local variables, also used in assembly programming )
( TCB base address + offset = local variable address )

( table of offsets for local variables, also used in assembly programming )
( TCB base address + offset = local variable address )
0  DUP EQU link       	    ( link to next task )
4+ DUP EQU taskstate  	    ( state of current task )
4+ DUP EQU rpswap     	    ( return pointer on swap )
4+ DUP EQU basetask   	    ( base task CFA )
4+ DUP EQU uemit      	    ( uemit vector )
4+ DUP EQU ukey       	    ( ukey vector )
4+ DUP EQU u?terminal 	    ( u?terminal vector ) 
4+ DUP EQU uabort     	    ( uabort vector )
4+ DUP EQU chkvect 	    ( Register bounds )  
4+ DUP EQU ovtrapvect 	    ( overflow )  
4+ DUP EQU div0vect   	    ( divide / 0 )     
4+ DUP EQU out 			( output buffer pointer )                 
4+ DUP EQU hld 			( holds addr latest char of text )        
4+ DUP EQU base 			( current system radix )                  
4+ DUP EQU r0 			    ( initial value of parameter stack)       
4+ DUP EQU s0 			    ( initial value of return stack)          
SFP? .IF                   ( software floating pt )
4+ DUP EQU  f#places       ( # of significant digits.                 )
4+ DUP EQU  fpstat                                                
4+ DUP EQU  'fperr         ( contains addr of error action )
4+ DUP EQU  x10                                                   
4+ DUP EQU  -chf           ( flag set if number is negative )
4+ DUP EQU  xtwo                                                  
4+ DUP EQU  dflag          ( <>0 if degrees )
 .THEN 
4+ DUP EQU lastx 	 		( Last x position for drawing )
4+ DUP EQU lasty 	 		( Last y position for drawing )
4+ DUP EQU xcurs 	 		( x cursor )
4+ DUP EQU ycurs 	 		( y cursor )
4+ DUP EQU xclpl 	 		( x clip rectangle Low )
4+ DUP EQU yclpl 	 		( y clip rectangle Low )
4+ DUP EQU xclph 	 		( x clip rectangle High )
4+ DUP EQU yclph 	 		( y clip rectangle High ) 
4+ DUP EQU drawmode 		( Draw mode vector )
4+ DUP EQU plotmode 		( Plot mode vector )
4+ DUP EQU rectmode        ( rectangle mode for big characters )
4+ DUP EQU chset 	 		( Character set pointer )
4+ DUP EQU scrollvect 	    ( Scrolling vector for this task )
4+ DUP EQU clrpat 		    ( clear pattern 0=clear ff=white 55 = gray )
4+ DUP EQU fillpat		    ( fill pattern )
4+ DUP EQU maskpage 		( Mask page base address for fast draw )
4+ DUP EQU drawpage 		( selects page to write to )
4+ DUP EQU altdrawpage 	( alternate drawing page )
4+ DUP EQU charmode 		( character vector for user plotting )
4+ DUP EQU charxspace 	    ( character x spacing )
4+ DUP EQU charyspace 	    ( character y spacing )
4+ DUP EQU linpat 		    ( current line pattern )
4+ DUP EQU xmargl	 		( x text margin Low )
4+ DUP EQU ymargl	 		( y text margin Low )
4+ DUP EQU xmargh	 		( x text margin High )
4+ DUP EQU ymargh	 		( y text margin High ) 
50 + DUP EQU pad           ( PAD buffer location )
EQU tcb-end                ( end of tcb - size of )

3C		EQU tccr 		    ( 3C: CCR: , for state restore <-- TOS at RTE, )
3E 	EQU tpc		        ( 3E: PC: stack at interrupt time <-- BOS )

( memory assignments                         RTE 12:00 06/30/89)

( equates to buffers and stacks                  11:37 10/20/89 )
COMPILER? NOT .IF -HEADERS .THEN                               
                                                               
100   EQU QUEBUFSIZE			( 255 chars for que buffer serial in )
20    EQU AUXBUFSIZE			( size of aux buffer for tablet )
80    EQU TIB_LEN              ( size of terminal input buffer )
200   EQU RTSIZE               ( depth of return stack )
200   EQU DSSIZE               ( depth of data stack )

EM 100 -        EQU  ^STR      ( string buffer )
^STR TIB_LEN -  EQU  ^TIB      ( text input buffer )
^TIB 4 -        EQU  ^R0       ( top of return stack )
^R0 RTSIZE -    EQU  ^S0       ( top of data stack )
^S0 DSSIZE -    EQU  ^LIMIT    ( last+1 addr for dict )
                                                               
( 680x0 macros                                   22:24 05/01/90 )
                                                               
( register usage:                                               )
(                                                               )
(   CPU             Forth                                       )
(   A4               IP                                         )
(   A5               W                                          )
(   A6               RP                                         )
(   A7 [USP]         SP                                         )
(                                                               )
                                                               
MACRO NEXT, (IP)+ W MOVE,   (W) A0 MOVE,   (A0) JMP,           
END-MACRO                                          

( equates                        RTE 12:00 06/30/89)
3	   EQU CTRL-C	
11	   EQU CTRL-Q		 		( Flow control characters for FIFO )
13	   EQU CTRL-S	
7F	   EQU CHARMASK	 			( mask for 7 bit chars )
7     EQU BELL
8     EQU BSIN

( Guaranteed locations and vectors           RTE 12:00 06/30/89)
    ^S0 , 
    ECLD ,              ( set stack ptr and cold vectors )
    BUSTRAP , 
    ADRTRAP ,
    ILLTRAP , 
    DIV00 ,
    CHKTRAP ,
    OVTRAP ,  
    PRIVTRAP ,
    TRACETRAP , 

    3C HERE - GAP ( set the unitialized interrupt trap )
    UNINITTRAP ,

    60 HERE - GAP ( set the interrupt page )

    SPURIOUSTRAP ,		( interrupt level 0 )
    SPURIOUSTRAP , 	( interrupt level 1 )
    SPURIOUSTRAP ,     ( parallel input level # 2, NO INPUT FOR NOW )
    BUGTRAP3 ,			( restart the system 3 )
    BUGTRAP4 ,			( funny interrupt )
    SIOIRQ , 			( serial and timer interrupt level # 5 )
    BUGTRAP6 ,			( restart the system 6 )
    BUGTRAP7 ,			( restart the system 7 non maskable )

( trap exception vector tables )
( user trap 0 , used to implement PAUSE on the multitasker )

    pause , ( Pause interrupt vector, user vector #0 )

( add user vectors here )
                                                               
FORTH          

( global system variable initialization )
                                                               
EVEN

L: INIT-FORTH        0 ,         ( link to top of FORTH voc )  
L: INIT-S0           ^S0 ,       ( initial stack pointer )     
L: INIT-R0           ^R0 ,       ( initial return stack ptr )  
L: INIT-TIB          ^TIB ,      ( addr of text input buffer)  
L: INIT-DP           0 ,         ( initial HERE for target )   
L: INIT-VOC-LINK     0 ,         ( link to last voc in chain ) 
L: INIT-LAST         0 ,         ( nfa last defined word )     

( machine cold start                             16:34 03/15/90 )
                                                               
ASSEMBLER                                                      
                                                               
L: ECLD     050002 # A0 MOVEA,		( turn off duart, all COMMS )
            0C0 # (A0) B. MOVE, 
            D0 L. CLR, D1 L. CLR, D2 L. CLR, D3 L. CLR,
            D4 L. CLR, D5 L. CLR, D6 L. CLR, D7 L. CLR,
            CLD1 # IP MOVE,                                 
            INIT-S0 , SP MOVE,                                 
            INIT-R0 , RP MOVE,                                 
L: NEXT     NEXT,                                              
ASSEMBLER

( TRAPS                                      RTE 12:00 06/30/89)

L: BUSTRAP   M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' BUSERR # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: ADRTRAP   M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' ADRERR # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: ILLTRAP   M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' ILLERR # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: CHKTRAP   M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack ) 
   ' CHKERR # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: OVTRAP    M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
 ' TRAPVERR # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: PRIVTRAP  M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' ?EXCPT # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: TRACETRAP M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' ?EXCPT # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: DIV00  	  M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
	' 0DIVIDE # W MOVE, (W) A0 MOVE, (A0) JMP,       

L: SPURIOUSTRAP  M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' SPURERR # W MOVE, (W) A0 MOVE, (A0) JMP,        

L: UNINITTRAP          
L: BUGTRAP3      
L: BUGTRAP4      
L: BUGTRAP6       
L: BUGTRAP7    
   M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
   ' UNINIT # W MOVE, (W) A0 MOVE, (A0) JMP,   
                                                               
FORTH                                                          
                                                               
L: CLD1  ] COLD [                                              
                                                               
( runtime routines                               16:34 03/15/90 )
                                                               
PROC does>  IP A0 MOVEA,                    ( runtime for DOES> )
            (RP)+ IP MOVE,                         ( get new IP )
            A0 -(RP) MOVE,                        ( save old IP )
            2 # IP ADDQ,                  ( ALIGN  does> , JSR, )
            4 # W  ADDQ,                 ( push BODY address of )
            W -(SP) MOVE,                 ( word being executed )
            NEXT, END-PROC                                     

PROC NEXT2     ( BRANCH FOR SWAPPING TASK )
   (W) A0 MOVE,   (A0) JMP,           
END-PROC

^LIMIT     CONSTANT LIMIT                                        
4          CONSTANT WSIZE
1B         CONSTANT ESC
0D         CONSTANT CRET		
0A         CONSTANT LF
20         CONSTANT BL
^TIB       CONSTANT TIB              (  terminal input buffer address   )

EVEN

THERE EQU ^QUEBUF        ( terminal queue input buffer )
QUEBUFSIZE ALLOT  
THERE EQU ^AUXBUF        ( AUX queue input buffer )
AUXBUFSIZE ALLOT  


VARIABLE QUEBUF 		      	( pointer to queue buffer )
VARIABLE HEAD 				    ( input buffer, queue head relative )
VARIABLE TAIL			  		( input buffer, queue tail relative )
VARIABLE INSTOPPED 	  		( serial input stopped )
VARIABLE OUTSTOPPED 	 		( serial output stopped )
VARIABLE BREAKFLAG 			( break flag, @ interrupt handler )
VARIABLE AUXBUF 	      	    ( pointer to aux input buffer )
VARIABLE AUXTAIL 		  		( aux serial buffer, queue tail relative )
VARIABLE AUXHEAD 		  		( aux serial buffer, queue head relative )
VARIABLE AUXINSTOPPED 	    	( aux serial input stopped )
VARIABLE AUXOUTSTOPPED 	 	( aux serial output stopped )
VARIABLE AUXBREAKFLAG 		    ( break flag, @ interrupt handler )
VARIABLE COMINSIG 	            ( PID for wait SERIAL IN ) 
VARIABLE AUXINSIG 	            ( PID for wait SERIAL IN ) 
VARIABLE #TIB 			        ( length of input stream in TIB )         

( create a local variable, usage - offset LOCAL VARNAME )
( Note: The user / programmer must supply the offset at present, see above )
( Maximum # of local variables = 65576, if all were byte )

ASSEMBLER

EVEN
CODE local
	ACTIVETASK # A0 L. MOVEA,		( Get task PCB )
	(A0) D0 L. MOVE,				( Get activetask address )
	(SP) A0 L. MOVEA,				( GET POINTER TO STRUCTURE )
	(A0) D0 W. ADD,					( get offset for variable )
	D0 (SP) L. MOVE,  				( local address = [activetask] + [offset] )
	NEXT,
END-CODE

: LOCAL  CREATE W,  DOES>  local ;                 

 link        LOCAL  LINK       	( link to next task )
 taskstate   LOCAL  TASKSTATE  	( state of current task )
 rpswap      LOCAL  RPSWAP     	( return pointer on swap )
 basetask    LOCAL  BASETASK   	( base task CFA )
 uemit       LOCAL  UEMIT      	( uemit vector )
 ukey        LOCAL  UKEY       	( ukey vector )
 u?terminal  LOCAL  U?TERMINAL 	( u?terminal vector )
 uabort      LOCAL  UABORT     	( uabort vector )
 chkvect 	  LOCAL	 CHKVECT 	  	( Register bounds )  
 ovtrapvect  LOCAL  OVTRAPVECT 	( overflow )  
 div0vect    LOCAL  DIV0VECT   	( divide / 0 )     
 out 		  LOCAL  OUT 		  	( output buffer pointer )                 
 hld 		  LOCAL  HLD 		  	( holds addr latest char of text )        
 base 	  	  LOCAL  BASE 	  		( current system radix )                  
 r0 		  LOCAL  R0 		  	( initial value of parameter stack)       
 s0 		  LOCAL  S0 		  	( initial value of return stack)          
SFP? .IF                           ( software floating pt )
 f#places    LOCAL  F#PLACES       ( # of significant digits.                 )
 fpstat      LOCAL  FPSTAT                                                
 'fperr      LOCAL  'FPERR         ( contains addr of error action )
 x10         LOCAL  X10                                                   
 -chf        LOCAL  -CHF           ( flag set if number is negative )
 xtwo        LOCAL  XTWO                                                  
 dflag       LOCAL  DFLAG          ( <>0 if degrees )
.THEN 
 lastx 	  LOCAL  LASTX 	  		( Last x position for drawing )
 lasty 	  LOCAL  LASTY 	  		( Last y position for drawing )
 xcurs 	  LOCAL  XCURS 	  		( x cursor )
 ycurs 	  LOCAL  YCURS 	  		( y cursor )
 xclpl 	  LOCAL  XCLPL 	  		( x clip rectangle Low )
 yclpl 	  LOCAL  YCLPL 	  		( y clip rectangle Low )
 xclph 	  LOCAL  XCLPH 	  		( x clip rectangle High )
 yclph 	  LOCAL  YCLPH 	  		( y clip rectangle High ) 
 drawmode    LOCAL  DRAWMODE   	( Draw mode vector )
 plotmode    LOCAL  PLOTMODE   	( Plot mode vector )
 rectmode    LOCAL  RECTMODE       ( rectangle mode for big characters )
 chset 	  LOCAL  CHSET 	  		( Character set pointer )
 scrollvect  LOCAL  SCROLLVECT 	( Scrolling vector for this task )
 clrpat 	  LOCAL  CLRPAT 	  	( clear pattern 0=clear ff=white 55 = gray )
 fillpat	  LOCAL  FILLPAT	  	( selected fill pattern )
 maskpage    LOCAL  MASKPAGE   	( Mask page base address for fast draw )
 drawpage    LOCAL  DRAWPAGE   	( selects page to write to )
 altdrawpage LOCAL  ALTDRAWPAGE	( selects alternate page to write to )
 charmode    LOCAL  CHARMODE   	( character vector for user plotting )
 charxspace  LOCAL  CHARXSPACE 	( character x spacing )
 charyspace  LOCAL  CHARYSPACE 	( character y spacing )
 linpat	  LOCAL  LINPAT	  		( current line pattern )
 xmargl	  LOCAL  XMARGL	 		( x text margin Low )
 ymargl	  LOCAL  YMARGL	 		( y text margin Low )
 xmargh	  LOCAL  XMARGH	 		( x text margin High )
 ymargh	  LOCAL  YMARGH	 		( y text margin High ) 
 pad         LOCAL  PAD        	( current output buffer )

( system variables and constants                 11:57 10/20/89 )

COMPILER? .IF                                                  
VARIABLE STATE          ( <>0 if compiling )                   
VARIABLE VOC-LINK       ( ptr to top of vocab chain )          
VARIABLE LAST           ( nfa most recent definition )         
VARIABLE >IN            ( input stream pointer )               
VARIABLE CONTEXT        ( 1st vocab in search order )          
VARIABLE CURRENT        ( compilation vocabulary )             
.THEN 

VARIABLE CSP            ( stack ptr, compiler security )       
VARIABLE DP             ( current dictionary pointer = HERE )  
VARIABLE NO_SKIP        ( <>0 if special WORD for ." etc)      
VARIABLE DPL            ( decimal places, input conversion )   
VARIABLE SPAN           ( length of last input via EXPECT )    
                                                               

( runtime routines                               10:39 03/15/90 )
                                                               
PROC nest   IP -(RP) MOVE,  4 d(W) IP LEA,   NEXT,  END-PROC   
PROC var    4 d(W) -(SP) MOVE,  ( ROM version)  NEXT, END-PROC 
PROC create 4 # W ADDQ,   W -(SP) MOVE,  NEXT,   END-PROC      
PROC const  4 d(W) -(SP) MOVE,  NEXT,   END-PROC               
PROC 2const 8 d(W) -(SP) MOVE,   4 d(W) -(SP) MOVE,            
            NEXT,   END-PROC                                   
                                                               
EVEN                                                           
L: vocab    ASSEMBLER  does> , JSR,   FORTH EVEN               
            COMPILER? .IF    ] 0E + @ CONTEXT ! EXIT [         
                      .ELSE  ] EXIT [  .THEN                   

                                                               
( runtime routines                               16:34 03/15/90 )
-HEADERS                                                       
                                                               
: litq      R@ DUP C@ 1+ R> + ALIGN >R ;                       
                                                               
: abortq        UABORT PERFORM ;

: uabortq    SWAP  ( get flag )                                 
            IF     CR CR ASCII " EMIT                          
                   HERE COUNT TYPE  ASCII " EMIT               
                   SPACE SPACE COUNT TYPE CR ABORT             
            ELSE   DROP THEN ;                                 
                                                               
: dotq      COUNT TYPE ;                                       
                                                               
( runtime routines                               16:35 03/15/90 )
COMPILER? .IF                                                  
                                                               
: runtime   LAST @ NAME> ! ;                                   
                                                               
: ;code     R> LAST @ NAME> ! ;                                
                                                               
.THEN                                                          
                                                               

CODE lit    (IP)+ -(SP) MOVE,   NEXT,  END-CODE                
                                                               

CODE dlit   (IP)+ -(SP) MOVE,                                  
            (IP)+ -(SP) MOVE,   NEXT,  END-CODE                
                                                               
( runtime routines                               16:35 03/15/90 )
                                                               
( limit start --- )                                            

CODE do     (SP)+ D0 MOVE,                                     
            (SP)+ D1 MOVE,                                     
   L: (do1  (IP)+ -(RP) MOVE,       ( push exit address)       
            80000000 # D2 MOVE,                                
            D1 D2 SUB,                                         
            D2 -(RP) MOVE,          ( push limit)              
            D2 D0 ADD,                                         
            D0 -(RP) MOVE,          ( start+difference)        
            NEXT,  END-CODE                                    

( runtime routines                               16:35 03/15/90 )
                                                               
( limit start --- )                                            

CODE ?do    (SP)+ D0 MOVE,                                     
            (SP)+ D1 MOVE,                                     
            D0 D1 CMP,                                         
            (do1 BNE,                                          
            (IP) IP MOVE,                                      
            NEXT,  END-CODE                                    

                                                               
( runtime routines                               08:58 03/15/90 )
                                                               

CODE leave  8 # RP ADDQ,   (RP)+ IP MOVE,                      
            NEXT,  END-CODE                                    
                                                               

CODE loop   1 # (RP) ADDQ,   loop1 BVS,                        
            (IP) IP ADDA,    NEXT,                             
  L: loop1  0C # RP ADD,    4 # IP ADDQ,                       
            NEXT,  END-CODE                                    
                                                               

CODE +loop  (SP)+ D0 MOVE,   D0 (RP) ADD,                      
            loop1 BVS,       (IP) IP ADDA,                     
            NEXT,  END-CODE                                    

                                                               
( runtime routines                               09:13 03/15/90 )
                                                               

CODE branch (IP) IP ADDA,   NEXT,  END-CODE                    
                                                               

CODE 0branch  (SP)+ TST,              1$ BNE,                  
            (IP) IP ADDA,   NEXT,                              
        1$: 4 # IP ADDQ,    NEXT,  END-CODE                    
                                                               

CODE of     (SP)+ D0 MOVE,   (SP) D0 CMP,   1$ BNE,            
            4 # SP ADDQ,   4 # IP ADDQ,   NEXT,                
    1$:     (IP) IP ADDA,                 NEXT,  END-CODE      
                                                               

CODE unnest (RP)+ IP MOVE,   NEXT,  END-CODE                   

HEADERS                                                        
                                                               
( digit>    >digit                               10:39 03/15/90 )
                                                               
( char base --- FALSE | value TRUE )                           

CODE DIGIT> (SP)+ D0 MOVE,    (SP)+ D1 MOVE,                   
            0 # D2 MOVEQ,     30 # D1 SUBI,        (  < "0"   ? )
            2$ BMI,           0A # D1 CMPI,        (  "0"-"9" ? )
            1$ BMI,           7 # D1 SUBQ,         (  >= "A " ? )
            0A # D1 CMPI,     2$ BMI,        (  < "A" & > "9" ? )
        1$: D0 D1 B. CMP,     2$ BGE,              (  >= base ? )
            1 # D2 SUBQ,      D1 -(SP) MOVE,                   
        2$: D2 -(SP) MOVE,    NEXT,  END-CODE                  
                                                               
( n --- ASCII_char; n < 36 )                                   

CODE >DIGIT (SP)+ D0 MOVE,    30 # D0 ADDI,                    
            3A # D0 CMPI,     1$ BMI,    7 # D0 ADDQ,          
        1$: D0 -(SP) MOVE,    NEXT,  END-CODE                  
( toggle count /string                           14:09 03/20/90 )
                                                               
( addr b --- )                                                 

CODE TOGGLE (SP)+ D0 MOVE,   (SP)+ A0 MOVE,                    
            D0 (A0) B. EOR,   NEXT, END-CODE                   
                                                               
( addr1 --- addr2 count )                                      

CODE COUNT  D0 CLR,   (SP) A0 MOVE,   (A0) D0 B. MOVE,         
            1 # (SP) ADDQ,   D0 -(SP) MOVE,                    
            NEXT,  END-CODE                                    
                                                               
( addr len n --- addr' len' )                                  

CODE /STRING  (SP)+ D0 MOVE,   (SP) D0 CMP,                    
            1$ BLE,          (SP) D0 MOVE,                     
        1$: D0 (SP) SUB,     D0 4 d(SP) ADD,                   
            NEXT,  END-CODE                                    
( skip                                           22:26 05/01/90 )
                                                               
( addr len char --- addr' len' )                               

( addr len char --- addr' len' )                               
CODE SKIP   (SP)+ D0 MOVE,   (SP)+ D1 MOVE,   3$ BEQ,          
            ' NO_SKIP >BODY , A0 MOVE,   (A0) TST,   3$ BNE,   
            (SP)+ A0 MOVE,   1 # D1 SUBQ,                      
       1$:  (A0)+ D0 B. CMP,   D1 1$ DBNE,   D1 EXT,           
            1 # D1 ADDQ,      2$ BEQ,    1 # A0 SUBQ,          
       2$:  A0 -(SP) MOVE,                                     
       3$:  D1 -(SP) MOVE,  NEXT,   END-CODE                   
                                                               
( scan                                           22:26 05/01/90 )
                                                               
( addr len char --- addr' len' )                               

CODE SCAN   (SP)+ D0 MOVE,   (SP)+ D1 MOVE,   3$ BEQ,          
            (SP)+ A0 MOVE,   1 # D1 SUBQ,                      
       1$:  (A0)+ D0 B. CMP,   D1 1$ DBEQ,   D1 EXT,           
            1 # D1 ADDQ,      2$ BEQ,    1 # A0 SUBQ,          
       2$:  A0 -(SP) MOVE,                                     
       3$:  D1 -(SP) MOVE,   NEXT,  END-CODE                   

                                                               
( search dictionary thread                       15:43 04/22/90 )
COMPILER? .IF                                                  
( call   A0 = nfa dictionary            A1 = addr input         )
( return D0 = CFA or zero if no match   A1 = addr input         )
(        D1 = length byte               A2 is destroyed         )
L: SCH-THREAD  ASSEMBLER                                       
            D0 CLR,   (A0)+ D0 B. MOVE,   D0 D1 MOVE,          
            03F # D0 ANDI,   A1 A2 MOVE,  ( save -> str)       
            (A1)+ D0 B. CMP, ( length?)  2$ BNE,  1 # D0 SUBQ, 
   1$:      (A0)+ (A1)+ B. CMPM,   D0 1$ DBNE,   2$ BNE,       
            A2 A1 MOVE,   A0 D0 MOVE,   4 # D0 ADDQ,   RTS,    
   2$:      A2 A1 MOVE,  01F # D0 ANDI,  D0 A0 ADD,            
            (A0) D0 MOVE,   D0 A0 MOVE,   SCH-THREAD BNE,      
            D0 CLR,  RTS,  FORTH                               
.THEN                                                          
                                                               
( dictionary search                              13:01 05/01/90 )
COMPILER? .IF  -HEADERS                                        
                                                               
( -1 ^thread1...^threadn ^str --- cfa len_byte | ^str FALSE )  

CODE find   (SP)+ A1 MOVE,                           ( A1 -> st )
        1$: (SP)+ A0 MOVE,   -1 # A0 CMPA,   5$ BEQ,           
            (SP)  A0 CMPA,   1$ BEQ,           ( skip duplicate )
            (A0)  A0 MOVE,   1$ BEQ,         ( skip zero thread )
            SCH-THREAD BSR,                                    
            0 # A0 CMPA,     1$ BEQ,                           
        2$: -1 # (SP)+ CMPI,  2$ BNE,             ( drop thread )
            D0 -(SP) MOVE,   D1  -(SP) MOVE,   NEXT,           
        5$: A1 -(SP) MOVE,   0 # -(SP) MOVE,   NEXT,           
            END-CODE                                           
                                                               
HEADERS .THEN                                                  
( um*                                            09:05 05/01/90 )
68020? 68332? OR NOT .IF                                       
( D0 D1 * D2 D3 = D2 D1 )                                      
PROC um*    D1 D4 W. MOVE, D3 D4 W. OR, 1$  BNE,               
            D2 D0 W. MULU,   0 # D2 MOVEQ,      ( 16-bit ok     )
            D0 D1 MOVE, RTS,                                   
        1$: D0 D4 MOVE,                     ( 32-bit needed     )
            D2 D4 W. MULU,     D3 D0 W. MULU,                  
            D1 D2 W. MULU,     D3 D1 W. MULU,                  
            D4 D5 W. MOVE,  D4 W. CLR,  D4 SWAP,  0 # D3 MOVE, 
            D2 D4 L. ADD,   D3 D3 W. ADDX, D0 D4 L. ADD,       
            D4 D2 W. MOVE,  D2 SWAP,       D5 D2 W. MOVE,      
            D4 W. CLR,      D4 D3 W. ADDX,                     
            D3 SWAP,  D4 SWAP,  D3 D1 L. ADD,  D4 D1 L. ADDX,  
            D2 D1 EXG,      RTS, END-PROC                      
.THEN                                                          
( um*                                            09:04 05/01/90 )
                                                               
68020? 68332? OR NOT .IF                                       
                                                               
( u1 u2 --- ud )                                               

CODE UM*    (SP)+ D1 W. MOVE,      (SP)+ D0 W. MOVE,           
            (SP)+ D3 W. MOVE,      (SP)+ D2 W. MOVE,           
            um* W. BSR,                                        
            D1 -(SP) L. MOVE,      D2 -(SP) L. MOVE,           
            NEXT, END-CODE                                     
                                                               
.THEN                                                          

                                                               
                                                               
( m*                                             09:05 05/01/90 )
                                                               
68332? 68020? OR NOT .IF                                       
                                                               
PROC m*     D1 D4 W. MOVE, D3 D4 W. OR, 1$  BNE,  ( jump 32-bit )
            D2 D0 W. MULS, D0 D1 MOVE,                 ( 16-bit )
            D2 SMI, D2 W. EXT, D2 EXT, RTS,                    
    1$:     D1 W. TST, D5 SMI, 2$ BPL, D0 W. NEG, D1 W. NEGX,  
    2$:     D3 W. TST, D6 SMI, 3$ BPL, D2 W. NEG, D3 W. NEGX,  
    3$:     um* W. BSR, D5 D6 B. EOR, 4$ BEQ, D1 NEG, D2 NEGX, 
    4$:     RTS, END-PROC                                      
                                                               
.THEN                                                          

( m* *                                           14:33 05/01/90 )
                                                               
68332? 68020? OR NOT .IF                                       
                                                               
( n1 n2 --- d )                                                

CODE M*     (SP)+ D1 W. MOVE,      (SP)+ D0 W. MOVE,           
            (SP)+ D3 W. MOVE,      (SP)+ D2 W. MOVE,           
            m* W. BSR,                                         
            D1 -(SP) L. MOVE,      D2 -(SP) L. MOVE,           
            NEXT,   END-CODE                                   
                                                               
( n1 n2 --- n3 )                                               
: *         M* DROP ;                                          
                                                               
.THEN                                                          
                                                               
( um* m* *                                       12:30 05/01/90 )
68020? 68332? OR .IF                                           
                                                               

CODE UM*    (SP)+ D0 MOVE,  (SP)+ D1 MOVE,                     
            D0 { D2 D1 } L. MULU,                              
            D1 -(SP) MOVE,   D2 -(SP) MOVE,  NEXT, END-CODE    
                                                               

CODE M*     (SP)+ D0 MOVE,  (SP)+ D1 MOVE,                     
            D0 { D2 D1 } L. MULS,                              
            D1 -(SP) MOVE,   D2 -(SP) MOVE,  NEXT, END-CODE    
                                                               

CODE *      (SP)+ D0 MOVE,  (SP)+ D1 MOVE,                     
            D0 { D2 D1 } L. MULS,                              
            D1 -(SP) MOVE,   NEXT, END-CODE                    
                                                               
.THEN                                                          
( um/mod                                         13:01 05/01/90 )
68020? 68332? OR NOT .IF                                       
( ud1 u2 --- urem uquot )                                      

CODE UM/MOD    (SP)+ D2 MOVE,   1$ BEQ,                        
        (SP)+ D1 MOVE,   (SP)+ D0 MOVE,                        
        D1 D2 CMP,   2$ BLS,                                   
        01F # D3 W. MOVE,      0EF # CCR B. ANDI,  ( X bit = 0)
  3$:   D0 D0 L. ADDX,   D1 D1 L. ADDX,   5$ BCC,                    
  4$:   D2 D1 SUB,             010 # CCR B. ORI,   ( X bit = 1)
        3$ D3 DBF,   6$ BRA,                                   
  5$:   D1 D2 CMP,   4$ BLS,   0EF # CCR B. ANDI,  3$ D3 DBF,  
  6$:   D0 D0 L. ADDX,   D1 -(SP) MOVE,   D0 -(SP) MOVE,   NEXT,  
  2$:   -8 # SP ADDA,                                          
  1$:   -1 # D0 MOVEQ,                                         
        D0 (SP) MOVE,   D0 4 d(SP) MOVE,   NEXT,  END-CODE     
.THEN                                                          
( um/mod                                         14:34 05/01/90 )
68020? 68332? OR .IF                                           
                                                               
( ud1 u2 --- urem uquot )                                      

CODE UM/MOD (SP)+ D0 MOVE,                      ( divisor       )
            (SP)+ D2 MOVE,  (SP)+ D1 MOVE,      ( dividend      )
            D0 { D2 D1 } L. DIVU,               ( 64/32         )
            D2 -(SP) MOVE,   D1 -(SP) MOVE,                    
            NEXT,  END-CODE                                    
.THEN                                                          
                                                               
-HEADERS                                                       
( d n --- rem dquot ; used only by "#" )                       
: MU/MOD    >R 0 R@ UM/MOD  R> SWAP >R UM/MOD  R> ;            
HEADERS                                                        
                                                               
( m/mod                                          22:28 05/01/90 )
68020? 68332? OR NOT .IF                                       

( D0 divisor  D2:D1 H:L dividend --> D1: quotient D2: remainder )

PROC m/mod  D0 D4 L. MOVE,     1$ BPL,   D0 L. NEG,                    
        1$: D2 D5 L. MOVE,     2$ BPL,   D1 L. NEG,   D2 L. NEGX,         
        2$: 0EF # CCR B. ANDI, 20 # D3 MOVEQ,   4$ BRA,  
        3$: D2 D2 L. ADDX,     D0 D2 L. SUB,                           
            4$ BCC,            D0 D2 L. ADD,                           
        4$: D1 D1 L. ADDX,     D3 3$ DBF,   D1 L. NOT,                 
            D5 L. TST,         5$ BPL,      D2 L. NEG,                 
        5$: D4 D5 L. EOR,      6$ BPL,      D1 L. NEG,                 
            D2 L. TST,         6$ BEQ,                              
            D4 D2 L. ADD,      1 # D1 L. SUBQ,                         
        6$: RTS,  END-PROC                                     
.THEN                                                          
(  m/mod /mod /                                  14:39 05/01/90 )
68020? 68332? OR NOT .IF                                       
( d n --- rem quot )                                           

CODE M/MOD  (SP)+ D0 MOVE,                      ( divisor       )
            (SP)+ D2 MOVE,  (SP)+ D1 MOVE,      ( dividend      )
            m/mod BSR,   D2 -(SP) MOVE,   D1 -(SP) MOVE,       
            NEXT,   END-CODE                                   
                                                               
( n1 n2 --- remainder quotient )                               

CODE /MOD   (SP)+ D0 MOVE,   (SP)+ D1 MOVE,   
            D2 SMI,  D2 W. EXT,  D2 EXT,        
            m/mod W. BSR,   
            D2 -(SP) MOVE,   D1 -(SP) MOVE,   NEXT,  END-CODE  
                                                               
( n1 n2 --- quotient )                                         

CODE /      (SP)+ D0 MOVE,   (SP) D1 MOVE,   
            D2 SMI,  D2 W. EXT,  D2 EXT,        
            m/mod W. BSR,   
            D1 (SP)  MOVE,   NEXT,  END-CODE                   
.THEN                                                          
(  m/mod                                         14:36 05/01/90 )
68020? 68332? OR .IF                                           
                                                               
( d n --- rem quot )                                           

CODE M/MOD  (SP)+ D0 MOVE,                             ( diviso )
            (SP)+ D2 MOVE,  (SP)+ D1 MOVE,            ( dividen )
            D0 { D2 D1 } L. DIVS,  ( D2:D1/D0 -> D2 rem, D1 quo )
            D0 D4 MOVE,  D2 D4 EOR,  1$ BMI,                   
            D2 -(SP) MOVE,   D1 -(SP) MOVE,   NEXT,            
        1$: D2 TST,  2$ BEQ,                                   
            1 # D1 SUBQ,   D0 D2 ADD,   ( floor quot, adjust re )
        2$: D2 -(SP) MOVE,   D1 -(SP) MOVE,                    
            NEXT,   END-CODE                                   
                                                               
.THEN                                                          
                                                               
(  /mod                                          22:30 05/01/90 )
68020? 68332? OR .IF                                           
                                                               
( n1 n2 --- rem quot )                                         

CODE /MOD   (SP)+ D0 MOVE,                             ( diviso )
            (SP)+ D1 MOVE,                   ( dividend low hal )
            D2 SMI,  D2 EXTB,             ( sign extend dividen )
            D0 { D2 D1 } L. DIVS,  ( D2:D1/D0 -> D2 rem, D1 quo )
            D0 D4 MOVE,  D2 D4 EOR,  1$ BMI,                   
            D2 -(SP) MOVE,   D1 -(SP) MOVE,   NEXT,            
        1$: D2 TST,  2$ BEQ,                                   
            1 # D1 SUBQ,   D0 D2 ADD,   ( floor quot, adjust re )
        2$: D2 -(SP) MOVE,   D1 -(SP) MOVE,                    
            NEXT,   END-CODE                                   
                                                               
.THEN                                                          
(  /                                             22:30 05/01/90 )
68020? 68332? OR .IF                                           
                                                               
( n1 n2 --- rem quot )                                         

CODE /      (SP)+ D0 MOVE,                             ( diviso )
            (SP)+ D1 MOVE,                   ( dividend low hal )
            D2 SMI,  D2 EXTB,             ( sign extend dividen )
            D0 { D2 D1 } L. DIVS,  ( D2:D1/D0 -> D2 rem, D1 quo )
            D0 D4 MOVE,  D2 D4 EOR,  1$ BMI,                   
            D1 -(SP) MOVE,   NEXT,                             
        1$: D2 TST,  2$ BEQ,                                   
            1 # D1 SUBQ,                        ( floor quotien )
        2$: D1 -(SP) MOVE,  NEXT,   END-CODE                   
                                                               
.THEN                                                          
                                                               
( + - 1+ 2+ 1- 2- 4+ 4-                          14:12 05/01/90 )


CODE +      (SP)+ D0 MOVE,   D0 (SP) ADD,   NEXT,  END-CODE    

CODE -      (SP)+ D0 MOVE,   D0 (SP) SUB,   NEXT,  END-CODE    
                                                               

CODE 1+     1 # (SP) ADDQ,   NEXT,  END-CODE                   

CODE 1-     1 # (SP) SUBQ,   NEXT,  END-CODE                   
                                                               

CODE 2+     2 # (SP) ADDQ,   NEXT,  END-CODE                   

CODE 2-     2 # (SP) SUBQ,   NEXT,  END-CODE                   


CODE 3+     2 # (SP) ADDQ,   NEXT,  END-CODE                   

CODE 3-     2 # (SP) SUBQ,   NEXT,  END-CODE                   
                                                               

CODE 4+     4 # (SP) ADDQ,   NEXT,  END-CODE                   

CODE 4-     4 # (SP) SUBQ,   NEXT,  END-CODE                   


CODE 5+     5 # (SP) ADDQ,  NEXT,   END-CODE                

CODE 5-     5 # (SP) SUBQ,  NEXT,   END-CODE                


CODE 6+     6 # (SP) ADDQ,  NEXT,   END-CODE                

CODE 6-     6 # (SP) SUBQ,  NEXT,   END-CODE                


CODE 7+     7 # (SP) ADDQ,  NEXT,   END-CODE                

CODE 7-     7 # (SP) SUBQ,  NEXT,   END-CODE                


CODE 8+     8 # (SP) ADDQ,  NEXT,   END-CODE

CODE 8-     8 # (SP) SUBQ,  NEXT,   END-CODE                


CODE 9+     9 # (SP) ADDI,  NEXT,   END-CODE

CODE 9-     9 # (SP) SUBI,  NEXT,   END-CODE                


CODE 10+    0A # (SP) ADDI,  NEXT,   END-CODE

CODE 10-    0A # (SP) SUBI,  NEXT,   END-CODE                


CODE 11+    0B # (SP) ADDI,  NEXT,   END-CODE

CODE 11-    0B # (SP) SUBI,  NEXT,   END-CODE                


CODE 12+    0C # (SP) ADDI,  NEXT,   END-CODE

CODE 12-    0C # (SP) SUBI,  NEXT,   END-CODE                


CODE 13+    0D # (SP) ADDI,  NEXT,   END-CODE

CODE 13-    0D # (SP) SUBI,  NEXT,   END-CODE                


CODE 14+    0E # (SP) ADDI,  NEXT,   END-CODE

CODE 14-    0E # (SP) SUBI,  NEXT,   END-CODE                


CODE 15+    0F # (SP) ADDI,  NEXT,   END-CODE

CODE 15-    0F # (SP) SUBI,  NEXT,   END-CODE                


CODE 16+    10 # (SP) ADDI,  NEXT,   END-CODE

CODE 16-    10 # (SP) SUBI,  NEXT,   END-CODE                

( 8* 16* 64* 80* 8/ 16/ 8/CEILING 64/ 	)


CODE 8*         (SP) D0 MOVE,   3 # D0 ASL,                     
                D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 10*       (SP) D0 MOVE,   1 # D0 ASL,		( * 2 )                     
				D0 D1 L. MOVE,  2 # D0 ASL,		( * 8 )
				D1 D0 L. ADD,					( D0 = D0 * 10 )
               D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 3*        (SP) D0 MOVE,  
               1 # D0 ASL,		( * 2 )                     
               D0 (SP) ADD,   NEXT, END-CODE                  


CODE 16*        (SP) D0 MOVE,   4 # D0 ASL,                     
                D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 64*       (SP) D0 MOVE,   6 # D0 ASL,                     
                D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 80*       (SP) D0 MOVE,   4 # D0 ASL,		( * 16 )                     
				D0 D1 L. MOVE,  2 # D0 ASL,		( * 64 )
				D1 D0 L. ADD,					( D0 = D0 * 80 )
               D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 128*       (SP) D0 MOVE,   7 # D0 ASL,                     
                D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 256*       (SP) D0 MOVE,   8 # D0 ASL,                     
                D0 (SP) MOVE,   NEXT, END-CODE                  


CODE 8/         (SP) D0 L. MOVE, 3 # D0 L. ASR,                 
                D0 (SP) L. MOVE, NEXT,   END-CODE               


CODE 16/         (SP) D0 L. MOVE, 4 # D0 L. ASR,                 
                D0 (SP) L. MOVE, NEXT,   END-CODE               


CODE 8/CEILING  (SP) D0 L. MOVE, 3 # D0 L. ASR,                 
				07 # L. (SP) ANDI, noceiling BEQ,
				1 # D0 L. ADDI,
L: noceiling    D0 (SP) L. MOVE, NEXT,   END-CODE               

( 2* 4* 2/ 4/                                    18:59 03/22/90 )


CODE 2*     (SP) D0 MOVE,   D0 (SP) ADD,   NEXT,   END-CODE    
                                                               

CODE 4*     (SP) D0 MOVE,   2 # D0 ASL,                        
            D0 (SP) MOVE,   NEXT,   END-CODE                   
                                                               

CODE 2/     (SP) D0 MOVE,   1 # D0 ASR,                        
            D0 (SP) MOVE,   NEXT,   END-CODE                   
                                                               

CODE 4/     (SP) D0 MOVE,   2 # D0 ASR,                        
            D0 (SP) MOVE,   NEXT,   END-CODE                   

( abs max min negate s>d                         15:25 03/15/90 )
                                                               

CODE NEGATE (SP) NEG,   NEXT,   END-CODE                       
                                                               

CODE S>D    D0 CLR,   (SP) TST,   1$ BPL,   1 # D0 SUBQ,       
        1$: D0 -(SP) MOVE,   NEXT,   END-CODE                  
                                                               

CODE ABS    (SP) TST,   1$ BPL,   (SP) NEG,                    
        1$: NEXT,  END-CODE                                    
                                                               

CODE MAX    (SP)+ D0 MOVE,   (SP) D0 CMP,   1$ BLT,            
            D0 (SP)  MOVE,                                     
        1$: NEXT,  END-CODE                                    

CODE MIN    (SP)+ D0 MOVE,   (SP) D0 CMP,   1$ BGT,            
            D0 (SP)  MOVE,                                     
        1$: NEXT,  END-CODE                                    
( dnegate dabs                                   19:45 03/15/90 )
                                                               

CODE DNEGATE  4 d(SP) NEG,   (SP) NEGX,   NEXT,  END-CODE      
                                                               
( DABS is needed by D.R                                         )

CODE DABS   (SP) TST,   1$ BPL,                                
            4 d(SP) NEG,   (SP) NEGX,                          
        1$: NEXT,  END-CODE                                    


( d+ d-                                          19:48 03/15/90 )
                                                               
DOUBLES? COMPILER? OR .IF                                      

CODE D+     (SP)+ D0 MOVE,    (SP)+ D1 MOVE,                   
            D1 4 d(SP) ADD,   (SP)  D1 MOVE,                   
            D1 D0 L. ADDX,   D0 (SP) MOVE,   NEXT,  END-CODE      
.THEN                                                          
                                                               
DOUBLES? .IF                                                   

CODE D-     (SP)+ D0 MOVE,    (SP)+ D1 MOVE,                   
            D1 4 d(SP) SUB,   (SP)  D1 MOVE,                   
            D1 D0 SUBX,   D0 (SP) MOVE,   NEXT,  END-CODE      
.THEN                                                          

                                                               
( d2* d2/                                        19:58 03/15/90 )
                                                               
DOUBLES? .IF                                                   

CODE D2*    (SP)+ D0 MOVE,   (SP)+ D1 MOVE,                    
            1 # D1 ASL,   1 # D0 ROXL,                         
            D1 -(SP) MOVE,   D0 -(SP) MOVE,                    
            NEXT,   END-CODE                                   
                                                               

CODE D2/    (SP)+ D0 MOVE,   (SP)+ D1 MOVE,                    
            1 # D0 ASR,   1 # D1 ROXR,                         
            D1 -(SP) MOVE,   D0 -(SP) MOVE,                    
            NEXT,   END-CODE                                   
.THEN                                                          

: CRESET  ( 8b addr --)  TUCK C@ SWAP NOT AND SWAP C! ;        
                                                               
( d u --- d )                                                  
: D/          SWAP OVER /MOD >R SWAP UM/MOD                    
              SWAP DROP R> ;                                   
                                                               
 
( u --- lo_byte hi_byte ; equiv to 100 /MOD )                   

CODE SPLIT      (SP)+ D0 MOVE,
                0 # D1 MOVEQ, D0 D1 B. MOVE,                    
                D1 -(SP) MOVE, 8 # D0 W. ASR,                   
                FF # D0 ANDI, D0 -(SP) MOVE, NEXT, END-CODE     

( lo_byte hi_byte --- u ; equiv to 8 SHIFT OR )                 

CODE COMBINE    (SP)+ D0 MOVE, 8 # D0 ASL,                      
                D0 (SP) OR, NEXT, END-CODE                      

( wsplit wcombine                            RTE 12:00 06/30/89)

( u --- lo_wd hi_wd )

CODE WSPLIT     0 # D0 MOVEQ,
                (SP) W. D0 MOVE, (SP) W. CLR,                   
                D0 -(SP) MOVE, NEXT, END-CODE                   

( lo_word hi_word --- u )

CODE WCOMBINE   (SP)+ D0 MOVE, D0 (SP) W. MOVE, NEXT, END-CODE  


                                                               
( d4* d4/                                        19:53 03/15/90 )
                                                               
DOUBLES? .IF                                                   

CODE D4*    (SP)+ D0 MOVE,   (SP)+ D1 MOVE,                    
            1 # D1 ASL,   1 # D0 ROXL,                         
            1 # D1 ASL,   1 # D0 ROXL,                         
            D1 -(SP) MOVE,   D0 -(SP) MOVE,                    
            NEXT,   END-CODE                                   
                                                               

CODE D4/    (SP)+ D0 MOVE,   (SP)+ D1 MOVE,                    
            1 # D2 ASR,   1 # D1 ROXR,                         
            1 # D2 ASR,   1 # D1 ROXR,                         
            D1 -(SP) MOVE,   D0 -(SP) MOVE,                    
            NEXT,   END-CODE                                   
.THEN                                                          
                                                               
( and or xor not                                 17:02 05/03/90 )
                                                               

CODE AND    (SP)+ D0 MOVE,   D0 (SP) AND,  NEXT,  END-CODE     
                                                               

CODE OR     (SP)+ D0 MOVE,   D0 (SP) OR,   NEXT,  END-CODE     
                                                               

CODE XOR    (SP)+ D0 MOVE,   D0 (SP) EOR,  NEXT,  END-CODE     
                                                               

CODE NOT    (SP) NOT,   NEXT, END-CODE                         
                                                               
                                                               
( = < >                                          22:32 05/01/90 )
68020? 68332? OR NOT .IF                                       
                                                               

CODE =      (SP)+ (SP)+ CMPM,   D0 SEQ,   D0 W. EXT,           
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        

CODE <      (SP)+ (SP)+ CMPM,   D0 SLT,   D0 W. EXT,           
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        

CODE >      (SP)+ (SP)+ CMPM,   D0 SGT,   D0 W. EXT,           
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        
                                                               

CODE U<     (SP)+ (SP)+ CMPM,   D0 SCS,   D0 W. EXT,           
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        

CODE U>     (SP)+ (SP)+ CMPM,   D0 SCC,   D0 W. EXT,           
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        
.THEN                                                          
                                                               
( = < >                                          22:36 05/01/90 )
68020? 68332? OR .IF                                           
                                                               

CODE =      (SP)+ (SP)+ CMPM,   D0 SEQ,   D0 EXTB,             
            D0 -(SP) MOVE,   NEXT,   END-CODE                  

CODE <      (SP)+ (SP)+ CMPM,   D0 SLT,   D0 EXTB,             
            D0 -(SP) MOVE,   NEXT,   END-CODE                  

CODE >      (SP)+ (SP)+ CMPM,   D0 SGT,   D0 EXTB,             
            D0 -(SP) MOVE,   NEXT,   END-CODE                  
                                                               

CODE U<     (SP)+ (SP)+ CMPM,   D0 SCS,   D0 EXTB,             
            D0 -(SP) MOVE,   NEXT,   END-CODE                  

CODE U>     (SP)+ (SP)+ CMPM,   D0 SCC,   D0 EXTB,             
            D0 -(SP) MOVE,   NEXT,   END-CODE                  
.THEN                                                          
                                                               
( 0< 0= 0> 0<>                                   22:33 05/01/90 )
68020? 68332? OR NOT .IF                                       
                                                               

CODE 0<     (SP)+ TST,   D0 SMI,   D0 W. EXT,                  
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        
                                                               

CODE 0=     (SP)+ TST,   D0 SEQ,   D0 W. EXT,                  
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        
                                                               

CODE 0>     (SP)+ TST,   D0 SGT,   D0 W. EXT,                  
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        
                                                               

CODE 0<>    (SP)+ TST,   D0 SNE,   D0 W. EXT,                  
            D0 EXT,   D0 -(SP) MOVE,   NEXT,   END-CODE        
                                                               
.THEN                                                          
( 0< 0= 0> 0<>                                   22:36 05/01/90 )
68020? 68332? OR .IF                                           
                                                               

CODE 0<     (SP)+ TST,   D0 SMI,   D0 EXTB,                    
            D0 -(SP) MOVE,   NEXT,   END-CODE                  
                                                               

CODE 0=     (SP)+ TST,   D0 SEQ,   D0 EXTB,                    
            D0 -(SP) MOVE,   NEXT,   END-CODE                  
                                                               

CODE 0>     (SP)+ TST,   D0 SGT,   D0 EXTB,                    
            D0 -(SP) MOVE,   NEXT,   END-CODE                  
                                                               

CODE 0<>    (SP)+ TST,   D0 SNE,   D0 EXTB,                    
            D0 -(SP) MOVE,   NEXT,   END-CODE                  
                                                               
.THEN                                                          
( d< d>                                          22:33 05/01/90 )
DOUBLES? .IF                                                   
                                                               

CODE D<     0 # D0 MOVEQ,                                      
            8  d(SP) D1 MOVE,    (SP) D1 CMP, 1$ BGT,          
            0C d(SP) D1 MOVE, 4 d(SP) D1 CMP, 1$ BGE,          
            -1 # D0 MOVEQ,                                     
    1$:     10 # SP ADDA, D0 -(SP) MOVE, NEXT, END-CODE        
                                                               

CODE D>     0 # D0 MOVEQ,                                      
            8  d(SP) D1 MOVE,    (SP) D1 CMP, 1$ BLT,          
            0C d(SP) D1 MOVE, 4 d(SP) D1 CMP, 1$ BLE,          
            -1 # D0 MOVEQ,                                     
    1$:     10 # SP ADDA, D0 -(SP) MOVE, NEXT, END-CODE        
.THEN                                                          
                                                               
( d=                                             21:43 04/25/90 )
                                                               
DOUBLES? .IF                                                   

CODE D=     0 # D0 MOVEQ,                                      
            8  d(SP) D1 MOVE,    (SP) D1 CMP, 1$ BNE,          
            0C d(SP) D1 MOVE, 4 d(SP) D1 CMP, 1$ BNE,          
            -1 # D0 MOVEQ,                                     
      1$:   10 # SP ADDA, D0 -(SP) MOVE, NEXT, END-CODE        
                                                               
: D0=       OR 0= ;                                            
                                                               
: D0<       NIP 0< ;                                           
                                                               
: DU<       2 PICK OVER XOR 0<                                 
            IF    2DROP D0< 0=  ELSE D- D0<  THEN ;            
.THEN                                                          
( sp@ rp@ sp! rp!                                16:05 03/15/90 )
                                                               
(  --- addr )                                                  

CODE SP@    SP -(SP) MOVE,   NEXT,  END-CODE                   

CODE RP@    RP -(SP) MOVE,   NEXT,  END-CODE                   
                                                               
( addr --- )                                                   

CODE SP!    (SP)+ SP MOVE,   NEXT,  END-CODE                   

CODE RP!    (SP)+ RP MOVE,   NEXT,  END-CODE                   

                                                               
( >r r> r@  i j                                  16:17 04/30/90 )
                                                               

CODE >R     (SP)+ -(RP) MOVE,       NEXT,  END-CODE            
                                                               

CODE R>     (RP)+ -(SP) MOVE,       NEXT,  END-CODE            
                                                               

CODE R@     (RP)  -(SP) MOVE,       NEXT,  END-CODE            


CODE OVERR@     WSIZE d(RP) -(SP) MOVE, NEXT,  END-CODE


CODE 2DUPR@     WSIZE d(RP) -(SP) MOVE,          
				 (RP) -(SP) MOVE, NEXT,  END-CODE         


CODE I      (RP) D0 MOVE,    4 d(RP) D0 SUB,                   
            D0 -(SP) MOVE,          NEXT,  END-CODE            
                                                               

CODE J      0C d(RP) D0 MOVE,   10 d(RP) D0 SUB,               
            D0 -(SP) MOVE,          NEXT,  END-CODE            
                                                               
( hi-Byte/lo-byte  --- lo/high BIG TO LITTLE ENDIAN SWAP )

CODE SWAB
				(SP) D0 MOVE,
				8 # D0 W. ROL,
				D0 (SP) MOVE,
NEXT, END-CODE

( hi-Byte/lo-byte  --- lo/high BIG TO LITTLE ENDIAN SWAP )

CODE SWAD
				(SP) D0 L. MOVE,
				8 # D0 W. ROL,
				D0 SWAP,
				8 # D0 W. ROL,
				D0 (SP) L. MOVE,
NEXT, END-CODE


( dup drop swap over rot ?dup                    22:41 05/01/90 )
                                                               

CODE DUP    (SP) -(SP) MOVE,        NEXT,  END-CODE            


CODE NDROP  
           (SP)+ D7 L. MOVE, 2 # D7 L. ASL, D7 SP L. ADDA,	( Fix the stack )
           NEXT,  END-CODE


CODE PSWAP     (SP)+ D7 L. MOVE,          2 # D7 L. ASL,             
				(SP)+ D1 L. MOVE,          2 # D1 L. ASL,             
               0 d(SP, D7) L. D0 MOVE,                         
				0 d(SP, D1) L. D2 MOVE,
               D2 0 d(SP, D7) L. MOVE,                         
				D0 0 d(SP, D1) L. MOVE,
               NEXT,  END-CODE


CODE DROP   4 # SP ADDQ,            NEXT,  END-CODE            
                                                               

CODE SWAP   (SP)+ D0 MOVE,   (SP) D1  MOVE,                    
            D0 (SP)  MOVE,   D1 -(SP) MOVE,   NEXT,  END-CODE  
                                                               

CODE OVER   4 d(SP) -(SP) MOVE,     NEXT,  END-CODE            
                                                               

CODE ROT    (SP)+ M< D0-D2>M MOVEM,  D1 -(SP) MOVE,            
            D0 -(SP) MOVE,   D2 -(SP) MOVE,  NEXT,  END-CODE   

: -ROT      ROT ROT ;
                                                               

CODE ?DUP   (SP) TST,   1$ BEQ,   (SP) -(SP) MOVE,             
       1$:  NEXT,  END-CODE                                    
( pick nip tuck depth                            16:36 03/15/90 )
                                                               

CODE PICK   (SP)+ D0 MOVE,   2 # D0 ASL,                       
            0 d(SP, D0) -(SP) MOVE,   NEXT,   END-CODE         
                                                               

CODE NIP    (SP)+ (SP) MOVE,          NEXT, END-CODE           
                                                               

CODE TUCK   (SP)+ D0 MOVE,   (SP) D1  MOVE,                    
            D0 (SP)  MOVE,   D1 -(SP) MOVE,   D0 -(SP) MOVE,   
            NEXT,   END-CODE                                   
                                                               

CODE DEPTH  ' S0 >BODY , A0 MOVE,   (A0) D0 MOVE,              
            SP D0 SUB,   2 # D0 ASR,    D0 -(SP) MOVE,         
            NEXT,   END-CODE                                   
                                                               
                                                               
( roll                                           18:41 03/15/90 )
                                                               

CODE ROLL   (SP)+ D0 MOVE,    2 # D0 ASL,                      
            0 d(SP, D0) A0 LEA,   (A0) D1 MOVE,                
            A0 A1 L. MOVEA,   4 # A0 ADDQ,                     
       1$:  -(A1) -(A0) MOVE,  4 # D0 SUBQ,   1$ BGT,          
            D1 (SP) MOVE,   NEXT,  END-CODE                    
                                                               

                                                               
( 2dup 2drop                                     22:41 05/01/90 )
                                                               
( 2DUP is needed by #S                                          )

CODE 2DUP   4 d(SP) -(SP) MOVE,  4 d(SP) -(SP) MOVE,           
            NEXT,  END-CODE                                    
                                                               

CODE 2DROP  8 # SP ADDQ,   NEXT,  END-CODE                     
                                                               

                                                               
( 2swap 2over 2rot                               18:51 03/15/90 )
DOUBLES? .IF                                                   
                                                               

CODE 2SWAP  (SP)+ M< D0-D3>M MOVEM,                            
            D1 -(SP) MOVE, D0 -(SP) MOVE,                      
            D3 -(SP) MOVE, D2 -(SP) MOVE,   NEXT,  END-CODE    
                                                               

CODE 2OVER  0C d(SP) -(SP) MOVE,   0C d(SP) -(SP) MOVE,        
            NEXT,  END-CODE                                    
                                                               

CODE 2ROT   (SP)+ M< D0-D3>M MOVEM,                            
            (SP)+ M< A0-A1>M MOVEM,                            
            M< D0-D3>M -(SP) MOVEM,                            
            M< A0-A1>M -(SP) MOVEM,   NEXT,  END-CODE          
                                                               
.THEN                                                          
( c@ @                                           13:35 04/30/90 )
                                                               

CODE C@     D0 CLR,   (SP) A0 MOVE,   (A0) D0 B. MOVE,         
            D0 (SP) MOVE,   NEXT,   END-CODE                   
                                                               
68020? .IF                                                     

CODE @      (SP)+ A0 MOVE,  (A0) -(SP) MOVE,   NEXT,  END-CODE 
.ELSE                                                          

CODE @      (SP)+ D0 L. MOVE,   D0 A0 L. MOVEA,   0 # D0 BTST,        
            1$ BNE,   (A0) -(SP) L. MOVE,   NEXT,                 
     1$:    4 # A0 L. ADDQ,        -(A0) -(SP) B. MOVE,        
            -(A0) -(SP) B. MOVE,   -(A0) -(SP) B. MOVE,        
            -(A0) -(SP) B. MOVE,        
            NEXT,  END-CODE                                    
.THEN                                                          

( c! !                                           13:34 04/30/90 )
                                                               

CODE C!     (SP)+ A0 MOVE,   (SP)+ D0 MOVE,   D0 (A0) B. MOVE, 
            NEXT,  END-CODE                                    
                                                               
68020? .IF                                                     

CODE !      (SP)+ A0 MOVE,  (SP)+ (A0) MOVE,  NEXT, END-CODE   
.ELSE                                                          

CODE !      (SP)+ D0 L. MOVE,   D0 A0 L. MOVEA,   0 # D0 BTST,        
            1$ BNE,   (SP)+ (A0) L. MOVE,   NEXT,                 
     1$:    (SP)+ (A0)+ B. MOVE,   (SP)+ (A0)+ B. MOVE,                                    
            (SP)+ (A0)+ B. MOVE,   (SP)+ (A0)+ B. MOVE,        
            NEXT,  END-CODE                                    
.THEN                                                          

( +!  ><                                         13:37 04/30/90 )
68020? .IF                                                     

CODE +!     (SP)+ A0 MOVE,  (SP)+ D0 MOVE,  D0 (A0) ADD,       
            NEXT,  END-CODE                                    
.ELSE                                                          

CODE +!     (SP)+ D0 L. MOVE,   D0 A0 L. MOVEA,   0 # D0 BTST,        
            1$ BNE,   (SP)+ D0  L. MOVE,   D0 (A0) L. ADD,   NEXT,    
     1$:    (SP)+ D0  L. MOVE,   4 # A0 L. ADDQ,   -(A0) -(SP) B. MOVE,
            -(A0) -(SP) B. MOVE, -(A0) -(SP) B. MOVE, -(A0) -(SP) B. MOVE,
            D0 (SP) L. ADD,                                       
            (SP)+ (A0)+ B. MOVE,   (SP)+ (A0)+ B. MOVE,   
            (SP)+ (A0)+ B. MOVE,   
            (SP)+ (A0)+ B. MOVE,   NEXT,  END-CODE             
.THEN                                                          
                                                               

CODE ><     (SP) D0 MOVE,   8 # D0 W. ROL,                     
            D0 (SP) MOVE,   NEXT,  END-CODE                    
( w@ w! uw@ w><                                  15:49 04/30/90 )
68020? .IF                                                     

CODE W@     (SP) A0 MOVE,   (A0) D0 W. MOVE,    D0 EXT,        
            D0 (SP) MOVE,   NEXT,     END-CODE                 
                                                               

CODE UW@    D0 CLR,   (SP) A0 MOVE,   (A0) D0 W. MOVE,         
            D0 (SP) MOVE,   NEXT,   END-CODE                   
                                                               

CODE W!     (SP)+ A0 MOVE,   (SP)+ D0 MOVE,   D0 (A0) W. MOVE, 
            NEXT,  END-CODE                                    
                                                               
.THEN                                                          
                                                               

CODE W><    (SP) D0 MOVE,   D0 SWAP,                           
            D0 (SP) MOVE,   NEXT,  END-CODE                    
                                                               
( w@ uw@                                         15:48 04/30/90 )
68020? NOT .IF                                                 
                                                               

CODE W@     (SP) D0 MOVE,   D0 A0 MOVE,   0 # D0 BTST,  1$ BNE,
            (A0) D0 W. MOVE,    2$ BRA,                        
     1$:    (A0)+ D0 B. MOVE,   8 # D0 ROL,  (A0) D0 B. MOVE,  
     2$:    D0 EXT,  D0 (SP) MOVE,   NEXT,  END-CODE           
                                                               

CODE UW@    (SP) D0 MOVE,   D0 A0 MOVE,   0 # D0 BTST,  1$ BNE,
            D0 CLR,  (A0) D0 W. MOVE,    2$ BRA,               
     1$:    D0 CLR,  (A0)+ D0 B. MOVE,                         
            8 # D0 ROL,  (A0) D0 B. MOVE,                      
     2$:    D0 (SP) MOVE,   NEXT,  END-CODE                    
                                                               
.THEN                                                          
                                                               
( w!                                             15:49 04/30/90 )
                                                               
68020? NOT .IF                                                 
                                                               

CODE W!     (SP)+ D0 MOVE,   D0 A0 MOVE,   0 # D0 BTST,  1$ BNE,
            (SP)+ D0 MOVE,   D0 (A0) W. MOVE,  NEXT,           
     1$:    (SP)+ D0 MOVE,   8 # D0 ROR,  D0 (A0)+ B. MOVE,    
            8 # D0 ROL,      D0 (A0) B. MOVE,                  
            NEXT,  END-CODE                                    
                                                               
.THEN                                                          


( 2@ 2!                                          20:08 03/15/90 )
                                                               
DOUBLES? .IF                                                   
                                                               

CODE 2@     (SP)+ A0 MOVE,   4 d(A0) -(SP) MOVE,               
            (A0) -(SP) MOVE,   NEXT,  END-CODE                 
                                                               

CODE 2!     (SP)+ A0 MOVE,   (SP)+ (A0) MOVE,                  
            (SP)+ 4 d(A0) MOVE,   NEXT,  END-CODE              
                                                               
.THEN                                                          


( on off                                         13:34 04/30/90 )
68020? .IF                                                     

CODE ON     (SP)+ A0 MOVE,   -1 # (A0) MOVE,   NEXT, END-CODE  
                                                               

CODE OFF    (SP)+ A0 MOVE,    0 # (A0) MOVE,   NEXT, END-CODE  
.ELSE                                                          

CODE ON     (SP)+ D0 MOVE,   D0 A0 MOVE,   0 # D0 BTST,        
            1$ BNE,   -1 # (A0) MOVE,   NEXT,                  
     1$:    0FF # (A0)+ B. MOVE,   0FF # (A0)+ B. MOVE,      
            0FF # (A0)+ B. MOVE,      
            0FF # (A0)+ B. MOVE,   NEXT,  END-CODE             
                                                               

CODE OFF    (SP)+ D0 MOVE,   D0 A0 MOVE,   0 # D0 BTST,        
            1$ BNE,   0 # (A0) MOVE,   NEXT,                   
     1$:    0 # (A0)+ B. MOVE,   0 # (A0)+ B. MOVE,            
            0 # (A0)+ B. MOVE,            
            0 # (A0)+ B. MOVE,   NEXT,  END-CODE               
.THEN                                                          
( fill erase blank  -trailing                    22:44 05/01/90 )
                                                               

CODE FILL   (SP)+ D0 MOVE,                                     
  L: FILL1  (SP)+ D1 MOVE,   (SP)+ A0 MOVE,   2$ BRA,          
        1$: D0 (A0)+ B. MOVE,                                  
        2$: D1 1$ DBF,  NEXT,  END-CODE                        
                                                               

CODE ERASE  D0 B. CLR,         FILL1 BRA,   END-CODE           

CODE BLANK  20 # B. D0 MOVE,   FILL1 BRA,   END-CODE           
                                                               

CODE -TRAILING  (SP) D0 MOVE,        2$ BEQ,                   
            4 d(SP) A0 MOVE,        D0 A0 ADD,                 
    1$:     20 # -(A0) B. CMPI,     D0 1$ DBNE,                
            D0 (SP) MOVE,   (SP) TST,   2$ BPL,   (SP) CLR,    
    2$:     NEXT,  END-CODE                                    
                                                               
( cmove cmove>                                   22:44 05/01/90 )
( source_addr dest_addr #bytes -- )                             
                                                               

CODE CMOVE  (SP)+ D0 MOVE,   2$ BEQ,   1 # D0 SUBQ,            
            (SP)  A0 MOVE,   4 d(SP) A1 MOVE,                  
        1$: (A1)+ (A0)+ B. MOVE,    D0 1$ DBF,                 
        2$: 8 # SP ADDQ,            NEXT,  END-CODE            
                                                               

CODE CMOVE> (SP)+ D0 MOVE,   2$ BEQ,                           
            (SP)  A0 MOVE,   4 d(SP) A1 MOVE,                  
            D0 A0 ADDA,   D0 A1 ADDA,  1 # D0 SUBQ,            
        1$: -(A1) -(A0) B. MOVE,    D0 1$ DBF,                 
        2$: 8 # SP ADDQ,            NEXT,  END-CODE            
                                                               
                                                               
( shift                                          18:03 03/15/90 )
                                                               
( in 83-Std uncontrolled word set )                            
( 32b n --- 32b   n>0 left logical shift, n<0 right logical )  

CODE SHIFT  (SP)+ D0 MOVE,   1$ BLT,                           
            (SP)+ D1 MOVE,   D0 D1 LSL,   2$ BRA,              
        1$: D0 NEG,   (SP)+ D1 MOVE,   D0 D1 LSR,              
        2$: D1 -(SP) MOVE,       NEXT,  END-CODE               

                                                               

CODE NOT!      (SP)+ A0 MOVEA,     
               (A0) NOT,   NEXT,  END-CODE         

CODE OR!       (SP)+ A0 MOVE,  (SP)+ D0 MOVE,  
               D0 (A0) OR,     NEXT, END-CODE   

CODE AND!      (SP)+ A0 MOVE,  (SP)+ D0 MOVE,  
               D0 (A0) AND,     NEXT, END-CODE   

CODE XOR!      (SP)+ A0 MOVE,  (SP)+ D0 MOVE,  
               D0 (A0) EOR,     NEXT, END-CODE   

( VARIABLE LENGTH BIT FIELD OPERATORS, Use on word byte boundry )

( n, ADDRESS --- FLAG  )

CODE BITTEST		( Test bit n at address, return t/f )
	(SP)+ A0 MOVEA,
	(SP) D0 MOVE, 
	D0 D1 L. MOVE, 
	3 # D0 L. ASR,
	D1 NOT,
	7 # D1 L. ANDI, 
	(SP) L. CLR,  
	D1 0 d(A0, D0) BTST,	
	1$ BEQ, 
	1 # (SP) L. MOVE,		
	1$:	     NEXT, 
END-CODE                  


CODE BITSET	 	( Set bit n at address )
   (SP)+ A0 L. MOVEA,		
   (SP)+ D0 L. MOVE,  
   D0 D1 L. MOVE,			
   3 # D0 L. LSR,			
	D1 NOT,
   7 # D1 L. ANDI,		
   D1 0 d(A0, D0) BSET,	
   NEXT, 
END-CODE 

( n, ADDRESS ---   )

CODE BITCLR			( clear bit n at address )
   (SP)+ A0 L. MOVEA,		
   (SP)+ D0 L. MOVE,   
   D0 D1 L. MOVE,			
   3 # D0 L. LSR,			
	D1 NOT,
   7 # D1 L. ANDI,		
   D1 0 d(A0, D0) BCLR,	
   NEXT, 
END-CODE 

( execute perform exit                           17:07 04/27/90 )
                                                               

CODE EXIT       (RP)+ IP MOVE,   NEXT,  END-CODE               
                                                               

CODE EXECUTE    (SP)+ W MOVE,                                  
                (W)  A0 MOVE,   (A0) JMP,   END-CODE           
                                                               

CODE PERFORM    (SP)+ W MOVE,   (W) W MOVE,                    
                (W)  A0 MOVE,   (A0) JMP,   END-CODE           

                                                               
( device output                                  17:49 09/15/89 )
                                                               
( init-sio                                   RTE 12:00 06/30/89 )

( CODE for  Emerald display, 68681 )

BINARY
baudtbl CONSTANT BAUDRATETBL
L: baudtbl

( ACR BIT 7    CSRA )
01110000 C,	11001100 C, ( 0 = 38.4K BAUD )
11110000 C,	11001100 C,	( 1 = 19.2K BAUD )
01110000 C,	10111011 C,	( 2 =  9600 BAUD )
01110000 C,	10011001 C,	( 3 =  4800 BAUD )
01110000 C,	10001000 C,	( 4 =  2400 BAUD )
01110000 C,	01100110 C,	( 5 =  1200 BAUD )
01110000 C,	01000100 C, ( 6 =   300 BAUD )

HEX
EVEN

30000 CONSTANT SWITCH					( DIP SWITCH ADDRESS )

( SWITCH SETUP CODE, SETS BAUD RATE BITS/CHAR OTHER STUFF )

: SETBAUD ( BAUD <- tos )
	7 AND DUP ( COMPLEMENT AND MASK )  
  	2* BAUDRATETBL + DUP 
  	C@ 50004 C!
  	1+ C@ 50001 C!
;

: SETDSW	( SET MODES FROM DIP SWITCH )
	0D0 50002 C!		( TURN ON SIO )
	SWITCH C@ NOT 
	DUP 010 50002 C!   ( reset mr1 pointer )
	8 AND IF
   	006 50000 C!   ( mode 1, no rst, irqrx, char, Odd Par, 7 bits  )  
   ELSE
		013 50000 C!   ( mode 1, no rst, irqrx, char, No Par, 8 bits  )
	THEN
   	007 50000 C!   ( no rts / cts, 1.5 stop bits ) 
	SETBAUD
	HEAD @ TAIL !	( RESET BUFFER )
;

siotbl CONSTANT SIOINITTBL

L: siotbl  
			02A C, 2  C,    ( reset receiver )
			03A C, 2  C,    ( reset transmitter )
			004 C, D  C,    ( all outputs, timer output on 3 )
			015 C, 2  C,    ( tx / rx enabled ) 
			02A C, A  C,    ( reset receiver )
			03A C, A  C,    ( reset transmitter )
			010 C, A  C,    ( reset mr1 pointer )
			013 C, 8  C,    ( mode 1, no rst, irqrx, n, 8 , 1 )
			007 C, 8  C,    ( no rts / cts, 1 stop bit, auto echo test ) 
			0BB C, 9  C,    ( switch select tx / rx speed ) 
			015 C, A  C,    ( tx / rx enabled ) 
			0FF C, F  C,    ( set all outputs for off )
			01D C, C  C,    ( setup the interrupt vector for timer )
			040 C, 2  C, 	( reset port 1 error status )
			040 C, A  C, 	( reset port 2 error status )
			0 C,

			( Port 1 and timer initialization )
: INIT-SIO
   SIOINITTBL
	BEGIN
		DUP C@ 0>
	WHILE
		DUP C@ OVER 1+ C@ 50000 + C!
		2+
	REPEAT DROP
;

: INIT-QUEUE	( init fifos for serial input stream )
			INSTOPPED OFF	( setup the I/O buffer )
			OUTSTOPPED OFF
			AUXINSTOPPED OFF	( setup the I/O buffer, auxilary )
			AUXOUTSTOPPED OFF
			BREAKFLAG OFF
			AUXBREAKFLAG OFF
			^QUEBUF QUEBUF !
			^AUXBUF AUXBUF !
			0 HEAD !
			0 TAIL !
			0 AUXHEAD !
			0 AUXTAIL !
;

( emit type cr                               RTE 12:00 06/30/89)

( standard FORTH output primitives )                            

: emit
				OUTSTOPPED @ 0< IF
					BEGIN 
						PAUSE 
						OUTSTOPPED @ 0< NOT 
					UNTIL
				THEN
				putcom
;


CODE putcom  
                50000 # A0 L. MOVEA, ( get address of port)  
        1$:     1 d(A0) D0 B. MOVE, 04 # D0 ANDI, 1$ BEQ,        
                (SP)+ D0 MOVE, D0 3 d(A0) B. MOVE,              
                NEXT, END-CODE

: EMIT         
				UEMIT PERFORM 1 OUT +! 
;


( addr len --- )                                               
: TYPE          0 ?DO  COUNT EMIT LOOP DROP ;                   
                                                               
( --- )                                                        
: CR        CRET EMIT LF EMIT  OUT OFF ;                        
                                                               
: PUTAUX        AUXOUTSTOPPED @ 0< IF
					BEGIN 
						 PAUSE 
						AUXOUTSTOPPED @ 0< NOT 
					UNTIL
				THEN
				putaux ;


CODE putaux    50008 # A0 L. MOVEA, ( get address of port)  
        1$:    1 d(A0) D0 B. MOVE, 08 # D0 ANDI, 1$ BEQ,
               (SP)+ D0 MOVE, D0 3 d(A0) B. MOVE,              
               NEXT, END-CODE

( key ?terminal bye                          RTE 12:00 06/30/89)
( code for key and ?terminal must be replaced with hardware )   
( dependent code for final ROM'd application )                  

: ?terminal  
              BREAKFLAG @ ( check break status )
			   BREAKFLAG OFF ( turn off the break flag )
			   HEAD OFF TAIL OFF ( RESET THE FIFOS )
;


: ?TERMINAL U?TERMINAL PERFORM ;

( key ?KEY ?terminal bye )

: ?KEY
		HEAD @ TAIL @ <> DUP NOT IF PAUSE THEN 
;

: key 
		rawkey	( get the RAW 8 bit character )
	    (	DUP CTRL-C = IF CR ." BREAK " CR ABORT THEN	)
;


CODE rawkey	( Get a character from the serial fifo )
L: keyretry	                ( retry point for swapout )
		HEAD # A1 L. MOVEA,		( get pointer to the fifo )		
		TAIL # A0 L. MOVEA,		( get pointer to the fifo )		
		(A1) D1 L. MOVE,		( get current head pointer )
		(A0) D0 L. MOVE,		( get the tail )
		D0 D1 L. CMP,			( if equal, nothing )
		getkch BNE,				( get the character )
       ACTIVETASK # A0 L. MOVEA, ( get activetask pointer )
       (A0) A0 L. MOVEA,       ( current process bid on serial input )
       COMINSIG # A1 L. MOVEA, ( tell interrupt handler to activate on int )
       2700 # SR MOVE,             ( Disable interrupts, CRITICAL CODE )
       A0 (A1) L. MOVE,        ( set signal for int handler )
       -2 # taskstate d(A0) L. MOVE, ( SET STATE FOR SLEEP, WAIT FOR INPUT )
       2000 # SR MOVE,             ( Enable interrupts )
       0 # TRAP,				( swap out )
       (A1) L. CLR,            ( RESET SIGNAL )
		keyretry BRA,			( try to get a character again )

L: getkch						( get the character )
		^QUEBUF # A1 L. MOVEA,	( get pointer to the fifo )		
		D2 L. CLR,				( clear high bits )
		0 d(A1, D0) D2 B. MOVE,	( get the character from the buffer )
		D2 -(SP) L. MOVE,		( push character to stack )
		1 # D0 L. ADDQ,			( increment )
		QUEBUFSIZE # D0 L. CMPI, ( check for wrap )
		nowrapque BNE,			( wrap queue if at end )
		D0 L. CLR,				( reset pointer )
L: nowrapque
		D0 (A0) L. MOVE,		( save count )
		INSTOPPED #	A0 L. MOVEA, ( get instopped flag )
		(A0) L. TST,			( check if stopped )
		nostopped BGE,			( not stopped OR raw mode, continue )
		D0 D1 L. SUB,			( difference ? )
		nokeycor BGE,			( have used space )
	    QUEBUFSIZE # L. D1 ADD,		( fix size )
L: nokeycor
		20 # D1 L. CMPI,	 	( # chars remaining < 20, restart )
		nostopped BGT,			( no, don't restart yet )
		(A0) L. CLR,			( reset instopped flag )
       50000 # A0 L. MOVEA, 	( get address of port)
       ENASEROUT W. BRA,       ( re-enable serial port )
L: nostopped NEXT,
END-CODE


CODE GETAUX	( Get a character from the serial fifo )
L: auxretry	( retry point for swapout )
		AUXHEAD # A1 L. MOVEA,		( get pointer to the fifo )		
		AUXTAIL # A0 L. MOVEA,		( get pointer to the fifo )		
		(A1) D1 L. MOVE,		( get current head pointer )
		(A0) D0 L. MOVE,		( get the tail )
		D0 D1 L. CMP,			( if equal, nothing )
		getach BNE,				( get the character )
       ACTIVETASK # A0 L. MOVEA, ( get activetask pointer )
       (A0) A0 L. MOVEA,       ( current process bid on serial input )
       AUXINSIG # A1 L. MOVEA, ( tell interrupt handler to active on int )
       2700 # SR MOVE,               ( Disable interrupts, CRITICAL CODE )
       A0 (A1) L. MOVE,       ( set signal for int handler )
       -2 # taskstate d(A0) L. MOVE, ( SET STATE FOR SLEEP, WAIT FOR INPUT )
       2000 # SR MOVE,        ( Enable interrupts )
		0 # TRAP,				( else, swap out )
       (A1) L. CLR,            ( RESET SIGNAL )
		auxretry BRA,			( try to get a character again )

L: getach						( get the character )
		^AUXBUF # A1 L. MOVEA,	( get pointer to the fifo )		
		D2 L. CLR,				( clear high bits )
		0 d(A1, D0) D2 B. MOVE,	( get the character from the buffer )
		D2 -(SP) L. MOVE,		( push character to stack )
		1 # D0 W. ADDQ,			( increment )
		AUXBUFSIZE # D0 W. CMPI, ( check for wrap )
		nowrapaux BNE,			( wrap queue if at end )
		D0 L. CLR,				( reset pointer )
L: nowrapaux
		D0 (A0) L. MOVE,		( save count )
		AUXINSTOPPED #	A0 L. MOVEA, ( get instopped flag )
		(A0) L. TST,			( check if stopped )
		noastopped BGE,			( not stopped, continue )
		D0 D1 L. SUB,			( difference ? )
		noacor BGE,				( have used space )
		AUXBUFSIZE # L. D1 ADD,		( fix size )
L: noacor
		8 # D1 L. CMPI,	 		( # chars remaining <= 8, restart )
		noastopped BGT,			( no, don't restart yet )
		(A0) L. CLR,			( reset instopped flag )
		50008 # A0 L. MOVEA, 	( get address of port)  
       ENASEROUT BRA,
L: noastopped NEXT,
END-CODE

PROC ENASEROUT
1$:  	1 d(A0) D0 B. MOVE,     ( check transmitter buffer for empty )
       04 # D0 B. ANDI,
       1$ BEQ,          ( try clear fifo on next character. )      
       CTRL-Q # D0 B. MOVE, 	( send a ctrl Q )
       D0 3 d(A0) B. MOVE,              
       NEXT,
END-PROC

: KEY   UKEY PERFORM ;
                                                               
( create                                         15:10 04/22/90 )
COMPILER? .IF                                                  
: CREATE    BL WORD FIND SWAP DROP                             
            IF   CR HERE COUNT TYPE  ."  is redefined "        
            THEN HERE DUP C@ 01F MIN   ( limit to 31 characters )
            2DUP SWAP C!                 ( store clamped length )
            1+ GAP                                    ( move DP )
            HERE 3 AND  ?DUP                ( alignment needed? )
            IF   4 SWAP - >R             ( calculate adjustment )
                 DUP DUP R@ + OVER C@ 1+ CMOVE>                
                 R@ +  R> ALLOT                                
            THEN DUP 080 TOGGLE                  ( set high bit )
            LATEST ,                  ( link to prev definition )
            DUP LAST ! CURRENT @ !       ( update LATEST & LAST )
            create , ;                 ( ROM runtime for CREATE )
.THEN                                                          
( structure of ROMable vocabulary entry          10:47 09/15/89 )
(                                                               )
(    CFA offset   length    contents                            )
(                                                               )
(     -[4+n+1]      1       count & flags byte  [NFA]           )
(     -[4+n]        n       ASCII name string                   )
(       -4          4       link field          [LFA]           )
(       0           4       code field address  [CFA]           )
(       4           2       dummy name field [81H 20H]          )
(       6           4       initial thread value                )
(       10          4       vocabulary chain [VOCLINK]          )
(       14          4       vocabulary number [1-based]         )
(       18          4       pointer to RAM storage for thread   )
(                                                               )
( The thread is the NFA of the highest def in this vocabulary.  )
( Initial thread values moved to RAM during COLD by SET-VOCS.   )

( vocabulary                                     11:10 10/20/89 )
COMPILER? .IF                                                  
                                                               
: VOCABULARY    CREATE                  ( header )             
            81 C, 20 C,                 ( phony name field )   
            0 ,                         ( seal this new voc )  
            HERE VOC-LINK @ DUP ,       ( chain to prev voc )  
            4+ @ 1+ ,                   ( vocabulary # )       
            VOC-LINK !                  ( pointer latest voc)  
            HERE 4+ ,  0 ,              ( RAM field for thread )
            vocab runtime ;                                    
                                                               
.THEN                                                          
                                                               
VOCABULARY FORTH IMMEDIATE                                     
                                                               
( : ;                                            11:04 10/20/89 )
COMPILER? .IF                                                  
                                                               
: :         ?EXEC !CSP                                         
            CURRENT @ CONTEXT !                                
            CREATE SMUDGE                                      
            nest runtime                                       
            ] ;                                                
                                                               
: ;         ?COMP ?CSP                                         
            COMPILE unnest                                     
            UNSMUDGE                                           
            [COMPILE] [  ;  IMMEDIATE                          
                                                               
.THEN                                                          
                                                               
( constant 2constant does> variable 2var         11:21 05/12/90 )
COMPILER? .IF                                                  
                                                               
: CONSTANT  CREATE  ,   const runtime ;                        
: VARIABLE  CREATE HERE 4+ , 0 ,  var runtime ;                
: DOES>     COMPILE ;code  0E8 C,  HERE 4 + does> - ,          
            EVEN ; IMMEDIATE                                   
.THEN                                                          
                                                               
DOUBLES? COMPILER? AND .IF                                     
                                                               
: 2CONSTANT CREATE  , ,  2const runtime ;                      
: 2VARIABLE CREATE HERE 4+ , 0 , 0 ,   var runtime ;           
                                                               
.THEN                                                          

( +origin , c, even align decimal hex            22:11 04/25/90 )
: ORIGIN+   WSIZE * ORIGIN + ;                                 
: ,         4 ALLOT HERE 4- ! ;                                
: W,        2 ALLOT HERE 2- W! ;                               
: C,        1 ALLOT HERE 1- C! ;                               
: HERE      DP @ ;                                             
: THERE     HERE ;                                             
: ALLOT     DP +! ;                                            
: GAP       ALLOT ;                                            
: EVEN      HERE 3 AND ?DUP                                    
            IF 4 SWAP - 0 DO 0 C, LOOP THEN ;                  
: ALIGN     DUP 3 AND ?DUP IF 4 SWAP - + THEN ;                
                                                               
: DECIMAL   0A BASE ! ;                                        
: HEX       10 BASE ! ;                                        
: BINARY    2 BASE ! ;                                        
                                                               
( n>link l>name                                  11:21 05/12/90 )
                                                               
COMPILER? .IF                                                  
                                                               
( nfa --- lfa )                                                
: N>LINK    COUNT 01F AND + ALIGN ;                            
                                                               
( lfa --- nfa )                                                
: L>NAME    1-                                                 
            BEGIN  DUP C@ 80 AND 0=   ( link-1 ->nfa )         
            WHILE  1-                                          
            REPEAT  ;                                          
                                                               
.THEN                                                          

( dictionary fields                              11:05 10/20/89 )
COMPILER? .IF                                                  
                                                               
( nfa --- cfa )                                                
: NAME>     N>LINK LINK> ;                                     
                                                               
( cfa --- nfa )                                                
: >NAME     >LINK  L>NAME ;                                    
                                                               
: >BODY     4+ ;                    ( cfa --- pfa )            
: >DATA     4+ @ ;                  ( cfa --- body of var )    
: BODY>     4- ;                    ( pfa --- cfa )            
: >LINK     4- ;                    ( cfa --- lfa )            
: LINK>     4+ ;                    ( lfa --- cfa )            
                                                               
.THEN                                                          
( .cpu .name .version                            22:48 05/01/90 )
L: VERSION$ 04 C,  RTE-REL ASCII 0 + C,   ASCII . C,           
            RTE-VER ASCII 0 + C,   RTE-REV ASCII 0 + C,        
                                                               


68020? .IF                                                     
: .CPU      ." 68020 " ;                                       
.ELSE 68332? .IF                                               
: .CPU      ." 68332 " ;                                       
.ELSE                                                          
: .CPU      ." 680x0 " ;                                       
.THEN .THEN                                                    
                                                               
: .NAME     DUP 1+ SWAP C@ 01F AND TYPE SPACE ;                
                                                               
: .VERSION  VERSION$ COUNT TYPE ;                              
                                                               
( #> <# hold sign # #s space spaces      14:46 09/14/89 )
                                                               
: #>        DROP DROP HLD @ PAD OVER - ;                       
: <#        PAD HLD ! ;                                        
: HOLD      -1 HLD +! HLD @ C! ;                               
: SIGN      0< IF ASCII - HOLD THEN ;                          
: #         BASE @ MU/MOD ROT >DIGIT HOLD ;                    
: #S        BEGIN # 2DUP OR 0= UNTIL ;                         
: SPACE     BL EMIT ;                                          
: SPACES    0 MAX 0 ?DO SPACE LOOP ;                           

                                                               
                                                               
( d.r d. . u. u.r                                14:47 09/14/89 )
                                                               
: D.R       >R DUP >R DABS <# #S R> SIGN #> R>                 
            OVER - SPACES TYPE ;                               
: D.        0 D.R SPACE ;                                      
: .         S>D D. ;                                           
: U.        0 D. ;                                             
: U.R       0 SWAP D.R ;                                       
: .R        >R S>D R> D.R ;                                    

                                                               
( error handling                             RTE 12:00 06/30/89)
: !CSP         SP@ CSP ! ;                                        
: ?COMP        STATE @ 0= ABORT" compilation only" ;              
: ?STACK       SP@ S0 @ SWAP U< ABORT" stack underflow" ;         
: ?EXEC        STATE @ ABORT" execution only" ;                   
: ?PAIRS       <> ABORT" incomplete structure" ;                  
: ?DECIMAL     BASE @ 0A <> ABORT" Base must be decimal" ;        
: ?CSP         SP@ CSP @ <> ABORT" definition not finished" ;     
: ?LIMIT       HERE LIMIT 200 - U> ABORT" dictionary full" ;      
: ?UNDEF       ABORT" is undefined" ;                             
: ?DEPTH       DEPTH 1- SWAP < ABORT" Empty stack" ;              
: ?UNDEFINED   ABORT" undef" ;                          

: 0DIVIDE		 DIV0VECT PERFORM EXITTRAP ;      
: CHKERR		 CHKVECT PERFORM EXITTRAP ;
: TRAPVERR		 OVTRAPVECT PERFORM EXITTRAP ;
: ?EXCPT        SHOWREGS -1 ABORT" 68k Exception" ;                   
: ADRERR        SHOWREGS -1 ABORT" Address error" ;                      
: BUSERR        SHOWREGS -1 ABORT" Bus Error" ;                         
: ILLERR        SHOWREGS -1 ABORT" Illegal instruction" ;               
: SPURERR       SHOWREGS -1 ABORT" Spurious interrupt" ;                         
: UNINIT        SHOWREGS -1 ABORT" Uninitialized int vector" ;                         
: 0DIVDEFAULT   SHOWREGS -1 ABORT" Division by 0" ;          
: CHKDEFAULT    SHOWREGS -1 ABORT" Check Fault" ;          
: TRAPVDEFAULT  SHOWREGS -1 ABORT" OverFlow Trap" ;          


CODE EXITTRAP	( return from exception )
				(SP)+ M< A0-A7/D0-D7 >M L. MOVEM,                  
                RTE, 
END-CODE

: DB.	0 <# # # # #> TYPE ;
: DF.	0 <# # # # # # # # # #> TYPE ;
: BWF.  BASE @ >R BINARY
		0 <# # # # # # # # # # # # # # # # # #> TYPE 
		R> BASE !
;

( misc logic and math                            14:11 05/01/90 )
                                                               
: <>        = NOT ;                                            
: <=        > NOT ;                                            
: >=        < NOT ;                                            
                                                               
( n1 n2 --- rem )                                              
: MOD       /MOD DROP ;                                        
                                                               
( n1 n2 n3 --- rem quot )                                      
: */MOD     >R M* R> M/MOD ;                                   
                                                               
( n1 n2 n3 --- n1*n2/n3 )                                      
: */        */MOD SWAP DROP ;                                  

( expect                                         15:46 04/28/88 )
: EXPECT  SPAN OFF  0                                          
          ?DO  KEY DUP 01B =               ( if escape cancel line )
               IF   DROP SPAN OFF ASCII \ EMIT CR KEY 
               THEN DUP 08 =               ( backspace? )
               IF   DROP SPAN @            ( yes,start of line? )
                    IF   -1 SPAN +! 08 EMIT 20 EMIT 08 EMIT    
                    ELSE 7 EMIT THEN R> 2- >R    ( decr count )
               ELSE DUP 0D =                      ( Car Ret? )
                    IF   DROP 20 EMIT LEAVE       ( xmit blank )
                    ELSE DUP EMIT                 ( echo char  )
                         OVER SPAN @ + C!         ( store char )
                         1 SPAN +!                ( bump count )
                    THEN                                       
               THEN                                            
          LOOP 0 SWAP SPAN @ + C! ;              ( store null )

( query find                                     11:27 05/12/90 )

COMPILER? .IF                                                  
                                                               
( --- )                                                        
: QUERY     TIB TIB_LEN  EXPECT  >IN OFF SPAN @ #TIB ! ;       
                                                               
( addr1 --- addr1 0 | cfa 1 | cfa -1 )                         
: FIND      >R -1                     ( push end of list flag )
            [ ' FORTH 12 + ] LITERAL @     ( search Forth 3rd )
            CURRENT @                   ( compilation voc 2nd )
            CONTEXT @                    ( search Context 1st )
            R> find DUP          ( cfa len_byte | addr1 false )
            IF    40 AND   IF  1  ELSE -1  THEN                
            THEN ;                                             
                                                               
.THEN                                                          

( word                                           15:27 04/22/90 )
COMPILER? .IF  -HEADERS                                        
( delimiter --- addr )                                         
: word     >R  #TIB @ TIB                       ( length addr )
           OVER >IN @ /STRING              ( max addr str_len )
           OVER SWAP R@ SKIP          ( max addr addr' str_len)
           OVER SWAP R> SCAN   ( max addr addr' addr'' str_len)
           DROP 2DUP SWAP -    ( max addr addr' addr'' tok_len)
           >R ROT - 1+                       ( max addr' incr )
           >IN @ + ROT MIN >IN !   ( clamp >IN if stream empty)
           R> HERE 2DUP C! 1+ SWAP CMOVE                       
           HERE DUP COUNT + BL SWAP C! ;       ( blank at end )
: ~WORD    NO_SKIP ON  word  NO_SKIP OFF ;                     
HEADERS                                                        
: WORD     word  ;                                             
.THEN                                                          
( compile or interpret one token                 11:05 10/20/89 )
COMPILER? .IF  -HEADERS                                        
                                                               
( ^str --- ;  process one token, compilation state )           
: COMPILER      FIND ?DUP                                      
                IF   0<  IF  ,  ELSE EXECUTE  THEN             
                ELSE NUMBER? NUMBER,                           
                THEN ?LIMIT ;                                  
                                                               
( ^str --- ;  process one token, interpreting state )          
: INTERPRETER   FIND                                           
                IF   EXECUTE                                   
                ELSE NUMBER? /NUMBER                           
                THEN ?STACK ;                                  
HEADERS .THEN                                                  
                                                               
( interpret [ ]                                  17:52 04/27/90 )
COMPILER? .IF                                                  
                                                               
THERE LABEL 'INT   4 ALLOT                                     
                                                               
: INTERPRET BEGIN   BL WORD  DUP C@ 0=                         
                    IF   DROP EXIT                             
                    THEN 'INT PERFORM                          
            AGAIN ;                                            
                                                               
: [         STATE OFF  ['] INTERPRETER  'INT ! ; IMMEDIATE     
                                                               
: ]         STATE ON   ['] COMPILER     'INT ! ;               
                                                               
.THEN                                                          
                                                               
( latest smudge unsmudge immediate               11:12 10/20/89 )
COMPILER? .IF                                                  
                                                               
: LATEST    CURRENT @ @ ;                                      
                                                               
: SMUDGE    LAST @  DUP  C@  020 OR   SWAP C! ;                
: UNSMUDGE  LAST @  DUP  C@  0DF AND  SWAP C! ;                
: IMMEDIATE LAST @  DUP  C@  040 OR   SWAP C! ;                
                                                               
: DEFINITIONS CONTEXT @ CURRENT ! ;                            
                                                               
: COMPILE   R> DUP 4+ >R @ ,  ;                                
                                                               
: [COMPILE] ?COMP BL WORD FIND 0= ?UNDEF , ; IMMEDIATE         
                                                               
.THEN                                                          
( abort" ."                                 11:06 10/20/89 )
COMPILER? .IF                                                  
                                                               
: .(        29 ~WORD COUNT TYPE ; IMMEDIATE                    
                                                               
: (         29 ~WORD DROP ; IMMEDIATE                          
                                                               
: ABORT"    ?COMP  [COMPILE] " COMPILE abortq ; IMMEDIATE      
                                                               
: ."        ?COMP  [COMPILE] "  COMPILE dotq ;   IMMEDIATE     
                                                               
: '         BL WORD FIND 0= ?UNDEF ;                           
                                                               
: [']       ?COMP  '  [COMPILE] LITERAL ; IMMEDIATE            
                                                               
.THEN                                                          
( ASCII "                                        11:06 10/20/89 )
COMPILER? .IF                                                  
                                                               
: ASCII     BL WORD 1+ C@   STATE @                            
            IF   [COMPILE] LITERAL   THEN ; IMMEDIATE          
                                                               
: "         STATE @                                            
            IF      COMPILE litq                               
                    ASCII " ~WORD C@ 1+ ALLOT EVEN             
            ELSE    ASCII " ~WORD                              
                    DUP C@ 1+ ^STR SWAP CMOVE  ^STR            
            THEN ;  IMMEDIATE                                  
                                                               
.THEN                                                          

( do ?do loop +loop                              11:22 05/12/90 )
COMPILER? .IF                                                  
: DO        ?COMP COMPILE do  HERE                             
            0 ,  ( for exit addr )   3 ; IMMEDIATE             
                                                               
: ?DO       ?COMP COMPILE ?do  HERE                            
            0 ,  ( for exit addr )   3 ; IMMEDIATE             
                                                               
: LOOP      ?COMP 3 ?PAIRS  COMPILE loop                       
            DUP 4+ HERE - ,               ( compile loop target )
            HERE SWAP ! ; IMMEDIATE        ( compile exit addr  )
                                                               
: +LOOP     ?COMP 3 ?PAIRS  COMPILE +loop                      
            DUP 4+ HERE - ,               ( compile loop target )
            HERE SWAP ! ; IMMEDIATE        ( compile exit addr )
 .THEN                                                         
( leave if else then                             11:06 10/20/89 )
COMPILER? .IF                                                  
                                                               
: LEAVE     ?COMP COMPILE leave ; IMMEDIATE                    
                                                               
: IF        ?COMP COMPILE 0branch HERE 0 , 2 ; IMMEDIATE       
                                                               
: THEN      ?COMP 2 ?PAIRS HERE OVER - SWAP ! ; IMMEDIATE      
                                                               
: ELSE      ?COMP 2 ?PAIRS COMPILE branch HERE 0 ,             
            SWAP 2 [COMPILE] THEN 2 ; IMMEDIATE                
                                                               
.THEN                                                          

                                                               
( begin until while again repeat                 11:06 10/20/89 )
COMPILER? .IF                                                  
: BEGIN     ?COMP HERE 1 ; IMMEDIATE                           
                                                               
: UNTIL     ?COMP 1 ?PAIRS COMPILE 0branch                     
            HERE - , ;  IMMEDIATE                              
                                                               
: WHILE     ?COMP [COMPILE] IF 4+ ; IMMEDIATE                  
                                                               
: AGAIN     ?COMP 1 ?PAIRS COMPILE branch                      
            HERE - , ; IMMEDIATE                               
                                                               
: REPEAT    ?COMP >R >R [COMPILE] AGAIN R> R> 4-               
            [COMPILE] THEN  ; IMMEDIATE                        
.THEN                                                          
                                                               
( convert literal dliteral                       11:07 10/20/89 )
COMPILER? .IF                                                  
                                                               
( n --- )                                                      
: LITERAL   ?COMP COMPILE lit , ; IMMEDIATE                    
                                                               
( d --- )                                                      
: DLITERAL  ?COMP COMPILE dlit SWAP , , ; IMMEDIATE            
                                                               
( d1 ^string1 --- d2 ^string2 )                                
: CONVERT   BEGIN   1+ DUP >R C@ BASE @ DIGIT>                 
            WHILE   SWAP BASE @ UM*                            
                    DROP ROT BASE @ UM* D+ R>                  
            REPEAT  R> ;                                       
.THEN                                                          
( number?                                        11:07 10/20/89 )
COMPILER? .IF -HEADERS                                         
                                                               
( ^str --- d flag )                                            
: inumber?  DPL ON                           ( default to single )
            0 0 ROT DUP 1+ C@                  ( --- d addr char )
            ASCII -  =                           ( sign present )
            ABS  DUP >R  +                ( if sign skip over it )
            CONVERT                           ( convert 1st part )
            DUP C@  ASCII .  =                ( decimal present )
            IF    DUP >R CONVERT              ( convert 2nd part )
                  DUP  R> - 1-  DPL !         ( store dec place )
            THEN  R>                                  ( get sign )
            IF    >R DNEGATE R>                   ( and apply it )
            THEN  C@ DUP BL = SWAP 0= OR ;            ( ret flag )
HEADERS .THEN                                                  
( number, /number                                11:07 10/20/89 )
COMPILER? .IF  -HEADERS                                        
                                                               
: inumber,  0= ?UNDEF DPL @ 1+                                 
            IF        [COMPILE] DLITERAL                       
            ELSE DROP [COMPILE] LITERAL                        
            THEN  ;                                            
                                                               
: i/number  0= ?UNDEF DPL @ 1+ 0=                              
            IF   DROP                                          
            THEN ;                                             
                                                               
HEADERS .THEN                                                  

                                                               
( NUMBER? NUMBER, /NUMBER                        17:01 03/10/90 )
COMPILER? .IF -HEADERS                                         
VARIABLE vNUMBER?  VARIABLE vNUMBER,  VARIABLE v/NUMBER        

HEADERS                                                        
                                                               
: /NUMBER   v/NUMBER PERFORM ;                                 
: NUMBER,   vNUMBER, PERFORM ;                                 
: NUMBER?   vNUMBER? PERFORM ;                                 
                                                               
: INTEGER   ['] inumber? vNUMBER? !                            
            ['] i/number v/NUMBER !                            
            ['] inumber, vNUMBER, ! ;                          
.THEN                                                          
                                                               
( init-vocs                                      11:55 10/20/89 )
COMPILER? .IF -HEADERS                                         
                                                               
( --- ; initialize vocab pointers in RAM                        )
: SET-VOCS  VOC-LINK                                           
            BEGIN   @ DUP                                      
            WHILE   DUP  4 - @                                 
                    OVER 8 + @ !                               
            REPEAT  DROP ;                                     
                                                               
HEADERS .THEN                                              


CODE IDLE         ( IDLE - idle task )
   1$: 0 # TRAP, 1$ BRA,	( swap out, WAIT FOR NOTHING )
END-CODE                                 

( cold, 											RTE 12:00 06/30/89)

: COLD     
           INIT-SIO	( init the serial I/O hardware ) 
			INIT-QUEUE	( initialize serial input queues and flow control )
			SETDSW
           COMINSIG  OFF     ( PID for wait SERIAL IN, NO WAITING ) 
           AUXINSIG  OFF     ( PID for wait AUX SERIAL IN ) 
           INIT-DP @ DP !                 
			ROOT		 ( create root task )
           SP@ S0 !  RP@ R0 !                    
			HEX			( SET DEFAULT BASE )
			( patch I/O user vectors, swapped by multitasker )
			['] 0DIVDEFAULT DIV0VECT !	( setup exception vectors )  
			['] CHKDEFAULT CHKVECT !
			['] TRAPVDEFAULT OVTRAPVECT !
           INIT-FORTH @  ['] FORTH 12 + @  !                  
           INIT-VOC-LINK @ VOC-LINK !                       
           SET-VOCS  
           INIT-LAST @ LAST ! INTEGER                                
           >IN OFF  SPAN OFF  DPL OFF  OUT OFF NO_SKIP OFF 
			pad LOCALSIZE !    ( set up all other locals for full size )
           ['] IDLE BUILD-TCB SPAWN 
		    INITDISP  
           [COMPILE] [  [COMPILE] FORTH DEFINITIONS 
      	    MULTITASK    ( launch ! )
			SWITCH C@ NOT 80 AND IF 
				START-POTDISP 
			THEN   
           IDENT ( EXECUTE MONITOR )
;
                                                                
HEX 

( ident                   RTE 12:00 06/30/89)
: IDENT 
		  CR CR ." 68K  FORTH+ Potcomputer Display "  .VERSION ."  (ROM)"    
         CR ." Copyright 1990 RTE Inc."
         CR ." Ready!" CR
		  CR ABORT ; 

( Output control for forth programmers )

: >SCR   ( To the display character driver )
	['] PUTCH UEMIT !
;

: >WDO  ( To the ansi window manager )
	['] PUTC UEMIT !
;

: >BNUM
	['] PUTBNUM UEMIT !
;

: >COM
	['] emit UEMIT !
;

: >AUX
	['] PUTAUX UEMIT !
;

: >NULL
	['] DROP UEMIT !
;
                                                               
( abort                                          16:32 04/30/90 )
                                                               
: ABORT     S0 @ SP!     
            [ COMPILER? .IF ]                                  
            [COMPILE] [  [COMPILE] FORTH DEFINITIONS           
            [ .THEN ]  QUIT ;                                  

( quit                                           16:32 04/30/90 )
COMPILER? .IF                                                  
                                                               
: QUIT      >IN OFF   [COMPILE] [                              
            BEGIN   R0 @ RP!                                   
                   CR QUERY  
                   INTERPRET  ?STACK                 
                   STATE @ 0=                                  
                   IF   ." ok"  THEN                           
            AGAIN ;                                            
.ELSE                                                          
                                                               
: QUIT      BEGIN  R0 @ RP!  ( MAIN )                          
            AGAIN ;                                            
                                                               
.THEN                                                          
                                                               
( memory dump for debugging, 32-bit addresses    16:32 04/30/90 )
COMPILER? .IF  DECIMAL                                         
                                                               
( addr length --- )                                            
: DUMP      BASE @ >R HEX CR CR 9 SPACES  16 0                 
            DO   I 3 .R LOOP 2 SPACES ." 0123456789ABCDEF"     
            OVER + SWAP DUP 15 AND XOR                         
            DO   CR I 0 8 D.R SPACE  I 16 + I 2DUP             
                 DO    I C@ SPACE 0 <# # # #> TYPE             
                 LOOP  2 SPACES                                
                 DO    I C@ DUP 32 < OVER 126 > OR             
                       IF  DROP ASCII .  THEN  EMIT            
                 LOOP                                          
            16 +LOOP CR R> BASE ! ;                            
                                                               
HEX .THEN                                                      
( stack dump for debugging                       11:10 10/20/89 )
COMPILER? .IF  DECIMAL                                         
                                                               
( --- )                                                        
: .S        BASE @ >R DEPTH ?DUP                               
            IF    0 SWAP 1-                                    
                  DO   DEPTH I - 1- PICK                       
                       DUP CR DECIMAL 11 .R                    
                       HEX ."  (" 0 8 D.R ."  h)"              
                  -1 +LOOP                                     
            ELSE  CR ." <empty>"                               
            THEN  CR  R> BASE ! ;                              
                                                               
HEX .THEN                                                      

( forget for debugging                           11:10 10/20/89 )
COMPILER? .IF                                                  
: FORGET    ' >NAME CURRENT @ CONTEXT @ <>                     
            ABORT" declare vocabulary"                         
            >R VOC-LINK @                                      
            BEGIN R@ OVER U<               ( trim vocab chain )
            WHILE [COMPILE] FORTH DEFINITIONS                  
                  @ DUP VOC-LINK !                             
            REPEAT                                             
            BEGIN DUP 8 + @ @                                  
                  BEGIN  N>LINK @ DUP R@ U<                    
                  UNTIL  OVER 8 + @ !         ( update thread )
                  @ ?DUP 0=                                    
            UNTIL R> DP ! EVEN ;                               
.THEN                                                          
                                                               
( list dictionary words for debugging            11:10 10/20/89 )
COMPILER? .IF                                                  
: WORDS     BASE @ >R HEX CR CR CONTEXT @ @ ?DUP               
            IF   BEGIN DUP DUP                                 
                       0 <# # # # # # #> TYPE SPACE .NAME      
                       OUT @ 3C >                              
                       IF   CR                                 
                       ELSE OUT @ 14 MOD ?DUP                  
                            IF  14 SWAP - SPACES               
                            THEN                               
                       THEN N>LINK @ DUP 0= ?TERMINAL DUP      
                            IF  KEY DROP  THEN OR              
                 UNTIL DROP                                    
            ELSE ." Empty vocabulary"                          
            THEN CR CR R> BASE ! ;                             
.THEN          

( set bootup literals                            21:35 04/25/90 )
: NOOP ;                                                       
                                                               
SFP? .IF 
INCLUDE ROMFP.FTH      ( software floating pt )
.THEN  
INCLUDE TASKER.FTH     ( include the multitasking )
INCLUDE CHARSET.FTH	( character set for bitmapped display )
INCLUDE PATTERNS.FTH	( Line and area fill patterns )
INCLUDE GRAF512.FTH	( graphics utilities, drawing, scrolling, 512 )
INCLUDE POTVARS.FTH    ( Potcomputer variables )
INCLUDE TOUCHPAD.FTH	( touchpad handler )
INCLUDE DISPLAYS.FTH	( Displays for the pot computer )

FORTH DEFINITIONS HEX                                          
LATEST INIT-FORTH !    ( top word in dictionary )
LATEST INIT-LAST !     ( nfa highest word )
THERE  INIT-DP !       ( first available addr in RAM )

' FORTH 0A + INIT-VOC-LINK !                                   
