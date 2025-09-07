( TASKER.FTH                                 JPD 19:32 03/21/89)
(  multi-tasker support for PC/FORTH+ 3.2 )
( Written by J.D. Industrial Control Resources, 1989 )
( this tasker will support multiple concurrent tasks in the round-robin )
( style of context switch, The system saves and restores the context )
( of the task by intercepting the timer vector and fiddling with the )
( return address and status register on the system stack. )
( P.S. the tasker assumes the system is in supervisory mode, This isn't )
( how it should be. I.E. The system should be in user mode before the )
( TRAP, But USER system words would have to raise the priority to super )
( to allow for user mode task execution, P.P.S. It's a easy job )

( PAUSE is implemented by calling the context switch thru a TRAP vector )
( and swaps out the current task, a blocked I/O process is handled this way )

( This System supports I/O streams with the operators UKEY / UEMIT )
( and UABORT, that's STDIN, STDOUT and EXIT for you UNIX hackers out there )
( signals can be handled by SLEEPing the task, The parent task, or another )
( task can re-enable the task with WAKE. Sleeping tasks and timed tasks )
( are not swapped in until active. )
EVEN

HEX                                                             


( the registers are pushed on to the stack, stack pointer saved )
( on swap, the registers are mapped out thus )

( [A0-A7 / D0-D7] --> -[SP], This allows re-entrant code for assembly proc )

( this is the local variable table for each process. The system creates )
( a TCB - "task control block" when a task is spawned by & NAME )
( or when build-tcb is executed. )

( this set used for task swapping, contains I/O, Status and links )

(  0: A0: Task-link, a circular queue pointer, links to next task in queue )
(  4: A1: State    0< = sleeping, 0= = active, 0> = waiting n ticks,-- )
(  8: RP: Return stack pointer after swap out, regs are pushed here. )
( 0C: Base task, points to CFA of task in process )
( 10: UEMIT, output or pipe vector for this task ) 
( 14: UKEY, input or pipe input vector for this process )
( 18: U?TERMINAL, SIGNAL for this process, can be used as a semaphore )
( 1C: UABORT, ABORT vector for this process, normally KILL-TASK )

( points to TCB of current process )
VARIABLE ACTIVETASK 

( points to TCB of root process )
VARIABLE ROOTTASK 

( link to previous task, Used to de-allocate task )
VARIABLE LASTTASK 

( link to last  spawned task, Used for I/O re-direction )
VARIABLE LASTSPAWN 

( Current process re-entry thread )
VARIABLE PROCESS-NAME 

( Time in ticks from startup, 10 Ms resloution )
VARIABLE TICKS 4 ALLOT

( Pointer to stack area for tasks )
VARIABLE HEAP 


( returns address of local variable for this task )
( runtime for local variables )


FORTH

: TCB>LOCAL	( ACCESS SYMBOLIC LOCAL VARIABLES )
	ACTIVETASK @ - 
;

: LASTTASK>LOCAL	( GET LASTTASK SPAWNED LOCAL VARIABLE AREA )
	LASTTASK @ TCB>LOCAL
;
	

( general register set, Stack frame at swapout )

(  0: D0: General register <-- Top of stack )
(  4: D1: General register )
(  8: D2: General register )
(  C: D3: General register )
( 10: D4: General register )
( 14: D5: General register )
( 18: D6: Word pointer )
( 1C: D7: Offset register )
( 20: A0: General address register )
( 24: A1: General address register )
( 28: A2: General address register )
( 2C: A3: General address register )
( 30: A4: IP Current instruction pointer )
( 34: A5: BP Current base page pointer )
( 38: A6: SP Current stack pointer )
( 3C: CCR: Condition code register, for state restore <-- TOS at RTE, )
( 40: PC: Current return address on stack at interrupt time <-- BOS )



( Stack and local variable allocation sizes )
VARIABLE SPSIZE 
VARIABLE RPSIZE 
VARIABLE LOCALSIZE 

EVEN
CODE PAUSE       
	0 # TRAP,    ( generate a trap to the IRQ routine i.e. Swap )
NEXT, END-CODE ( we get to try it again later )

( utilities                                  JPD 16:07 03/22/89 )

: NEXTTASK  @ @ ;         ( task -- gets next tasklinks TaskControlBlock ) 
: ^NEXTTASK  @ ;          ( task -- gets current tasklink TCB )

: FINDTCBLINK     ( Nfa ->LAST, TBC-ADDR, OR -1, Returns TCB Address for named task )
	ACTIVETASK @ DUP @		( GET HEAD +1 OF PROCESS TABLE )
	BEGIN 
		DUP basetask + @  3 PICK <> 	( IF NAME <> NAME WERE LOOKING FOR )
		OVER ACTIVETASK @ <> 	( AND NOT END OF TASK LIST )
		AND
	WHILE
		SWAP DROP DUP @	 	  			( NEXT ADDRESS )
	REPEAT
		DUP basetask + @  3 PICK <> 	( IF NAME <> NAME WERE LOOKING FOR )
		IF 
		   -1 
		THEN
;


: FINDTCB  ( NfA ->LAST, TBC-ADDR, OR -1, Returns TCB Address for named task )
		FINDTCBLINK
		-ROT 2DROP ( FIX THE STACK )
;



DEBUG .IF 

: SHOWTASK ( ACTIVETASK <- TOS, ACTIVETASK-> TOS )
	>R R@ basetask + @ >NAME .NAME 0A OUT @ - SPACES
(  0: A0: Task-link, links to next task in queue )
	R@ DF. 3 SPACES
	R@ rpswap + @ DF. 
(  4: A1: State    0< = sleeping, 0= = active, 0> = waiting n ticks)
	3 SPACES
(  8: RP: Stack pointer after swap out )
	( Show I/O )
	R@ ukey + @ >NAME .NAME 2A OUT @ - SPACES
	R@ uemit + @ >NAME .NAME 33 OUT @ - SPACES
	R@ u?terminal + @ >NAME .NAME 3C OUT @ - SPACES
	R@ taskstate + @ 
   DUP -1 = IF ." SLEEP          " DROP	ELSE 
   DUP -2 = IF ." BLOCKED INPUT  " DROP	ELSE 
   DUP -3 = IF ." WAIT FOR SIGNAL" DROP	ELSE 
   DUP 0=   IF ." ACTIVE         " DROP    ELSE
	         U. ." WAITING        " 
   THEN THEN THEN THEN
	CR
	R>
;

: PS-HEAD
." PROCESS   PROCESS-ID   (RP)    STDIN     STDOUT       SIG    STATE  " CR
;

: & ' BUILD-TCB SPAWN ;		

: PS			( display process status )
	CR 
   PS-HEAD
	ACTIVETASK @ DUP 
	BEGIN
   SHOWTASK
( 0C: Base process, points to process running, for restart, enquiry )
   @ DUP ACTIVETASK @ =
	UNTIL
	2DROP 
;

: SHOWREGS ( Display registers after a trap instruction, simple diagnostics )
   HEX
   0 SETATTR ( SETUP FOR STANDARD CHARACTER SET )
   0 SETDISP 0 SETDRAW ( MAKE SURE WE CAN SEE IT )
   CR PS-HEAD
   ACTIVETASK @ SHOWTASK DROP  CR
   ."    D0=" DF.           (  0: D0: General register <-- Top of stack )
   ."         D1=" DF.      (  4: D1: General register )
   ."         D2=" DF.      (  8: D2: General register )
   ."         D3=" DF. CR   (  C: D3: General register )
   ."    D4=" DF.           ( 10: D4: General register )
   ."         D5=" DF.      ( 14: D5: General register )
   ."         D6=" DF.      ( 18: D6: Word pointer )
   ."         D7=" DF. CR   ( 1C: D7: Offset register )
   ."    A0=" DF.           ( 20: A0: General address register )
   ."         A1=" DF.      ( 24: A1: General address register )
   ."         A2=" DF.      ( 28: A2: General address register )
   ."         A3=" DF. CR   ( 2C: A3: General address register )
   ." IP/A4=" DF.           ( 30: A4: IP )
   ."       W/A5=" DF.      ( 34: A5: BP Current base page pointer )
   ."      SP/A6=" 8- DF.   ( 34: A6: SP Current stack pointer )
   ."      RP/A7=" DF. CR   ( RETURN POINTER )
;

( NAME ->LAST, TBC-ADDR, OR -1, Returns TCB Address for named task )
: TCB?     
   ' 		( get the process name )
	FINDTCB	( SEARCH FOR TASK )
	DUP 0< IF
		 DROP NOTFOUND
		THEN
;

: NOTFOUND
		>NAME .NAME  ." Not found" CR
;

: KILL	( NAME - kills first process with NAME )
   ' 		( get the process name )
	FINDTCBLINK	( SEARCH FOR TASK )
	DUP 0< IF
			3 NDROP NOTFOUND
		ELSE
			{{ @ SWAP ! }} 
			CR >NAME .NAME  ." killed " CR
		THEN
; 

.THEN  ( debug tools )

: TERMINATE ( tcb )
	ACTIVETASK @ DUP DUP @ ( GET HEAD +1 OF PROCESS TABLE )
	BEGIN
		3 PICK OVER <>		( IS THIS THE LINK )
	WHILE
	   SWAP DROP DUP @		( GET THE NEXT LINK )
	REPEAT
	{{ @ SWAP ! }} 2DROP	( SWAP IT OUT, DELINK )
;

: RESTART	( TCB <- TOS, RESTART A PROCESS )
	DUP TERMINATE
	ACTIVETASK @ LASTTASK !
	DUP r0 + @ DUP SETPROCSTACK  	( return pointer on swap )
   OVER rpswap + ! 
	SPAWN	
;


: PAB ( PAB - Process abort, if ROOT, restart else clobber )
   ROOTTASK @ ACTIVETASK @ = IF
   >COM QUIT ( RESTART CONSOLE PROCESS )
   ELSE ACTIVETASK @ TERMINATE THEN ( CLOBBER OFFENDING TASK )
;

( multitasker                                JPD 12:25 04/13/89 )

 ( USAGE IS LOCK WORD UNLOCK, USES STACK TO SAVE STATUE )

: LOCK	( LOCK TASK INTO CORE, STOPS SWAPPING, DOSN'T AFFECT INTERRUPTS )
	ACTIVETASK @ @ 			 ( GET POINTER TO NEXT TASK, SAVE STATUS )
	ACTIVETASK @ DUP {{ ! }} 	 ( LINK THIS TASK TO IT'S SELF )
;

: UNLOCK
	ACTIVETASK @ ! ( RELINK THE TASK )
;

: SLEEP         ( PID --- Suspend task, swap out immediately )    
	DUP 0< IF 	( Didn't find the task )
		DROP 
	ELSE 
		taskstate + ON 
	THEN
;               

: WAIT         ( TICKS PID --- defer PID task for TICKS, swap out )
	DUP 0< IF 	( Didn't find the task )
		2DROP 
	ELSE 
		taskstate + !                
	THEN
;               

: WAKE        ( PID ---, Wake up a task, swap current out immediately )
	DUP 0< IF 	( Didn't find the task )
		DROP 
	ELSE 
		taskstate + OFF 
	THEN
;              

: TIMER	  	( WAITS FOR N CLOCK TICKS, USES SWAPPING )
		ACTIVETASK @ WAIT PAUSE
;


( multitasker: KILL-TASK                   JPD 18:10 04/25/89 )
: KILL-TASK		( LEVEL : critical, ACTION : delink task from queue )
	{{ 	( shutdown swapper, disable interrupts )
		ACTIVETASK @ @ LASTTASK @ ! ( link lasttask to nexttask )
	}}   ( swapper on, swap the activetask out )
	PAUSE BEGIN AGAIN
;


( multitask, single, process-shell                 JPD 13:25 05/02/89 )

: MULTITASK    
            240 50006 W!       ( 200 Hz timer )
            6E 50005 C!        ( enable breaks, RxRDY, timer ints )
            5000E C@ DROP      ( start timer ) 
            2000 >SR           ( enable interrupts on this level )    
;

: SINGLE    22 50005 C! 
            5000F C@ DROP ;    ( stop timer )

( the process shell is not needed if the task is immortal. )

: PROCESS-SHELL	( encloses task, allows graceful exit on completion )
		RP@ RPSIZE @ + R0 @	< IF ( RESET STACKS, COLD START )
			SP@ S0 ! RP@ R0 !  ( RESET THE STACKS )
		ELSE
			S0 @ SP! R0 @ RP!	( WARM START / RESTART OF PROCESS )
		THEN
		ACTIVETASK @ basetask + ( get this tasks base word address pointer ) 
		PERFORM				( run the task in background ) 
		KILL-TASK
		( time to die... task removed from queue )
;

: ROOT		( build the root task. )
   TICKS OFF TICKS 4+ OFF ( RESET CLOCK )
    THERE ALIGN DUP DUP LASTSPAWN ! ,  0 ,    ( Active task and task status ) 
	( setup the return stack areas )
				RP@ ,
( 0C: Base process, points to process running, for restart, enquiry )
			['] QUIT , ( tag ident as task, make task block ... ) 
( 10: emit, output or pipe vector for this task ) 
            ['] emit ,
( 14: key, input or pipe input vector for this process )
            ['] key ,
( 18: ?terminal, SIGNAL for this process )
            ['] ?terminal ,
( 1C: ABORT vector for this process )
			['] uabortq ,
( allocate local variables )
			tcb-end ALLOT		( allocate system local variables )
	DUP LASTTASK ! DUP ACTIVETASK !	( set up the initial task links )
   ROOTTASK ! ( SAVE ROOT TASK FOR FATAL ABORT )
	SP@ RTSIZE - HEAP !	( initialize the heap pointer )
	HEAP @ RTSIZE 2* - LIMIT !	( Set limit )
	RTSIZE SPSIZE ! RTSIZE RPSIZE ! 	( setup scope )
;

: NULL ;

( build a TCB, SP and RP are sizes for the stacks, PROC is process CFA )
( BASE-ADDRESS is location of TCB, LOW address, allows for user memory mgmt )


( allocate local variables )
: ALLOCLOCAL ( allocate local variables )
       ACTIVETASK @ uemit + DUP LOCALSIZE @ + SWAP
           DO      ( copy current task variables to new task )
               I @ ,
           4 +LOOP 
;

: BUILD-TCB ( CFA <-- TOS build a task control block )
	EVEN ( Get the context area ) 
   HERE DUP DUP LASTSPAWN ! >R ,  0 ,    ( Active task and task status ) 
	( setup the return stack areas )
	HEAP @ RPSIZE @ 2* - DUP LIMIT ! 
   DUP DUP HEAP ! >R , ( return stack area )
   ( 0C: Base process, points to process running, for restart, enquiry )
   ,	               ( save processes name )
   ALLOCLOCAL
   R>
   SETPROCSTACK       ( SETUP PROCESS STACK )
   R>		    	   ( exit with TCB address )
;


: SETPROCSTACK        ( SETUP PROCESS STACK, COPY PARENT TO CHILD  )
>R
GETENV	( get current environment from system )
( order is D0 <- tos, bos -> A7 )
R@ ! 					(  0: D0: General register <-- Top of stack )
R@ 4+ ! 				(  4: D1: General register )
R@ 8+ !				(  8: D2: General register )
R@ 0C + !  			(  C: D3: General register )
R@ 10 + !				( 10: D4: General register )
R@ 14 + !				( 14: D5: General register )
DROP ['] PROCESS-SHELL 
R@ 18 + !				( 18: D6: Word pointer )
R@ 1C + !				( 1C: D7: Offset register )
R@ 20 + !				( 20: A0: General address register )
R@ 24 + !				( 24: A1: General address register )
R@ 28 + !				( 28: A2: General address register )
R@ 2C + ! 	    		( 2C: A3: General address register )
DROP ['] PROCESS-SHELL  >BODY 
R@ 30 + !				( 30: A4: IP )
R@ 34 + !				( 34: A5: BP Current base page pointer )
DROP R@ SPSIZE @ +	( Setup SP ) 
R@ 38 + !				( 34: A6: SP Current stack pointer )
DROP					( Disgard A7 )
2000					( Status register )
R@ tccr + W!			( 3C: CCR: , for state restore <-- TOS at RTE, )
NEXT2					( link to next )
R> tpc + !		    	( 3E: PC: stack at interrupt time <-- BOS )
;

: SPAWN ( TCB <- spawn the task in background )
	{{ LASTTASK @ @ OVER ! LASTTASK @ !  ( setup links to task )  }}
;

( multitasker:  interrupt routine            JPD 12:08 09/22/87)

ASSEMBLER                                                       

EVEN
CODE GETENV	( push environment variables on the stack )
                M< A0-A7/D0-D7 >M -(SP) MOVEM,  ( push context on stack )
				NEXT,
END-CODE

EVEN
CODE GETSTAT   ( push status word on stack )
               D0 L. CLR,
               CCR D0 W. MOVE,   ( GET CCR )
               D0 -(SP) L. MOVE, ( PUSH TO STACK )
				NEXT,
END-CODE

EVEN

PROC SIOIRQ
       	M< A0-A6/D0-D7 >M -(RP) L. MOVEM,  ( push context on stack )
       	050000 # A0 L. MOVEA,   ( get base address of SIO )
       	05 d(A0) D7 B. MOVE, 	( get the interrupt status register )
		 	D7 D6 B. MOVE,				( save status )
       	066 # D7 B. ANDI,    	( check for serial I/O )
       	swapper W. BEQ,         ( No characters, a swap signal )


( serial I/O handler code, sets status bits, buffers character )

L: sioirq      ( A0 contains the base address for the SIO ) 

			02 # D7  BTST, 				( check break bit int status )
			nobreak BEQ,
			BREAKFLAG # A1 L. MOVEA, 	( save break status )
			-1 # (A1) L. MOVE,
			50 # 02 d(A0) B. MOVE,		( clear out the break )
L: nobreak		
			01 # D7  BTST,				( Check serial input port #1 )
			sio2 W. BEQ,				( Go check serial port 2 )
			QUEBUF # A1 L. MOVEA, 		( queue base )
			HEAD # A2 L. MOVEA,
			TAIL # A3 L. MOVEA, 
           COMINSIG # A4 L. MOVEA,    ( activate TASK )
			INSTOPPED # A5 L. MOVEA, 	( input stopped )
			OUTSTOPPED # A6 L. MOVEA,
			QUEBUFSIZE # D4 L. MOVE,	( get queue buffer size )
L: sio2ent		
			(A1) A1 L. MOVEA,	  	( get queue base address )
			(A2) D2 L. MOVE, 		( get head pointer )
			(A3) D3 L. MOVE,		( get tail pointer )
			01 d(A0) D0 B. MOVE, 	( get status )
			03 d(A0) D1 B. MOVE, 	( get character from the sio input port )
			D1 0 d(A1, D2) B. MOVE, ( save the character in the buffer )
           (A4) L. TST,            ( check if process pending input )
           intmrmode BEQ,          ( == 0 , no pending input from any task )
           (A4) A4 L. MOVEA,       ( get pointer to process block )
           taskstate d(A4) L. TST, ( check if not in timer mode )
           intmrmode BGE,          ( in timer mode, don't activate )
           taskstate d(A4) L. CLR, ( set state for active )
L: intmrmode
           (A6) L. TST,
			noxon BGT, 				( if outstopped flag > 0 then raw mode )
			CTRL-S # D1 B. CMPI, 	( check for X off )
			noxoff BNE,         	( Not xoff )
			-1 # (A6) L. MOVE,		( set the stopped flag )
			sio2 BRA,
L: noxoff
			CTRL-Q # D1 B. CMPI, 	( check for X ON )
			noxon BNE,	        	( Not XON )
			(A6) L. CLR,			( reset the stopped flag )
         	sio2 BRA,
L: noxon	
			01 # D2 L. ADDQ,		( increment and wrap at byte boundry )
			D4 D2 L. CMP,			( check for wrap )
			nowrap BNE,				( No wrap )
			D2 L. CLR,				( wrap the pointer )
L: nowrap
			D2 (A2) L. MOVE,		( save the sio head pointer offset )
			(A5) L. TST,
			sio2 BNE,				( raw input or stopped )
			D3 D2 L. SUB,			( check head - tail )
			quesize BGE,			( HEAD > TAIL ??? )
			D4 D2 L. ADD,			( D2 = size + FREE = USED )
L: quesize
			D4 D5 L. MOVE,			( compute size )
			2 # D5 L. ASR,			( /4 )
			D5 D4 L. SUB,			( = 3/4 of total size )
			D4 D2 L. CMP,			( Is buffer 3/4 full ?? )
			sio2 BLT,				( Buffer isn't full yet )
L: sendxoff
			2 # 01 d(A0) BTST,		( check current sio status )
			sendxoff BEQ, 			( send a xoff if tx not busy )
	        CTRL-S # 3 d(A0) B. MOVE, ( send a ctrl S )
			-1 # (A5) L. MOVE,		( set the stopped flag )
L: sio2			

			( serial input port #2, setup the pointers )
			
           050008 # A0 L. MOVEA,   ( get base address of SIO )
			06 # D7  BTST, 				( check break bit int status )
			auxnobreak  BEQ,
			AUXBREAKFLAG # A1 L. MOVEA,	( save break status )
			-1 # (A1) L. MOVE,
			50 # 02 d(A0) B. MOVE,		( clear out the break )
L: auxnobreak	
           0 # 1 d(A0) BTST,	    	( check if character in buffer ? )
			sioexit BEQ,				( No character ?, exit )
			AUXBUF # A1 L. MOVEA, 		( queue base )
			AUXHEAD # A2 L. MOVEA,
			AUXTAIL # A3 L. MOVEA, 
           AUXINSIG # A4 L. MOVEA,    ( activate TASK )
			AUXINSTOPPED # A5 L. MOVEA, ( input stopped )
			AUXOUTSTOPPED # A6 L. MOVEA,
			AUXBUFSIZE # D4 L. MOVE,	( get aux queue buffer size )
			sio2ent W. BRA,				( Go check serial port 2 )
                
L: sioexit 		
			08 # D6 B. ANDI,    	( check for swap pending )     
			swapdone BEQ,			( serial all done, no swap, exit )

( we have a TIMER swap signal, lets swap out the current task )

L: swapper
			TICKS # A5 L. MOVEA, 	
			1 # (A5) L. ADDQ, 		    ( increment the HIGH tick counter )
           notickovflow BNE,           ( No wrap to 0 )
           1 # 4 d(A5) L. ADDQ,  	    ( increment the tick counter )
L: notickovflow

           05000F # A5 L. MOVEA, 		( reset the timer int )
           (A5) B. TST,		   		( reset the timer int )

           ACTIVETASK # A6 L. MOVEA,   ( get pointer to current task )
           (A6) A4 L. MOVEA,    		( get TCB address of current task )
           A4 A5 L. MOVEA,             ( save old address )

L: timerloop
           taskstate d(A4) L. TST, 	( check if a timer job )
           notimer BLE,                ( <=0, a active or sleeping job )
           1 # taskstate d(A4) L. SUBI, ( decrement wait timer count ) 
L: notimer 
           (A4) A4 L. MOVEA,   	    ( get next link address )
           A4 A5 L. CMPA,              ( DONE ? )
           timerloop BNE,              ( NOPE, LOOP UNTIL END OF TASK STRUC )

L: noticks								( entry for PAUSE )
                         
( at this point the system stack contains all registers and CCR / PC )

           RP rpswap d(A5) L. MOVE,    ( save return stack address )

( context for current process all swapped out )

( now we get the pointer to the next task in the control block )

( future inprovements - change from linked list to priority queue )
( this will allow priority chaining for realtime tasks )

L: getlink 
           A5 A4 L. MOVEA,             ( save the LASTTASK TCB address )	
           (A5) A5 L. MOVEA,   	    ( get next link address )
           taskstate d(A5) L. TST,     ( get the state of process )
           getlink BNE,        		( task is asleep OR waiting )

L: swapproc    ( swap the process pointed at by RP into system )
           A5 (A6) L. MOVE,    		( Save TCB of current task )
           LASTTASK # A6 L. MOVEA,
			A4 (A6) L. MOVE,   			( Save TCB of lasttask pointer ) 
               						( swap in the new task )
           rpswap d(A5) RP L. MOVEA, 	( get new context stack address )
L: swapdone	(RP)+ M< A0-A6/D0-D7 >M L. MOVEM, ( swap new one in )
           RTE,                		( Powie, start next task )

L: pause		( This is the entry for the suspend task routine )
		   	2700 # SR MOVE,			  			( Don't let timer swap clobber )
           M< A0-A6/D0-D7 >M -(RP) L. MOVEM,  ( push context on stack )
           ACTIVETASK # A6 L. MOVEA,   ( get pointer to current task )
           (A6) A5 L. MOVEA,    		( get TCB address of current task )
			noticks BRA,
END-PROC


( ENABLE IRQ                                 JPD 12:24 09/22/87)
                                                                
EVEN

CODE >SR ( sr mask --- )                                        
        (SP)+ D0 MOVE,                                          
        D0 SR MOVE,                                                 
        NEXT, END-CODE                                          

: {{    ( disable interrupts for all words inside the brackets )
    2700 >SR    ( set the status register I level 7 )
;

: }}    ( re-enable the interrupts )
    2000 >SR    ( set the status register to level 0 )
;

EVEN
HEX


