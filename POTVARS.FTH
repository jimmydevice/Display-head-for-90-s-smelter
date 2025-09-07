( Copyright 1990 RealTime Engineering Inc. all rights reserved )      
( POTCOMPUTER - ver 2.0 for pot computer display support )
( Global Potcomputer variables )
EVEN

HEX

0001   CONSTANT     ONMAN	        0010    CONSTANT     ONACDC	   ( pcflags bits )
0002   CONSTANT     OFFAUTO        0020    CONSTANT     AEMAN		
0004   CONSTANT     OFFCONTROL     0040    CONSTANT     PSDOAE		
0008   CONSTANT     ONAVC	        0080    CONSTANT     AETFAIL  	

0100	CONSTANT     ONTAP	        1000	CONSTANT     NODIAG		
0200	CONSTANT     FLASHTAP   	2000	CONSTANT     RING	
0400	CONSTANT     ONSET	        4000	CONSTANT     MHIV		
0800	CONSTANT     FLASHSET   	8000	CONSTANT     MLOV	

0001  	CONSTANT     LOVOLT	    	0010	CONSTANT     RSBEAM	   ( voltflags bits )   	
0002	CONSTANT     IFAULT	    	0020	CONSTANT     ONNOISE    	
0004	CONSTANT     LINEOUT    	0040	CONSTANT     LONOISE    	
0008	CONSTANT     NONVALID   	0080	CONSTANT     HINOISE    	

0100	CONSTANT     LONGNOISE  	1000	CONSTANT     RESLO	    	
0200	CONSTANT     XSNOISE    	2000	CONSTANT     RESHI	    	
0400	CONSTANT     ONSTABIL   	4000	CONSTANT     XSRAISE    	
0800	CONSTANT     MOTORTO    	8000	CONSTANT     XSLOWER    	

0001  	CONSTANT     ONFEED	    	0010	CONSTANT     LOSRCHFD    ( feedflags bits ) 	
0002	CONSTANT     NOMINALFD  	0020	CONSTANT     HISRCHFD   	
0004	CONSTANT     FASTFD	    	0040	CONSTANT     NILFD	    	
0008	CONSTANT     AEFD	        0080	CONSTANT     ACDHI	    	

0100	CONSTANT     ACDLO	    	1000	CONSTANT     ONSEARCH   	
0200	CONSTANT     LOAIR	    	2000	CONSTANT     SEARCHREQ  	
0400	CONSTANT     BEAMSTUCK  	4000	CONSTANT     SEARCHSTOP 	
0800	CONSTANT     LATCHFAIL  	8000	CONSTANT     AEPFD	    	

0001  	CONSTANT     ENAVC	        0010	CONSTANT     ENSTABIL   ( scflags bits )
0002	CONSTANT     ENACDC	    	0020	CONSTANT     ENSEARCH   	
0004	CONSTANT     ENFEED	    	0040	CONSTANT     FDS	    	
0008	CONSTANT     ENAEP	    	0080	CONSTANT     SFS	    	

0100	CONSTANT     ENTAP	    	1000	CONSTANT     BAKING	    	
0200	CONSTANT     ENANSET    	2000	CONSTANT     FIXNOMFD   	
0400	CONSTANT     ENBEAMRS   	4000	CONSTANT     ENHBC	 
0800	CONSTANT     POTOUT	    	8000	CONSTANT     FSR	     

0001  	CONSTANT     TOMAN          0010	CONSTANT     AMPFAULT  ( event1 for SC )
0002	CONSTANT     TOAUTO	    	0020	CONSTANT     AMPOK	    	
0004	CONSTANT     VOLTOFF    	0040	CONSTANT     LINEDOWN   	
0008	CONSTANT     VOLTOK	    	0080	CONSTANT     LINEOK	    	

0100	CONSTANT     MILD	    	1000	CONSTANT     SEVEREOK   	
0200	CONSTANT     MILDOK	    	2000	CONSTANT     STOPSEVERE 	
0400	CONSTANT     STOPMILD   	4000	CONSTANT     LONG	    	
0800	CONSTANT     SEVERE	    	8000	CONSTANT     LONGOK	    	


0001  	CONSTANT     STOPLONG   	0010	CONSTANT     PSDAE	 ( event2 for SC )
0002	CONSTANT     COLDBOOT   	0020	CONSTANT     ENDAE	    	
0004	CONSTANT     FEEDREQMAN 	0040	CONSTANT     TOTAP	    	
0008	CONSTANT     TOAE	    	0080	CONSTANT     ENDTAP	    	

0100	CONSTANT     STOPTAP    	1000	CONSTANT     KBSRCHREQ   	
0200	CONSTANT     TOSET	    	2000	CONSTANT     HOLDSRCH    	
0400	CONSTANT     ENDSET	    	4000	CONSTANT     CANNOTSRCH  	
0800	CONSTANT     STOPSET    	8000	CONSTANT     TOSEARCH    	

0001  	CONSTANT     ENDSEARCH   	0010	CONSTANT     SSTOTAP    ( event3 for SC )
0002	CONSTANT     SSTIME	     	0020	CONSTANT     SSTOSET     	
0004	CONSTANT     SSSEVERE    	0040	CONSTANT     SSNONVAL    	
0008	CONSTANT     SSTOMAN     	0080	CONSTANT     SSOFC	     	

0100	CONSTANT     STDIAG	    	1000	CONSTANT     LOAIRNOW    	
0200	CONSTANT     STABIL	    	2000	CONSTANT     LOAIROK     	
0400	CONSTANT     ENDSTABIL  	4000	CONSTANT     DIAGREQ     	
0800	CONSTANT     STOPSTABIL 	8000	CONSTANT     MRESET	     	

0001  	CONSTANT     BSTE	    	0010	CONSTANT     CONSECRS   ( event4 for SC )
0002	CONSTANT     BSDE	    	0020	CONSTANT     CONSECLW    	
0004	CONSTANT     OKBS	    	0040	CONSTANT     HIRES	     	
0008  	CONSTANT     HBRESTARG      0080	CONSTANT     LORES	     	

0100	CONSTANT     MANRAISE    	1000	CONSTANT     vacant1     	
0200	CONSTANT     MANLOWER    	2000	CONSTANT     vacant2     	
0400	CONSTANT     MANDUMP     	4000	CONSTANT     XSRAISES    	
0800	CONSTANT     MANBATH     	8000	CONSTANT     XSLOWERS    	

0001	CONSTANT     MANHIV	    	0010	CONSTANT     MANLOACD   	( event5 for SC )
0002	CONSTANT     MANLOV	    	0020	CONSTANT     MANHIACD    	
0004	CONSTANT     LOACD	    	0040	CONSTANT     vacant5     	
0008	CONSTANT     HIACD	    	0080	CONSTANT     vacant6     	

0100	CONSTANT     AESNOT	     	1000	CONSTANT     OFCAETF     	
0200	CONSTANT     AEP	    	2000	CONSTANT     OFCOK	     	
0400	CONSTANT     SSBATHADDN  	4000	CONSTANT     TOBEAMRS    	
0800	CONSTANT     SSOREUP     	8000	CONSTANT     ENDBEAMRS   	

0001	CONSTANT     STOPBEAMRS  	0010	CONSTANT     FAILATCH   	( event6 for SC )
0002	CONSTANT     OFCMOTOR    	0020	CONSTANT     OREUP	
0004	CONSTANT     MOTOROK     	
0008	CONSTANT     MOTORTOUT   	0080	CONSTANT     LOWORE	

0100	CONSTANT     HIORE	     	
0200	CONSTANT     SSDELTA     	
0400	CONSTANT     SSSTEPR     	
0800	CONSTANT     CRYADD	     	
1000	CONSTANT     ALF3ADD

( Leds flags - used to check against LAMP-FLAGS )

0001	CONSTANT  	OFFCTRLED   	0010 	CONSTANT  	BELLED	    
0002	CONSTANT  	MANUALED    	0020 	CONSTANT  	TAPLED	    
0004 	CONSTANT  	ONAELED     	0040 	CONSTANT  	ANODESETLED 	
0008 	CONSTANT  	SEARCHLED   	0080 	CONSTANT  	NOISELED    	


( DSP FLAGS FOR INTERNAL DIAGNOSTICS )

0001	CONSTANT  COMFAIL    ( unable to establish comms to potcomputer )
0002	CONSTANT  SCFAIL     ( unable to establish comms to SC computer )
0004	CONSTANT  REQFAIL    ( PC UNABLE TO SATISIFY REQUEST )


( THESE BITS ARE TESTED IN COMMS TO DETECT ALARM STATES )

( Feed-Flags - a true bit triggers a alarm message )

( ACD high, ACD low, Beam stuck, low air )  

ACDHI ACDLO + BEAMSTUCK + LOAIR + CONSTANT FEED-FLAG-ALARM-BITS

( PC-Flags, AET Failed, HI / LOW volts )
AETFAIL MHIV + MLOV + EQU PC-FLAG-ALARM-BITS

( Volt-Flags )
MOTORTO RESHI + RESLO + RSBEAM + XSLOWER + XSNOISE + XSRAISE + 
CONSTANT VOLT-FLAG-ALARM-BITS

EVEN

( This little goodie makes the POTVAR structure )

: POTVAR 
   CREATE EVEN THERE , 4 ALLOT ' , 
   22 WORD DROP ( find first "quoted string" )
   22 WORD C@ 1+ GAP  ( SETUP DESCRIPTION LABLE )
   22 WORD DROP ( find second "quoted string" )
   22 WORD C@ 1+ GAP  ( SETUP UNITS LABLE )
   DOES> @ ; ( returns variable location )


   ( THE FOLLOWING TABLES ARE ORDINAL, DON'T CHANGE THE ORDER !!!!! )

EVEN

( this map is 1 to 1 correspondence with the pot computer ramload )	
( Make Variable             Print Using     Description label   Units label )
(                                           123456789012345     123456 )

( PARAMS FLOATS - GROUP # 1  )	

THERE EQU potvar-tbl-start

THERE EQU params-int         
( 0 )  POTVAR SCFLAGS  		   ####      "SC Flags"          " "	
( 1 )  POTVAR LOWVOLTCOUNT 	   ####      "Low Volt Count"    " "	        
( 2 )  POTVAR IFAULTCOUNT 	       ####      "I Fault Count"     " "	        
( 3 )  POTVAR LINEOUTCOUNT 	   ####      "Line Out Count"    " "	        
( 4 )  POTVAR VALIDCOUNT 		   ####      "Valid Count"       " "	        
( 5 )  POTVAR AVCTIME 		       ####      "AVC Time"          "Sec."	        
( 6 )  POTVAR RAISEDELAY 		   ####      "Raise Delay"       "Sec."        
( 7 )  POTVAR LOWERDELAY 		   ####      "Lower Delay"       "Sec."        
( 8 )  POTVAR MAXRAISETIME  	   ####      "Max Raise Time"    "Sec."        
( 9 )  POTVAR CONSECRAISEDUR 	   ####      "Consec Raise T"    "Sec."        
( 10)  POTVAR CONSECLOWERDUR 	   ####      "Consec Lower T"    "Sec."        
( 11)  POTVAR MAXLOWERTIME 	   ####      "Max Lower Time"    "Sec."        
( 12)  POTVAR MINJACKTIME 		   ####      "Min Jack Time"     "Sec."        
( 13)  POTVAR JACKCALCDELAY 	   ####      "Jack Calc Dlay"    "Sec."        
( 14)  POTVAR SV1 				   ####      "SV 1"              " "       
( 15)  POTVAR SV2 				   ####      "SV 2"              " "       
( 16)  POTVAR ACDRAISEDELAY 	   ####      "ACD Raise Dlay"    "Sec."        
( 17)  POTVAR ACDLOWERDELAY 	   ####      "ACD Lower Dlay"    "Sec."        
( 18)  POTVAR MAXMANJACK 		   ####      "Max Man Jack"      "Sec."        
( 19)  POTVAR NOMFEEDTIME 		   ####      "Nom. Feed Time"    "Sec."        
( 20)  POTVAR NOMDUMPS 		   ####      "Nominal Dumps"     " "       
( 21)  POTVAR ALTFEEDTIME 		   ####      "Alt Feed Time"     "Sec."        
( 22)  POTVAR ALTFEEDDUMPS 	   ####      "Alt Feed Dumps"    " "       
( 23)  POTVAR ALTDUMPSMAX 		   ####      "Alt Dumps Max"     " "       
( 24)  POTVAR AEFEEDTIME 		   ####      "AE Feed Time"      "Sec."        
( 25)  POTVAR AEDUMPS 			   ####      "AE Dumps"          " "       
( 26)  POTVAR AEDUMPSMAX 		   ####      "AE Dumps Max"      " "       
( 27)  POTVAR AFRSEARCHTIME 	   ####      "ARF Search Time"   "Sec."        
( 28)  POTVAR AETDUMPSMAX 		   ####      "AET Dumps Max"     " "       
( 29)  POTVAR MAXHISRCHFEEDTIME   ####      "Max Hi S/F Time"   "Sec."        
( 30)  POTVAR AEPDISABLETIME 	   ####      "AEP Disabl Time"   "Sec."        
( 31)  POTVAR MAXLOSRCHFEEDTIME   ####      "Max Lo S/F Time"   "Sec."        
( 32)  POTVAR AIRTIME 			   ####      "Air Time"          "Sec."        
( 33)  POTVAR AIROFF 			   ####      "Air Off"           " "       
( 34)  POTVAR BRKCOUNT 		   ####      "Break Count"       " "       
( 35)  POTVAR BREAKTIME 		   ####      "Break Time"        "Sec."        
( 36)  POTVAR BREAKPAUSE 		   ####      "Break Pause"       "Sec."        
( 37)  POTVAR DUMPTIME 		   ####      "Dump Time"         "Sec."        
( 38)  POTVAR DUMPPAUSE 		   ####      "Dump Pause"        "Sec."        
( 39)  POTVAR FEEDCALCDELAY 	   ####      "Feed Calc Delay"   "Sec."        
( 40)  POTVAR AEHIVOLTCOUNT 	   ####      "AE High V. Cnt"    " "       
( 41)  POTVAR MANAETIME 		   ####      "Man AE Time"       "Sec."        
( 42)  POTVAR MAXAEPCOUNT 		   ####      "Max AEP Count"     " "       
( 43)  POTVAR AEPSEARCHTIME 	   ####      "AEP Search Time"   "Sec."        
( 44)  POTVAR NOISEWAITIME 	   ####      "Noise Wait Time"   "Sec."        
( 45)  POTVAR RANGETIME 		   ####      "Range Time"        "Sec."        
( 46)  POTVAR NOISETIME 		   ####      "Noise Time"        "Sec."        
( 47)  POTVAR NOISYCOUNT 		   ####      "Noisy Count"       " "       
( 48)  POTVAR QUIETCOUNT 		   ####      "Quiet Count"       " "       
( 49)  POTVAR LONGNOISETIME 	   ####      "Long Noise Time"   "Sec."        
( 50)  POTVAR SEARCHINITIME 	   ####      "Search Ini Time"   "Sec."        
( 51)  POTVAR GOODSEARCHTIME 	   ####      "Good Srch Time"    "Sec."        
( 52)  POTVAR MAXSEARCHTIME 	   ####      "Max Search Time"   "Sec."        
( 53)  POTVAR CANCSEARCHTIME 	   ####      "Cancl Srch Time"   "Sec."        
( 54)  POTVAR SV5 				   ####      "SV 5"              " "       
( 55)  POTVAR SRCHRAMPONTIME 	   ####      "Srch Rmp On T."    "Sec."        
( 56)  POTVAR SRCHHOLDTIME 	   ####      "Srch Hold Time"    "Sec."        
( 57)  POTVAR SRCHRAMPOFFTIME 	   ####      "Srch Rmp Off T."   "Sec."        
( 58)  POTVAR TAPPINGTIME 		   ####      "Tapping Time"      "Sec."        
( 59)  POTVAR TAPRAMPONTIME 	   ####      "Tap Rmp On Time"   "Sec."        
( 60)  POTVAR TAPHOLDTIME 		   ####      "Tap Hold Time"     "Sec."        
( 61)  POTVAR TAPRAMPOFFTIME 	   ####      "Tap Rmp Off T."    "Sec."        
( 62)  POTVAR TAPCALCDELAY 	   ####      "Tap Calc Delay"    "Sec."        
( 63)  POTVAR ANODESETTIME 	   ####      "Anode Set Time"    "Sec."        
( 64)  POTVAR SETRAMPONTIME 	   ####      "Set Ramp On T."    "Sec."        
( 65)  POTVAR SETHOLDTIME 		   ####      "Set Hold Time"     "Sec."        
( 66)  POTVAR SETRAMPOFFTIME 	   ####      "Set Rmp Off T."    "Sec."        
( 67)  POTVAR SETCALCDELAY 	   ####      "Set Calc Delay"    "Sec."        
( 68)  POTVAR BEAMRAISETIME 	   ####      "Beam Raise Time"   "Sec."        
( 69)  POTVAR BSCOUNTS 		   ####      "BS Counts"         " "        
( 70)  POTVAR BSBRKTIME 		   ####      "BS Break Time"     "Sec."        
( 71)  POTVAR BSWAITIME 		   ####      "BS Wait Time"      "Sec."        
( 72)  POTVAR TIMEFORBS 		   ####      "Time For BS"       " "        
( 73)  POTVAR BSTRIES 			   ####      "BS Tries"          " "        
( 74)  POTVAR ADDNCALCDELAY 	   ####      "Addns Calc Dly"    " "        
( 75)  POTVAR MANCALCDELAY 	   ####      "Man Calc Delay"    " "        
( 76)  POTVAR MANORECALCDELAY 	   ####      "ManOre Calc Dly"   " "        
( 77)  POTVAR ORINGCALCDELAY 	   ####      "Oreing Calc Dly"   " "        
( 78)  POTVAR F1TIME 			   ####      "F Time"            "Sec."        
( 79)  POTVAR F2TIME 			   ####      "F2 Time"           "Sec."        
( 80)  POTVAR F3TIME 			   ####      "F3 Time"           "Sec."        
( 81)  POTVAR S1TIME 			   ####      "S1 Time"           "Sec."        
( 82)  POTVAR S2TIME 			   ####      "S2 Time"           "Sec."        
( 83)  POTVAR S3TIME 			   ####      "S3 Time"           "Sec."        
( 84)  POTVAR OFCSEARCHTIME 	   ####      "Off Ctl Srch T."   "Sec."        
( 85)  POTVAR WAITAETIME 		   ####      "Wait AE Time"      "Sec."        
( 86)  POTVAR SAFETYPULSETIME 	   ####      "Safety Pulse T."   "Sec."        
( 87)  POTVAR AETWAIT0 		   ####      "AE Wait 0"         " "        
( 88)  POTVAR MAXXSHRS 		   ####      "Max X Shrs"        " "        
( 89)  POTVAR MAXBEAMBUZ 		   ####      "Max Beam Buzz"     "Cm."        
( 90)  POTVAR LOAEBEAMLIMIT 	   ####      "Low AE Beam Lim"   "Cm."        
( 91)  POTVAR HIAEBEAMLIMIT 	   ####      "Hi AE Beam Lim"    "Cm."        
( 92)  POTVAR LOAEWAIT 		   ####      "Low AE Wait"       "Sec."        
( 93)  POTVAR AEBEAMPAUSE		   ####      "AE Beam Pause"     "Sec."        
( 94)  POTVAR AEMONTIME 		   ####      "AE Mon Time"       "Sec."        
( 95)  POTVAR AETFAILTIME 		   ####      "AET Fail Time"     "Sec."        
( 96)  POTVAR TVCPERIOD 		   ####      "TVC Period"        "Sec."        
( 97)  POTVAR MAXBADSLOPES 	   ####      "Max Bad Slopes"    " "        
( 98)  POTVAR BADSLOPESCALCDELAY  ####      "BadSlp Calc Dly"   " "        
( 99)  POTVAR SWITCHONTIME        ####      "Switch On Delay"   " "        
( 100) POTVAR RICHDUMPS		   ####      "Rich Dumps"        " "        
( 101) POTVAR LEANDUMPS 		   ####      "Lean Dumps"        " "        
( 102) POTVAR TIMESTEADY 		   ####      "Time Steady"       "Sec."        
( 103) POTVAR MAXADJTIME 		   ####      "Max Adj Time"      "Sec."        
( 104) POTVAR SETSEARCHTIME 	   ####      "Set Search Time"   "Sec."        
( 105) POTVAR MAXTIMEONMAN 	   ####      "Max Time On Man"   "Sec."        
( 106) POTVAR MAXTIMENOCOMMS 	   ####      "Max T. On Coms"    "Sec."        
( 107) POTVAR SPARES[0] 		   ####      "SPARES[0]"         " "        
( 108) POTVAR SPARES[1] 		   ####      "SPARES[1]"         " "        
( 109)	POTVAR SPARES[2] 		   ####      "SPARES[2]"         " "        
( 110)	POTVAR SPARES[3] 		   ####      "SPARES[3]"         " "        
( 111)	POTVAR SPARES[4] 		   ####      "SPARES[4]"         " "        
( 112)	POTVAR SPARES[5] 		   ####      "SPARES[5]"         " "        
( 113)	POTVAR LZERO 		       ####      "LZERO"             " "        
( 114)	POTVAR ANODE-ROTA 		   ####      "Anode Rota"        " "        
( 115)	POTVAR N-SET 		       ####      "# Anodes Set"      " "        
( 116) POTVAR N-ANODES 		   ####      "Number Anodes"     " "        
( 117) POTVAR T-PRE 		       ####      "Temp Preheat"      "C."        
( 118) POTVAR RMEAN-PERIOD 	   ####      "R Mean Period"     "Sec. "        
( 119) POTVAR IMEAN-PERIOD 	   ####      "I Mean Period"     "Sec. "        
( 120) POTVAR MIN-SET-FREQ        ####      "Min Set Freq"      " "        
THERE params-int - 4/ EQU params-int-size        


( PARAMS FLOATS - GROUP # 1  )	
                               
THERE EQU params-float         
                                           ( 123456789012345)
( 0 )  POTVAR MEGAMPFACTOR 	   ###.##    "Mega Amp Factor"   "SF"        
( 1 )  POTVAR VOLTDELAY 		   ###.##    "Volt Delay"        "Sec."        
( 2 )  POTVAR LOVOLTLIMIT 		   ###.##    "Low Volt Limit"    "V."        
( 3 )  POTVAR LOAMPLIMIT 		   ###.##    "Low Amp Limit"     "kA."        
( 4 )  POTVAR HIAMPLIMIT 		   ###.##    "High Amp limit"    "kA."        
( 5 )  POTVAR DUMPWEIGHT 		   ###.##    "Dump Weight"       "Kg."        
( 6 )  POTVAR GEARFACTOR 		   ###.##    "Gear Factor"       "Ratio"        
( 7 )  POTVAR BURNRATE 		   ###.##    "Burn Rate"         "Cm."        
( 8 )  POTVAR BACKEMF 		       ###.##    "Back EMF"          "MV."        
( 9 )  POTVAR RESGAMMA1 		   ###.##    "Res GAMMA1"        " "        
( 10)  POTVAR RESGAMMA2 		   ###.##    "Res GAMMA 2"       " "        
( 11)  POTVAR RESGAMMA3 		   ###.##    "Res GAMMA 3"       " "        
( 12)  POTVAR MINSLOPE 		   ###.##    "Min Slope"         " "        
( 13)  POTVAR MAXSLOPE 		   ###.##    "Max Slope"         " "        
( 14)  POTVAR SLOPEGAMMA1 		   ###.##    "Slope GAMMA 1"     " "        
( 15)  POTVAR SLOPEGAMMA2 		   ###.##    "Slope GAMMA 2"     " "        
( 16)  POTVAR SLOPEGAMMA3 		   ###.##    "Slope GAMMA 3"     " "        
( 17)  POTVAR BASERESTARGET 	   ###.##    "Base Res Target"   " "        
( 18)  POTVAR AVCBAND 		       ###.##    "AVC Band"          " "        
( 19)  POTVAR AVCRAISETIME 	   ###.##    "AVC Raise Time"    " "        
( 20)  POTVAR AVCLOWERTIME 	   ###.##    "AVC Lower Time"    " "        
( 21)  POTVAR LORESLIMIT 		   ###.##    "Low Res Limit"     " "        
( 22)  POTVAR HIRESLIMIT 		   ###.##    "High Res Limit"    " "        
( 23)  POTVAR MANHIVLIM 		   ###.##    "Man Hi Volt Lim"   " "        
( 24)  POTVAR MANLOVLIM 		   ###.##    "Man Lo Volt Lim"   " "        
( 25)  POTVAR MANHIACDLIM 		   ###.##    "Man Hi ACD Lim"    " "        
( 26)  POTVAR MANLOACDLIM 		   ###.##    "Man Lo ACD Lim"    " "        
( 27)  POTVAR BASEACDTARG+ACDOS   ##.###    "ACD Target"        "Cm."		  
( 28)  POTVAR ACDBAND 		       ###.##    "ACD Band"          " "        
( 29)  POTVAR MINACDLIMIT 		   ###.##    "Min ACD Limit"     " "        
( 30)  POTVAR MAXACDLIMIT 		   ###.##    "Max ACD Limit"     " "        
( 31)  POTVAR BACKUPRESTARGET 	   ###.##    "Backup Res Targ"   " "        
( 32)  POTVAR AEVOLTAGE 		   ###.##    "AE Voltage"        " "        
( 33)  POTVAR MANUALAELIMIT 	   ###.##    "Man AE Limit"      " "        
( 34)  POTVAR INOM 		       ###.##    "Nom Line Amps"     " "        
( 35)  POTVAR NOMCE  			     ####    "Nominal C.E."      "%"		  
( 36)  POTVAR AEPMAXSLOPE 		   ###.##    "AEP Max Slope"     " "        
( 37)  POTVAR MILDLEVEL 		   ###.##    "Mild Level"        " "        
( 38)  POTVAR SEVERELEVEL 		   ###.##    "Severe Level"      " "        
( 39)  POTVAR BASESEARCHSLOPE 	   ###.##    "Base Srch Slope"   " "        
( 40)  POTVAR TARGETSEARCHSLOPE   ###.##    "Targ Srch Slope"   " "        
( 41)  POTVAR SRCHACDOFFSET 	   ###.##    "Srch ACD Offset"   " "        
( 42)  POTVAR CRITSLOPE 		   ###.##    "Critical Slope"    " "        
( 43)  POTVAR TAPACDOFFSET 	   ###.##    "Tap ACD Offset"    " "        
( 44)  POTVAR SETACDOFFSET 	   ###.##    "Set ACD Offset"    " "        
( 45)  POTVAR FEEDFACTOR 		   ###.##    "Feed Factor"       " "        
( 46)  POTVAR HIFEEDPCT 		   ###.##    "High Feed %"       " "        
( 47)  POTVAR LOFEEDPCT 		   ###.##    "Low Feed %"        " "        
( 48)  POTVAR ACDRAISETIME 	   ###.##    "ACD Raise Time"    " "        
( 49)  POTVAR ACDLOWERTIME 	   ###.##    "ACD Lower Time"    " "        
( 50)  POTVAR AETERMLIMIT 		   ###.##    "AE Term Limit"     " "        
( 51)  POTVAR AETERMBAND 		   ###.##    "AE Term Band"      " "        
( 52)  POTVAR TVCRESOFFSET 	   ###.##    "TVC Res Offset"    " "        
( 53)  POTVAR MAXTVCRES 		   ###.##    "Max TVC Res"       " "        
( 54)  POTVAR MAXVALIDELTA 	   ###.##    "Max Valid Delta"   " "        
( 55)  POTVAR RICHSLOPELIMIT 	   ###.##    "Rich Slope Lim"    " "        
( 56)  POTVAR MAXVALIDSTEP 	   ###.##    "Max Valid Step"    " "        
( 57)  POTVAR DR1 		           ###.##    "DR 1"              " "        
( 58)  POTVAR DR2 		           ###.##    "DR 2"              " "        
( 59)	POTVAR DR3 		           ###.##    "DR 3"              " "        
( 60)	POTVAR DR4 		           ###.##    "DR 4"              " "        
( 61)	POTVAR DR5 		           ###.##    "DR 5"              " "        
( 62)	POTVAR DIFEEDMAX 		   ###.##    "DI Feed Max"       " "        
( 63)	POTVAR MINACDALARM 		   ###.##    "Min ACD Alarm"     " "        
( 64)	POTVAR MAXXSORE 		   ###.##    "Max X Ore"         " "        
( 65)	POTVAR SPAREF[1] 		   ###.##    "SPAREF[1]"         " "        
( 66)	POTVAR SPAREF[2] 		   ###.##    "SPAREF[2]"         " "        
( 67)	POTVAR SPAREF[3] 		   ###.##    "SPAREF[3]"         " "        
( 68)	POTVAR SPAREF[4] 		   ###.##    "SPAREF[4]"         " "        
( 69)	POTVAR SPAREF[5] 		   ###.##    "SPAREF[5]"         " "        
( 70)	POTVAR SPAREF[6] 		   ###.##    "SPAREF[6]"         " "        
( 71)	POTVAR T2-FEED 	    	   ###.##    "T2 Feed"           " "        
( 72)	POTVAR T2-QINTEGRAL 	   ###.##    "T2 Qintegral"      " "        
( 73)	POTVAR T2-SETTING 		   ###.##    "T2 Setting"        " "        
( 74)	POTVAR T2-ADDITIONS 	   ###.##    "T2 Additions"      " "        
( 75)	POTVAR ALPHA-ANTICIPATION  ###.##    "Alpha Anticipat"   " "        
( 76)	POTVAR ALF3-PER-TONNE 	   ###.##    "AlF3 Per tonne"    " "        
( 77)	POTVAR ALPHA-ADDN 		   ###.##    "Alpha Addn"        " "        
( 78)	POTVAR ALPHA-AE 		   ###.##    "Alpha AE"          " "        
( 79)	POTVAR ALPHA-FEED 		   ###.##    "Alpha Feed"        " "        
( 80)	POTVAR ALPHA-SET 		   ###.##    "Alpha Set"         " "        
( 81)	POTVAR ANODE-VOL 		   ###.##    "Anode Vol"         " "        
( 82)	POTVAR CE 		           ###.##    "Current Eff"       " "        
( 83)	POTVAR CRY-PER-TONNE 	   ###.##    "Cry Per tonne"     " "        
( 84)	POTVAR MAX-R-CHANGE 	   ###.##    "Max R Change"      " "        
( 85)  POTVAR MAX-R-TARGET 	   ###.##    "Max R Target"      " "        
( 86)  POTVAR MAX-Q-TARGET 	   ###.##    "Max Q Target"      " "        
( 87)  POTVAR MIN-CALC-VOLTS 	   ###.##    "Min Calc Volts"    " "        
( 88)  POTVAR MIN-R-TARGET 	   ###.##    "Min R Target"      " "        
( 89)  POTVAR MIN-Q-TARGET 	   ###.##    "Min Q Target"      " "        
( 90)  POTVAR P.NO-UNSCHED-SET    ###.##    "No Unsched Set"    " "        
( 91)	POTVAR Q-INTEGRAL-MAX 	   ###.##    "Q Integral Max"    " "        
( 92)	POTVAR Q-INTEGRAL-MIN 	   ###.##    "Q Integral Min"    " "        
( 93)	POTVAR Q-TARGET 		   ###.##    "Q Target"          " "        
( 94)	POTVAR REXT 		       ###.##    "Rext"              " "        
( 95)  POTVAR Q-INTEGRAL 		   ###.##    "Q Integral"        " "        
THERE params-float - 4/ EQU params-float-size                  


( DYNAMIC INTS   - GROUP # 2 	  )    
THERE EQU dynamic-int 

( 0 )  POTVAR PCNUMBER 		   ####      "PC Number"         " "        
( 1 )  POTVAR HOURS 		       ####      "Hours"             " "        
( 2 )  POTVAR MINUTES 		       ####      "Minutes"           " "        
( 3 )  POTVAR SECONDS 		       ####      "Seconds"           " "        
( 4 )  POTVAR HIVOLTAGE 		   ####      "High Voltage"      " "        
( 5 )  POTVAR COUNTLOVOLT 		   ####      "Count Low Volt"    " "        
( 6 )  POTVAR COUNTIFAULT 		   ####      "Count I Fault"     " "        
( 7 )  POTVAR COUNTLINEOUT 	   ####      "Count Line Out"    " "        
( 8 )  POTVAR COUNTVALID 		   ####      "Count Valid"       " "        
( 9 )  POTVAR LAMPS-FLAGS  	   ####      "Lamps Flags"       " "
( 10)  POTVAR OUTPUTS 		       ####      "Digital Outputs"   " "        
( 11)  POTVAR JACKOUTS 		   ####      "Jack Outs"         " "        
( 12)  POTVAR PORT0 		       ####      "PORT 0"            " "        
( 13)  POTVAR LASTPORT0 		   ####      "LAST PORT 0"       " "        
( 14)  POTVAR PORT1 		       ####      "PORT 1"            " "        
( 15)  POTVAR LASTPORT1 		   ####      "LAST PORT 1"       " "        
( 16)  POTVAR OUTIMER 		       ####      "Out Timer"         " "        
( 17)  POTVAR MOTORTIMER 		   ####      "Motor Timer"       " "        
( 18)  POTVAR JACKTIMER 		   ####      "Jack Timer"        " "        
( 19)  POTVAR SHAFTCOUNTER 	   ####      "Shaft Counter"     " "        
( 20)  POTVAR SAVSHAFTCOUNTER 	   ####      "Saved Shaft Ctr"   " "        
( 21)  POTVAR COUNTBS 		       ####      "Count BS"          " "        
( 22)  POTVAR BSDELAY 		       ####      "BS Delay"          " "        
( 23)  POTVAR COUNTBSBREAK 	   ####      "Count BS Break"    " "        
( 24)  POTVAR COUNTBSTRIES 	   ####      "Count BS Tries"    " "        
( 25)  POTVAR NBRKS 		       ####      "Number Breaks"     " "        
( 26)  POTVAR NDUMPS 		       ####      "Number Dumps"      " "        
( 27)  POTVAR FEEDSEQUENCE 	   ####      "Feed Sequence"     " "        
( 28)  POTVAR FEEDELAY 		   ####      "Feed Delay"        " "        
( 29)  POTVAR FDUMPS 	    	   ####      "F Dumps"           " "        
( 30)  POTVAR IFEED 		       ####      "I Feed"            " "        
( 31)  POTVAR COUNTMILD 		   ####      "Count Mild"        " "        
( 32)  POTVAR COUNTSEVERE 		   ####      "Count Severe"      " "        
( 33)  POTVAR ONSEVERETIMER 	   ####      "On Severe Timer"   " "        
( 34)  POTVAR TCONSECRAISES 	   ####      "Ttl Consc Raise"   " "        
( 35)  POTVAR TCONSECLOWERS 	   ####      "Ttl Consc Lower"   " "        
( 36)  POTVAR COUNTAEVOLT 		   ####      "Count AE Volts"    " "        
( 37)  POTVAR MANAETIMER 		   ####      "Man AE Timer"      " "        
( 38)  POTVAR AESPERHOUR 		   ####      "AEs Per Hour"      " "        
( 39)  POTVAR AES24HR 		       ####      "AEs 24 Hrs"        " "        
( 40)  POTVAR STABILTIMER 		   ####      "Stability Timer"   " "        
( 41)  POTVAR TAPTIMER 		   ####      "Tap Timer"         " "        
( 42)  POTVAR COUNTMAXDUMPS 	   ####      "Count Max Dumps"   " "        
( 43)  POTVAR SETIMER 		       ####      "Set Timer"         " "        
( 44)  POTVAR SV0 		           ####      "SV 0"              " "        
( 45)  POTVAR SEARCHINITIMER 	   ####      "Searching Timer"   " "        
( 46)  POTVAR WHENSEARCH 		   ####      "When Searching"    " "        
( 47)  POTVAR TIMESEARCH 		   ####      "Time Search"       " "        
( 48)  POTVAR BEAMRAISETIMER 	   ####      "Beam Raise Timr"   " "        
( 49)  POTVAR MESSAGE 		       ####      "Message"           " "        
( 50)  POTVAR RESETS 		       ####      "Resets"            " "        
( 51)  POTVAR TLEDS 		       ####      "TLEDS"             " "        
( 52)  POTVAR BIT 		           ####      "BIT"               " "        
( 53)  POTVAR EVENT1 		       ####      "EVENT1"            " "        
( 54)  POTVAR EVENT2 		       ####      "EVENT2"            " "        
( 55)  POTVAR EVENT3 		       ####      "EVENT3"            " "        
( 56)  POTVAR EVENT4 		       ####      "EVENT4"            " "        
( 57)  POTVAR EVENT5 		       ####      "EVENT5"            " "        
( 58)  POTVAR EVENT6 		       ####      "EVENT6"            " "        
( 59)  POTVAR SAVEVENTS[1] 	   ####      "SAVEVENTS[1]"      " "        
( 60)  POTVAR SAVEVENTS[2] 	   ####      "SAVEVENTS[2]"      " "        
( 61)  POTVAR SAVEVENTS[3] 	   ####      "SAVEVENTS[3]"      " "        
( 62)  POTVAR SAVEVENTS[4] 	   ####      "SAVEVENTS[4]"      " "        
( 63)  POTVAR SAVEVENTS[5] 	   ####      "SAVEVENTS[5]"      " "        
( 64)  POTVAR SAVEVENTS[6] 	   ####      "SAVEVENTS[6]"      " "        
( 65)  POTVAR FCOM 		       ####      "FCOM"              " "        
( 66)  POTVAR FTOUCH 		       ####      "FTOUCH"            " "        
( 67)  POTVAR FDOSEC 		       ####      "FDOSEC"            " "        
( 68)  POTVAR FDOMIN 		       ####      "FDOMIN"            " "        
( 69)  POTVAR FDOTENMIN 	       ####      "FDOTENMIN"         " "        
( 70)  POTVAR FDOHR 		       ####      "FDOHR"             " "        
( 71)  POTVAR ASEARCH 	           ####      "ASEARCH"           " "        
( 72)  POTVAR FLAG-SPARE   	   ####      "FLAG SPARE"        " "        
( 73)  POTVAR ADINDEX 		       ####      "AD Index"          " "        
( 74)  POTVAR MVINDEX 		       ####      "MV Index"          " "        
( 75)  POTVAR SLOPEDELAY 		   ####      "Slope Delay"       " "        
( 76)  POTVAR NSUMMINV 		   ####      "NSUMMINV"          " "        
( 77)  POTVAR NSUMMINI 		   ####      "NSUMMINI"          " "        
( 78)  POTVAR NSUMMINACD 		   ####      "NSUMMINACD"        " "        
( 79)  POTVAR NSUMMINSLOPE 	   ####      "NSUMMINSLOPE"      " "        
( 80)  POTVAR TIMESINCELASTSEARCH ##:#      "Time Last Serch"   "Secs"
( 81)  POTVAR ACDRAMPONTIMER  	   ####      "ACD Ramp On Tmr"   " "        
( 82)  POTVAR ACDHOLDTIMER 	   ####      "ACD Hold Timer"    " "        
( 83)  POTVAR ACDRAMPOFFTIMER 	   ####      "ACD Rmp Off Tmr"   " "        
( 84)  POTVAR SRCHFEEDTIMER 	   ####      "Search Feed Tmr"   " "        
( 85)  POTVAR PINDEX 		       ####      "P INDEX"           " "        
( 86)  POTVAR COUNTAEP 		   ####      "Count AEP"         " "        
( 87)  POTVAR NSUMAMPSH 		   ####      "NSUMAMPSH"         " "        
( 88)  POTVAR ENDPOINT 		   ####      "END POINT"         " "        
( 89)  POTVAR NSETTING 		   ####      "Number Setting"    " "        
( 90)  POTVAR MANAEDELAY 		   ####      "Man AE Delay"      " "        
( 91)  POTVAR ADJTIME 		       ####      "Adj Time"          " "        
( 92)  POTVAR UHBORE-OLD 		   ####      "UHB Ore Old"       " "        
( 93)  POTVAR SUMDUMPS 		   ####      "Sum Dumps"         " "        
( 94)  POTVAR TIMENOCOMMS 		   ####      "Time No Comms"     " "        
( 95)  POTVAR AEPDELAY  		   ####      "AEP Delay"         " "        
( 96)  POTVAR HB-NSETTING 		   ####      "HB # Setting"      " "        
( 97)  POTVAR ADDITIONS-NSETTING  ####      "Addns # Setting"   " "        
( 98)  POTVAR DATA-COUNT 		   ####      "Data Count"        " "        
( 99)  POTVAR N-ANODES-SET 	   ####      "# Anodes Set"      " "        
( 100) POTVAR N-ANODES-SET-PREV   ####      "#Anodes Set Pre"   " "        
( 101) POTVAR SUM-N-TAPS 		   ####      "Sum # Taps"        " "        
( 102) POTVAR SUM-N-TAPS-PREV 	   ####      "Sum # Taps Prev"   " "        
( 103) POTVAR TENMINUTES 		   ####      "Ten Minutes"       " "        
( 104) POTVAR TAPSW 		       ####      "Tapping Switch"    " "        
( 105) POTVAR SETSW 		       ####      "Setting Switch"    " "        
( 106) POTVAR N-AVG-ACD 		   ####      "# Avg ACD"         " "        
( 107) POTVAR N-AVG-HB 		   ####      "# Avg Heat Bal"    " "        
( 108) POTVAR N-CE-EFFECT-FEED    ####      "# CE Effct Feed"   " "        

THERE dynamic-int - 4/ EQU dynamic-int-size 



( DYNAMIC FLOATS  - GROUP # 3 	)
THERE EQU dynamic-float

( 0 )  POTVAR DEVIATION 		   ###.##    "Deviation"         " "        
( 1 )  POTVAR PRES 		       ###.##    "PRES"              " "        
( 2 )  POTVAR PRES1 		       ###.##    "PRES1"             " "        
( 3 )  POTVAR PRES2 		       ###.##    "PRES2"             " "        
( 4 )  POTVAR PSLOPE 		       ###.##    "P Slope"           " "        
( 5 )  POTVAR PSLOPE1 		       ###.##    "P Slope 1"         " "        
( 6 )  POTVAR PSLOPE2 		       ###.##    "P Slope 2"         " "        
( 7 )  POTVAR HIFRANGE 		   ###.##    "High F Range"      " "        
( 8 )  POTVAR LOFRANGE 		   ###.##    "Low F Range"       " "        
( 9 )  POTVAR MEANHIFRNOISE 	   ###.##    "Mean Hi FR Nois"   " "        
( 10)  POTVAR MEANLOFRNOISE 	   ###.##    "Mean Lo FR Nois"   " "        
( 11)  POTVAR OFFSETACD 		   ###.##    "Offset ACD"        " "        
( 12)  POTVAR SUMAEVOLT 		   ###.##    "Sum AE Volt"       " "        
( 13)  POTVAR SUMAEAMP 		   ###.##    "Sum AE Amps"       " "        
( 14)  POTVAR AVGAEVOLT 		   ###.##    "Avg AE Volts"      " "        
( 15)  POTVAR AVGAEAMP 		   ###.##    "Avg AE Amps"       " "        
( 16)  POTVAR AEDUR 	           ###.##    "AE Duration"       " "        
( 17)  POTVAR VAE 		           ###.##    "Volts AE"          " "        
( 18)  POTVAR D.PCTAEHIV 		   ###.##    "% AE High Volt"    " "        
( 19)  POTVAR SUMKWS 		       ###.##    "Sum KWS"           " "        
( 20)  POTVAR NKWS 		       ###.##    "N KWS"             " "        
( 21)  POTVAR HRSECS 		       ###.##    "HrSecs"            " "        
( 22)  POTVAR KWH24H  		       ####.#    "Avg. Kilo Amps"    "kA."
( 23)  POTVAR SUMKWH24H 		   ###.##    "Sum KWH 24Hrs"     " "        
( 24)  POTVAR SUMAMP24HRS 	       ###.##    "Sum Amp 24 Hrs"    " "        
( 25)  POTVAR SUMMINV 		       ###.##    "Sum Inv"           " "        
( 26)  POTVAR SUMMINI 		       ###.##    "Sum Ini"           " "        
( 27)  POTVAR SUMMINACD 		   ###.##    "Sum In ACD"        " "        
( 28)  POTVAR SUMMINSLOPE 		   ###.##    "Sum In Slope"      " "        
( 29)  POTVAR VOLTS1MIN  		   ##.###    "Volts 1 Minute"    "V."
( 30)  POTVAR AMPS1MIN  		   ####.#    "KAmps 1 Minute"    "kA." 
( 31)  POTVAR ACD1MIN  		   ##.###    "ACD 1 Minute"      "Cm."
( 32)  POTVAR SLOPE1MIN  		   ##.###    "Slope 1 Minute"    "~|"     
( 33)  POTVAR ALF3-ADDNS     	   ####      "AlF3 Additions"    "Kg."
( 34)  POTVAR CRYADDNS 		   ###.##    "Cryolite Addns"    " "        
( 35)  POTVAR RAMPONINC 		   ###.##    "Ramp On Incr"      " "        
( 36)  POTVAR RAMPOFFDEC 		   ###.##    "Ramp Off Decr"     " "        
( 37)  POTVAR SUMAMPSH 		   ###.##    "Sum Amps SH"       " "        
( 38)  POTVAR CFEED  			   ####.#    "Nominal KAmps"     "kA."
( 39)  POTVAR HBORE 		       ###.##    "HB Ore"            " "        
( 40)  POTVAR ACDOFFSET 		   ###.##    "ACD Offset"        " "        
( 41)  POTVAR DELTARES 		   ###.##    "Delta Res"         " "        
( 42)  POTVAR STARTRES 		   ###.##    "Start Res"         " "        
( 43)  POTVAR STEPRES 		       ###.##    "Step Res"          " "        
( 44)  POTVAR SAVERES[0] 		   ###.##    "SAVERES[0]"        " "        
( 45)  POTVAR SAVERES[1] 		   ###.##    "SAVERES[1]"        " "        
( 46)  POTVAR SAVERES[2] 		   ###.##    "SAVERES[2]"        " "        
( 47)  POTVAR SAVERES[3] 		   ###.##    "SAVERES[3]"        " "        
( 48)  POTVAR SAVERES[4] 		   ###.##    "SAVERES[4]"        " "        
( 49)  POTVAR IFEED-ONEMIN[0] 	   ###.##    "IFEED ONEMIN[0]"   " "        
( 50)  POTVAR IFEED-ONEMIN[1] 	   ###.##    "IFEED ONEMIN[1]"   " "        
( 51)  POTVAR IFEED-ONEMIN[2] 	   ###.##    "IFEED ONEMIN[2]"   " "        
( 52)  POTVAR IFEED-ONEMIN[3] 	   ###.##    "IFEED ONEMIN[3]"   " "        
( 53)  POTVAR IFEED-ONEMIN[4] 	   ###.##    "IFEED ONEMIN[4]"   " "        
( 54)  POTVAR IFEED-ONEMIN[5] 	   ###.##    "IFEED ONEMIN[5]"   " "        
( 55)  POTVAR IFEED-ONEMIN[6] 	   ###.##    "IFEED ONEMIN[6]"   " "        
( 56)  POTVAR IFEED-ONEMIN[7] 	   ###.##    "IFEED ONEMIN[7]"   " "        
( 57)  POTVAR IFEED-ONEMIN[8] 	   ###.##    "IFEED ONEMIN[8]"   " "        
( 58)  POTVAR IFEED-ONEMIN[9] 	   ###.##    "IFEED ONEMIN[9]"   " "        
( 59)  POTVAR UHBORE 		       ###.##    "UHB Ore"           " "        
( 60)  POTVAR HEAT-ANTICIPATION   ###.##    "Heat Anticipate"   " "        
( 61)  POTVAR SUM-AL2O3-ADDITION  ###.##    "Sum Al2O3 Addn"    " "        
( 62)  POTVAR SUM-ALF3-ADDITION   ###.##    "Sum AlF3 Addn"     " "        
( 63)  POTVAR SUM-CRY-ADDITION    ###.##    "Sum Cry Addn"      " "        
( 64)  POTVAR SUM-AL2O3-CONSUM    ###.##    "Sum AL2O3 Used"    " "        
( 65)  POTVAR SUM-UMORE 		   ###.##    "Sum UM Ore"        " "        
( 66)  POTVAR SUM-TOTALORE 	   ###.##    "Sum Total Ore"     " "        
( 67)  POTVAR PREV-SUM-TOTALORE   ###.##    "Pre Sum Ttl Ore"   " "        
( 68)  POTVAR SUM-AVG-SHIFT-CE    ###.##    "Sum Avg Shft CE"   " "        
( 69)  POTVAR WT-AL2O3-ACCUM 	   ###.##    "Wt. AL2O3 Accum"   " "        
( 70)  POTVAR HB-ALF3ADDNS 	   ###.##    "HB AlF3 Addns"     " "        
( 71)	POTVAR HB-CRYADDNS 		   ###.##    "HB Cry addns"      " "        
( 72)	POTVAR P.TOTALORE 		   ###.##    "p.Total Ore"       " "        
( 73)	POTVAR TOTAL-UMORE 		   ###.##    "Ttl Unmeter Ore"   " "        
( 74)	POTVAR P-FEED-TOTAL 	   ###.##    "P Feed Total"      " "        
( 75)	POTVAR P-SETTING-TOTAL 	   ###.##    "P Setting Total"   " "        
( 76)	POTVAR P-ADDITIONS-TOTAL   ###.##    "P Additions Ttl"   " "        
( 77)	POTVAR P-REACTION 	       ###.##    "P Reaction"        " "        
( 78)	POTVAR P-AE 		       ###.##    "P AE"              " "        
( 79)	POTVAR NO-UNSCHED-SET 	   ###.##    "No Unsched Set"    " "        
( 80)	POTVAR P-CELL 		       ###.##    "P Cell"            " "        
( 81)	POTVAR P-ABSORB 	       ###.##    "P Absorb"          " "        
( 82)	POTVAR Q-AVAIL 		       ###.##    "Q Avail"           " "        
( 83)	POTVAR Q-DELTA 		       ###.##    "Q Delta"           " "        
( 84)	POTVAR P-FEED 		       ###.##    "P Feed"            " "        
( 85)	POTVAR P-SETTING 		   ###.##    "P Setting"         " "        
( 86)	POTVAR P-ADDITIONS 		   ###.##    "P Additions"       " "        
( 87)	POTVAR P-FEED-OLD 		   ###.##    "P Feed Old"        " "        
( 88)	POTVAR P-SETTING-OLD 	   ###.##    "P Setting Old"     " "        
( 89)	POTVAR P-ADDITIONS-OLD 	   ###.##    "P Additions Old"   " "        
( 90)	POTVAR P-REACTION-AVG 	   ###.##    "P Reaction Avg"    " "        
( 91)	POTVAR P-FEED-AVG 		   ###.##    "P Feed Avg"        " "        
( 92)	POTVAR P-SETTING-AVG 	   ###.##    "P Setting Avg"     " "        
( 93)	POTVAR P-ADDITIONS-AVG 	   ###.##    "P Additions Avg"   " "        
( 94)	POTVAR I-MEAN 		       ###.##    "I Mean"            " "        
( 95)	POTVAR R-MEAN 		       ###.##    "R Mean"            " "        
( 96)	POTVAR R-TARGET 		   ###.##    "R Target"          " "        
( 97)  POTVAR ADDITIONS-ALF3ADDNS ###.##    "Additions AlF3"    " "        
( 98)	POTVAR ADDITIONS-CRYADDNS  ###.##    "Additions Cry"     " "        
( 99)  POTVAR PC-HBORE 		   ###.##    "PC HB Ore"         " "        
( 100) POTVAR PC-UHBORE 		   ###.##    "PC UHB Ore"        " "        
( 101)	POTVAR P-INTEGRAL 		   ###.##    "P Integral"        " "        
( 102)	POTVAR P-SETTING-TRANSFER  ###.##    "P Set Transf"      " "        
( 103)	POTVAR P-ADDITIONS-TRANSFR ###.##    "P Addns Transfr"   " "        
( 104)	POTVAR P-FEED-TRANSFER 	   ###.##    "P Feed Transfer"   " "        
( 105)	POTVAR PERCNT-THEO-FDRATE  ###.##    "% Theo Feedrate"   " "        
( 106)	POTVAR AVG-SHIFT-CE-PREV   ###.##    "Avg Shft CE Pre"   " "        
( 107)	POTVAR WT-SHIFT-AL2O3 	   ###.##    "Wt Shift Al2O3"    " "        
( 108)	POTVAR WT-SHIFT-AL2O3-PREV ###.##    "Wt Shf A2O3 Pre"   " "        
( 109)	POTVAR CE-EFFECT-FEED 	   ###.##    "Ce Effect Feed"    " "        
( 110)	POTVAR CE-EFFECT-FEED-PREV ###.##    "Ce EffectFd Pre"   " "        
( 111) POTVAR AVG-GOODSEARCH 	   ###.##    "Avg Goodsearch"    " "        
( 112) POTVAR AVG-GOODSEARCH-PREV ###.##    "Avg Goodsrch Pr"   " "        
( 113) POTVAR OTHER-SHIFT-ADDNS   ###.##    "Othr Shft Addns"   " "        
( 114) POTVAR OTH-SHFT-ADDNS-PRE  ###.##    "Oth Shft Add Pr"   " "        
( 115) POTVAR AVG-RES 		       ###.##    "Avg Res"           " "        
( 116)	POTVAR AVG-RES-PREV 	   ###.##    "Avg Res Prev"      " "        
( 117)	POTVAR AVG-RTARG 		   ###.##    "Avg Res Target"    " "        
( 118)	POTVAR AVG-RTARG-PREV 	   ###.##    "Avg Res Targ Pr"   " "        
( 119)	POTVAR AVG-ACD 		       ###.##    "Avg ACD"           " "        
( 120)	POTVAR AVG-ACD-PREV 	   ###.##    "Avg ACD Prev"      " "        
( 121)	POTVAR AVG-AVAIL 		   ###.##    "Avg Avail"         " "        
( 122)	POTVAR AVG-AVAIL-PREV 	   ###.##    "Avg Avail Prev"    " "        
( 123)	POTVAR AVG-QTARG 		   ###.##    "Avg Q Target"      " "        
( 124)	POTVAR AVG-QTARG-PREV 	   ###.##    "Avg Q Target Pr"   " "        
( 125)	POTVAR AVG-QDELTA 		   ###.##    "Avg Q Delta"       " "        
( 126)	POTVAR AVG-QDELTA-PREV 	   ###.##    "Avg Q Delta Pre"   " "        
( 127)	POTVAR AVG-QINTEGRAL 	   ###.##    "Avg Q Integral"    " "        
( 128)	POTVAR AVG-QINTEGRAL-PREV  ###.##    "Avg Q Intgrl Pr"   " "        
( 129)	POTVAR AVG-SHIFT-CE 	   ###.##    "Avg Shift CE"      " "        
( 130)	POTVAR P-BACKGROUND 	   ###.##    "P Background"      " "        
( 131)	POTVAR DQ-BACKGROUND 	   ###.##    "DQ Background"     " "        
( 132)	POTVAR Q-BACKGROUND 	   ###.##    "Q Background"      " "        
( 133)	POTVAR R-DELTA 		       ###.##    "R Delta"           " "        
( 134)	POTVAR SUMACD 		       ###.##    "Sum ACD"           " "        
( 135)	POTVAR SUMAVAIL 		   ###.##    "Sum Avail"         " "        
( 136)	POTVAR SUMGOODSEARCH 	   ###.##    "Sum Good Search"   " "        
( 137)	POTVAR SUMQDELTA 		   ###.##    "Sum Q Delta"       " "        
( 138)	POTVAR SUMQINTEGRAL 	   ###.##    "Sum Q Integral"    " "        
( 139)	POTVAR SUMQTARG 		   ###.##    "Sum Q Targ"        " "        
( 140)	POTVAR P.SUMRES		       ###.##    "p.Sum Res"         " "        
( 141)	POTVAR SUMRTARG 		   ###.##    "Sum R Targ"        " "        
( 142)	POTVAR SUM-AVG-ACD 		   ###.##    "Sum Avg ACD"       " "        
( 143)	POTVAR SUM-AVG-AVAIL 	   ###.##    "Sum Avg Avail"     " "        
( 144) POTVAR SUM-AVG-GOODSEARCH  ###.##    "Sum Avg GoodSch"   " "        
( 145) POTVAR SUM-AVG-QDELTA 	   ###.##    "Sum Avg Q Delta"   " "        
( 146) POTVAR SUM-AVG-QINTEGRAL   ###.##    "Sum Avg QIntgrl"   " "        
( 147)	POTVAR SUM-AVG-QTARG 	   ###.##    "Sum Avg Q Targ"    " "        
( 148)	POTVAR SUM-AVG-RES 		   ###.##    "Sum Avg Res"       " "        
( 149)	POTVAR SUM-AVG-RTARG 	   ###.##    "Sum Avg R Targ"    " "        
( 150)	POTVAR PREV-BASERESTARGET  ###.##    "Pre Base R Targ"   " "        
( 151)	POTVAR QINTEGRAL-DECAY 	   ###.##    "Q Integrl Decay"   " "        

THERE dynamic-float - 4/ EQU dynamic-float-size


( ENGLOG INTS      - GROUP # 4 	 )

THERE EQU englog-int 
                                             
( 0 )  POTVAR AVCDELAY 		   ####      "AVC Delay"         " "                
( 1 )  POTVAR ACDCDELAY  		   #:##      "ACD Ctrl Delay"    "Secs."
( 2 )  POTVAR MOVEMENT 		   ####      "Movement"          " "        
( 3 )  POTVAR TIMELASTRAISE  	   ##:#      "Time Last Raise"   "Mins."
( 4 )  POTVAR WHENLASTRAISE  	   ##:#      "When Last Raise"   "Mins."
( 5 )  POTVAR TIMELASTLOWER  	   ##:#      "Time Last Lower"	"Mins."  
( 6 )  POTVAR WHENLASTLOWER  	   ##:#      "When Last Lower"   "Mins."
( 7 )  POTVAR FEEDTIME 		   ####      "Feed Time"         " "        
( 8 )  POTVAR FEEDTIMER           #:##      "Feed Timer"        "Secs"
( 9 )  POTVAR TEORDE 		       ####      "TE Or DE"          " "        
( 10)  POTVAR AETIMER  		   ##:#      "AE Timer"          "Secs"
( 11)  POTVAR AEHIVOLTIME 		   ####      "AE Hi Volt Time"   " "        
( 12)  POTVAR RANGEDELAY 		   ####      "Range Delay"       " "        
( 13)  POTVAR NOISEDELAY 		   ####      "Noise Delay"       " "        
( 14)  POTVAR NOISEBITS 		   ####      "Noise Bits"        " "        
( 15)  POTVAR SEARCHTIMER  	   #:##      "Search Timer"      "Secs"
( 16)  POTVAR PCFLAGS  		   ####      "PC Flags"          " "
( 17)  POTVAR VOLTFLAGS  		   ####      "Volts Flags"       " "
( 18)  POTVAR FEEDFLAGS  		   ####      "Feed Flags"        " "
( 19)  POTVAR SLOPETIME 		   ####      "Slope Time"        " "        
( 20)  POTVAR FILTERTIME 		   ####      "Filter Time"       " "        
( 21)  POTVAR SHAFTIME 		   ####      "Shaft Time"        " "        
( 22)  POTVAR SRCHWAIT 		   ####      "Search Wait"       " "        

THERE englog-int - 4/ EQU englog-int-size 

( ENGLOG FLOATS  - GROUP # 5 	 )   

THERE EQU englog-float 

( 0 )  POTVAR VOLTS   		       ##.###    "Volts"             "V."		
( 1 )  POTVAR E.MEGAMP   	       ###.##    "Megamp"            " "        
( 2 )  POTVAR RESISTANCE    	   ##.###    "Resistance"        "~|"   
( 3 )  POTVAR RES1 		       ###.##    "Res 1"             " "        
( 4 )  POTVAR RES2 		       ###.##    "Res 2"             " "        
( 5 )  POTVAR SMOOTHRES  		   ##.###    "Smooth Res."       "~|"   
( 6 )  POTVAR RESTARGET  		   ##.###    "Res. Target"       "~|"   	  
( 7 )  POTVAR RESDEVIATION 	   ###.##    "Res Deviation"     " "        
( 8 )  POTVAR ACDTARGET 		   ###.##    "ACD Target"        " "        
( 9 )  POTVAR ACDDEVIATION 	   ###.##    "ACD Deviation"     " "        
( 10)  POTVAR ACD  			   ##.###    "ACD"               "Cm." 
( 11)  POTVAR SLOPE 		       ###.##    "Slope"             " "        
( 12)  POTVAR SLOPE1 		       ###.##    "Slope 1"           " "        
( 13)  POTVAR SLOPE2 		       ###.##    "Slope 2"           " "        
( 14)  POTVAR SMOOTHSLOPE  	   ##.###    "Smooth Slope"      "~|"   
( 15)  POTVAR MINRES 		       ###.##    "Min Res"           " "        
( 16)  POTVAR MAXRES 		       ###.##    "Max Res"           " "        
( 17)  POTVAR MINRES1 		       ###.##    "Min Res1"          " "        
( 18)  POTVAR MAXRES1 		       ###.##    "Max Res1"          " "        
( 19)  POTVAR HIFRNOISE  		   ##.###    "High Freq Noise"   "~|"   		  
( 20)  POTVAR LOFRNOISE  		   ##.###    "Low Freq. Noise"   "~|"     
( 21)  POTVAR MAXAEVOLT 		   ###.##    "Max AE Volt"       " "        
( 22)  POTVAR AEKWH 		       ###.##    "AE KWH"            " "        
( 23)  POTVAR BASELEVELRES  	   ##.###    "Base Res. Level"   "~|"   
( 24)  POTVAR SLOPEBASELEVEL 	   ###.##    "Slope Base Levl"   " "        
( 25)  POTVAR FPCT  			   ####      "Feed"              "%"
( 26)  POTVAR SUMFPCT 		       ###.##    "Sum Feed %"        " "        
( 27)  POTVAR NFPCT 		       ###.##    "# Feed %"          " "        
( 28)  POTVAR FPCT1H  		       ####      "Feed 1 Hr."        "%"	
( 29)  POTVAR FPCT24H  		   ####      "Feed 24 Hrs."      "%"
( 30)  POTVAR UMFPCT24H 		   ###.##    "Sum Feed % 24Hr"   " "        

THERE englog-float - 4/ EQU englog-float-size 

( DATALOG INTS  - GROUP # 6		)

THERE EQU datalog-int 

( 0 )  POTVAR NAES 		       ####      "# AEs"             " "        
( 1 )  POTVAR NMANAES 		       ####      "# Man AEs"         " "        
( 2 )  POTVAR NSEARCHAES 		   ####      "# Search AEs"      " "        
( 3 )  POTVAR NSEARCH 		       ####      "# Search"          " "        
( 4 )  POTVAR COUNTRAISES 		   ####      "Count Raises"      " "        
( 5 )  POTVAR TIMERAISES 		   ####      "Time Raises"       " "        
( 6 )  POTVAR COUNTLOWERS 		   ####      "Count Lowers"      " "        
( 7 )  POTVAR TIMELOWERS 		   ####      "Time Lowers"       " "        
( 8 )  POTVAR HOURSNOAE 		   ####      "Hours No AE"       " "        
( 9 )  POTVAR TIMEAEHIVOLT 	   ####      "Time AE Hi V."     " "        
( 10)  POTVAR NMANRAISE 		   ####      "# Man Raise"       " "        
( 11)  POTVAR TMANRAISE 		   ####      "Time Man Raises"   " "        
( 12)  POTVAR NMANLOWER 		   ####      "# Man Lower"       " "        
( 13)  POTVAR TMANLOWER 		   ####      "Time Man Lower"    " "        
( 14)  POTVAR NSUMNOISES 		   ####      "# Sum Noises"      " "        
( 15)  POTVAR NSEARCHTIME 		   ####      "# Search Time"     " "        
( 16)  POTVAR TIMEPOTOUT 		   ####      "Time Pot Out"      " "        
( 17)  POTVAR TMAN 		       ####      "Time on Man"       " "        
( 18)  POTVAR TOFFLINE 		   ####      "Time Off Line"     " "        

THERE datalog-int - 4/ EQU datalog-int-size 

( DATALOG FLOATS  - GROUP # 7 		)

THERE EQU datalog-float 

( 0 )  POTVAR NVOLTS 		       ###.##    "# Volts"           " "        
( 1 )  POTVAR MEGAMP  			   ####.#    "Kilo Amps"         "kA."
( 2 )  POTVAR SUMMEGAMP 		   ###.##    "Sum Megamp"        " "        
( 3 )  POTVAR NSUMRES 		       ###.##    "# Sum Res"         " "        
( 4 )  POTVAR NRESTARGET 		   ###.##    "# Res Target"      " "        
( 5 )  POTVAR SUMSEARCHTIME 	   ###.##    "Sum search time"   " "        
( 6 )  POTVAR SSSEARCHTIME 	   ###.##    "SS Search time"    " "        
( 7 )  POTVAR SUMAEKWH 		   ###.##    "Sum AE Kwh"        " "        
( 8 )  POTVAR SUMAEVOLTMAX 	   ###.##    "Sum AE Volt Max"   " "        
( 9 )  POTVAR SUMAEDUR 		   ###.##    "Sum AE Duration"   " "        
( 10)  POTVAR SUMKWH 		       ###.##    "Sum Kwh"           " "        
( 11)  POTVAR KWSECS 		       ###.##    "Kw Secs"           " "        
( 12)  POTVAR LOGSECS 		       ###.##    "Log Secs"          " "        
( 13)  POTVAR AMP24HRS 		   ###.##    "Amp 24 Hrs"        " "        
( 14)  POTVAR SUMVOLTS 		   ###.##    "Sum Volts"         " "        
( 15)  POTVAR SUMRES 		       ###.##    "Sum Res"           " "        
( 16)  POTVAR SUMRESTARGET 	   ###.##    "Sum Res Target"    " "        
( 17)  POTVAR TOTALORE 		   ###.##    "Total Ore"         " "        
( 18)  POTVAR MANORE 		       ###.##    "Man Ore"           " "        
( 19)  POTVAR ORE24HRS 		   ###.##    "Ore 24 Hrs"        " "        
( 20)  POTVAR SUMHINOISE 		   ###.##    "Sum High Noise"    " "        
( 21)  POTVAR SUMLONOISE 		   ###.##    "Sum Low Noise"     " "        
( 22)  POTVAR SUMVAE 		       ###.##    "Sum Volts AE"      " "        
( 23)  POTVAR PCTAEHIV 		   ###.##    "% AE High Volts"   " "        

THERE datalog-float - 4/ EQU datalog-float-size 

THERE EQU tc-vars         

POTVAR TC1  	                   ####     "Temp. TC 1"      "C."
POTVAR TC2  	                   ####     "Temp. TC 2"      "C."
POTVAR TC3  	                   ####     "Temp. TC 3"      "C."
POTVAR TC4  	                   ####     "Temp. TC 4"      "C."
POTVAR TC5  	                   ####     "Temp. TC 5"      "C."
POTVAR TC6  	                   ####     "Temp. TC 6"      "C."
POTVAR TC7  	                   ####     "Temp. TC 7"      "C."
POTVAR TC8  	                   ####     "Temp. TC 8"      "C."
POTVAR TC9  	                   ####     "Temp. TC 9"      "C."
POTVAR TC10  	                   ####     "Temp. TC 10"     "C."
POTVAR TC11  	                   ####     "Temp. TC 11"     "C."
POTVAR TC12 	                   ####     "Temp. TC 12"     "C."
POTVAR TC13  	                   ####     "Temp. TC 13"     "C."
POTVAR TC14  	                   ####     "Temp. TC 14"     "C."
POTVAR TC15  	                   ####     "Temp. TC 15"     "C."
POTVAR TC16 	                   ####     "Temp. TC 16"     "C."
POTVAR TC17 	                   ####     "Temp. TC 17"     "C."
POTVAR TC18 	                   ####     "Temp. TC 18"     "C."
POTVAR BATH-ADDNS      	       ####     "Bath Additions"   "Kg."
POTVAR	TIME.SEC  			   ##:##:##     "Time of Day"      "24Hr."
POTVAR	TIME.MIN  			   ##:##:##     "Time of Day"      " "
POTVAR	TIME.HRS  			   ##:##:##     "Time of Day"      " "
POTVAR	DSPFLAGS  			       ####     "INTERNAL FLAGS"   " "
THERE EQU tc-vars-end


THERE EQU potvar-tbl-end        ( END OF POTVARS TABLE )


( GROUP INDEX TABLE )

EVEN 

HERE EQU var-index-tbl ( contains address of variable and # variables )

params-int 	,  params-int-size 	    ,   ( GROUP 0 )
params-float 	,  params-float-size    ,   ( GROUP 1 )
dynamic-int 	,  dynamic-int-size     ,   ( GROUP 2 )
dynamic-float 	,  dynamic-float-size   ,   ( GROUP 3 )
englog-int 	,  englog-int-size      ,   ( GROUP 4 )
englog-float 	,  englog-float-size    ,   ( GROUP 5 )
datalog-int 	,  datalog-int-size 	,   ( GROUP 6 )
datalog-float 	,  datalog-float-size   ,   ( GROUP 7 )

HERE var-index-tbl - EQU var-index-tbl-size ( size of variable index table )


EVEN


( Display index tables - contains elements to display on engineering log )

HERE EQU eng-log1

 '	VOLTS  				 >BODY ,   ( 0 )
 '	VOLTS1MIN 			 >BODY , 	
 '	MEGAMP 				 >BODY , 	
 '	AMPS1MIN 			 >BODY , 		
 '	KWH24H 				 >BODY , 		
 '	CFEED 				 >BODY , 	
 '	RESISTANCE 			 >BODY , 		
 '	SMOOTHRES 			 >BODY , 		
 '	SLOPE1MIN 			 >BODY , 	
 '	SMOOTHSLOPE 		 >BODY , 	
 '	LOFRNOISE 			 >BODY ,   ( 10 )
 '	HIFRNOISE 			 >BODY , 		
 '	WHENLASTLOWER 		 >BODY , 	
 '	TIMELASTLOWER 		 >BODY , 	
 '	WHENLASTRAISE 		 >BODY , 	
 '	TIMELASTRAISE 		 >BODY , 	
 '	RESTARGET 			 >BODY , 	
 '	BASELEVELRES 		 >BODY , 	
 '	ACD 				 >BODY , 	
 '	ACD1MIN 			 >BODY , 	
 '	BASEACDTARG+ACDOS 	 >BODY ,   ( 20 )
 '	ACDCDELAY 			 >BODY , 		
 '	FPCT 				 >BODY , 	
 '	FPCT1H 				 >BODY , 	
 '	FPCT24H 			 >BODY , 	
 '	FEEDTIMER 	         >BODY , 	
 '	SEARCHTIMER 		 >BODY , 	
 '	TIMESINCELASTSEARCH  >BODY , 		
 '	AETIMER 			 >BODY , 	
 '	NOMCE 				 >BODY , 	
 '	TIME.HRS 			 >BODY ,   ( 30 )

HERE eng-log1 - 4/ EQU eng-log1-size


( PARAMS DATA - P. FOR POTCOMPUTER )

HERE EQU eng-log-params-int1 	    ( group 0 )

( 0 )  '	 SCFLAGS  		        >BODY ,   ( 0 )
( 1 )  '	 LOWVOLTCOUNT 	        >BODY , 	
( 2 )  '	 IFAULTCOUNT 	        >BODY , 	
( 3 )  '	 LINEOUTCOUNT 	        >BODY , 		
( 4 )  '	 VALIDCOUNT 		    >BODY , 		
( 5 )  '	 AVCTIME 		        >BODY , 	
( 6 )  '	 RAISEDELAY 		    >BODY , 		
( 7 )  '	 LOWERDELAY 		    >BODY , 		
( 8 )  '	 MAXRAISETIME  	        >BODY , 	
( 9 )  '	 CONSECRAISEDUR 	    >BODY , 	
( 10)  '	 CONSECLOWERDUR 	    >BODY ,   ( 10 )
( 11)  '	 MAXLOWERTIME 	        >BODY , 		
( 12)  '	 MINJACKTIME 	        >BODY , 	
( 13)  '	 JACKCALCDELAY 	        >BODY , 	
( 14)  '	 SV1 			        >BODY , 	
( 15)  '	 SV2 			        >BODY , 	
( 16)  '	 ACDRAISEDELAY 	        >BODY , 	
( 17)  '	 ACDLOWERDELAY 	        >BODY , 	
( 18)  '	 MAXMANJACK 		    >BODY , 	
( 19)  '	 NOMFEEDTIME 	        >BODY , 	
( 20)  '	 NOMDUMPS 		        >BODY ,   ( 20 )
( 21)  '	 ALTFEEDTIME 	        >BODY , 		
( 22)  '	 ALTFEEDDUMPS 	        >BODY , 	
( 23)  '	 ALTDUMPSMAX 	        >BODY , 	
( 24)  '	 AEFEEDTIME 		    >BODY , 	
( 25)  '	 AEDUMPS 		        >BODY , 	
( 26)  '	 AEDUMPSMAX 		    >BODY , 	
( 27)  '	 AFRSEARCHTIME 	        >BODY , 		
( 28)  '	 AETDUMPSMAX 	        >BODY , 	
( 29)  '	 MAXHISRCHFEEDTIME      >BODY , 	

HERE eng-log-params-int1 - 4/ EQU  eng-log-params-int1-size  ( GROUP 0 )

HERE EQU eng-log-params-int2 	    ( group 0 )

( 30)  '	 AEPDISABLETIME 	    >BODY , 
( 31)  '	 MAXLOSRCHFEEDTIME      >BODY , 
( 32)  '	 AIRTIME 		        >BODY , 	
( 33)  '	 AIROFF 			    >BODY , 	
( 34)  '	 BRKCOUNT 		        >BODY , 		
( 35)  '	 BREAKTIME 		        >BODY , 		
( 36)  '	 BREAKPAUSE 		    >BODY , 	
( 37)  '	 DUMPTIME 		        >BODY , 		
( 38)  '	 DUMPPAUSE 		        >BODY , 		
( 39)  '	 FEEDCALCDELAY 	        >BODY , 	
( 40)  '	 AEHIVOLTCOUNT 	        >BODY , 	
( 41)  '	 MANAETIME 		        >BODY ,   ( 10 )
( 42)  '	 MAXAEPCOUNT 	        >BODY , 		
( 43)  '	 AEPSEARCHTIME 	        >BODY , 	
( 44)  '	 NOISEWAITIME 	        >BODY , 	
( 45)  '	 RANGETIME 		        >BODY , 	
( 46)  '	 NOISETIME 		        >BODY , 	
( 47)  '	 NOISYCOUNT 		    >BODY , 	
( 48)  '	 QUIETCOUNT 		    >BODY , 	
( 49)  '	 LONGNOISETIME 	        >BODY , 	
( 50)  '	 SEARCHINITIME 	        >BODY , 	
( 51)  '	 GOODSEARCHTIME 	    >BODY ,   ( 20 )
( 52)  '	 MAXSEARCHTIME 	        >BODY , 		
( 53)  '	 CANCSEARCHTIME 	    >BODY , 	
( 54)  '	 SV5 			        >BODY , 	
( 55)  '	 SRCHRAMPONTIME 	    >BODY , 	
( 56)  '	 SRCHHOLDTIME 	        >BODY , 	
( 57)  '	 SRCHRAMPOFFTIME        >BODY , 	
( 58)  '	 TAPPINGTIME 	        >BODY , 		
( 59)  '	 TAPRAMPONTIME 	        >BODY , 	

HERE eng-log-params-int2 - 4/ EQU  eng-log-params-int2-size 	 


HERE EQU eng-log-params-int3 	        ( group 0 )

( 60)  '	 TAPHOLDTIME 	        >BODY , 	
( 61)  '	 TAPRAMPOFFTIME 	    >BODY , 
( 62)  '	 TAPCALCDELAY 	        >BODY , 
( 63)  '	 ANODESETTIME 	        >BODY , 	
( 64)  '	 SETRAMPONTIME 	        >BODY , 	
( 65)  '	 SETHOLDTIME 	        >BODY , 		
( 66)  '	 SETRAMPOFFTIME 	    >BODY , 		
( 67)  '	 SETCALCDELAY 	        >BODY , 	
( 68)  '	 BEAMRAISETIME 	        >BODY , 		
( 69)  '	 BSCOUNTS 		        >BODY , 		
( 70)  '	 BSBRKTIME 		        >BODY , 	
( 71)  '	 BSWAITIME 		        >BODY , 	
( 72)  '	 TIMEFORBS 		        >BODY , 
( 73)  '	 BSTRIES 		        >BODY , 		
( 74)  '	 ADDNCALCDELAY 	        >BODY , 	
( 75)  '	 MANCALCDELAY 	        >BODY , 	
( 76)  '	 MANORECALCDELAY        >BODY , 	
( 77)  '	 ORINGCALCDELAY 	    >BODY , 	
( 78)  '	 F1TIME 			    >BODY , 	
( 79)  '	 F2TIME 			    >BODY , 	
( 80)  '	 F3TIME 			    >BODY , 	
( 81)  '	 S1TIME 			    >BODY , 	
( 82)  '	 S2TIME 			    >BODY ,   ( 20 )
( 83)  '	 S3TIME 			    >BODY , 		
( 84)  '	 OFCSEARCHTIME 	        >BODY , 	
( 85)  '	 WAITAETIME 		    >BODY , 	
( 86)  '	 SAFETYPULSETIME        >BODY , 	
( 87)  '	 AETWAIT0 		        >BODY , 	
( 88)  '	 MAXXSHRS 		        >BODY , 	
( 89)  '	 MAXBEAMBUZ 		    >BODY , 		
( 90)  '	 LOAEBEAMLIMIT 	        >BODY , 	
( 91)  '	 HIAEBEAMLIMIT 	        >BODY , 	
( 92)  '	 LOAEWAIT 		        >BODY , ( 30 )

HERE eng-log-params-int3 - 4/ EQU  eng-log-params-int3-size 	 


HERE EQU eng-log-params-int4 	    ( group 0 )

( 93)   '  AEBEAMPAUSE		        >BODY ,   ( 0 )
( 94)   '	AEMONTIME 		        >BODY , 	
( 95)   '	AETFAILTIME 	        >BODY , 	
( 96)   '	TVCPERIOD 		        >BODY , 		
( 97)   '	MAXBADSLOPES 	        >BODY , 		
( 98)   '	BADSLOPESCALCDELAY      >BODY , 	
( 99)   '	SWITCHONTIME            >BODY , 		
( 100)  '	RICHDUMPS		        >BODY , 		
( 101)  '	LEANDUMPS 		        >BODY , 	
( 102)  '	TIMESTEADY 		        >BODY , 	
( 103)  '	MAXADJTIME 		        >BODY ,   ( 10 )
( 104)  '	SETSEARCHTIME 	        >BODY , 		
( 105)  '	MAXTIMEONMAN 	        >BODY , 	
( 106)  '	MAXTIMENOCOMMS 	        >BODY , 	
( 107)  '	SPARES[0] 		        >BODY , 	
( 108)  '	SPARES[1] 		        >BODY , 	
( 109)	 '	SPARES[2] 		        >BODY , 	
( 110)	 '	SPARES[3] 		        >BODY , 	
( 111)	 '	SPARES[4] 		        >BODY , 	
( 112)	 '	SPARES[5] 		        >BODY , 	
( 113)	 '	LZERO 		            >BODY ,   ( 20 )
( 114)	 '	ANODE-ROTA 		        >BODY , 		
( 115)	 '	N-SET 		            >BODY , 	
( 116)  '	N-ANODES 		        >BODY , 	
( 117)  '	T-PRE 		            >BODY , 	
( 118)  '	RMEAN-PERIOD 	        >BODY , 	
( 119)  '	IMEAN-PERIOD 	        >BODY , 	
( 120)  '	MIN-SET-FREQ            >BODY , 		

HERE eng-log-params-int4 - 4/ EQU  eng-log-params-int4-size 	 



( PARAMS FLOATS - GROUP # 1)

HERE EQU eng-log-params-float1 	    ( group 1 )

( 0 )   '	MEGAMPFACTOR 	        >BODY ,   ( 0 )
( 1 )   '	VOLTDELAY 		        >BODY , 	
( 2 )   '	LOVOLTLIMIT 	        >BODY , 	
( 3 )   '	LOAMPLIMIT 		        >BODY , 		
( 4 )   '	HIAMPLIMIT 		        >BODY , 		
( 5 )   '	DUMPWEIGHT 		        >BODY , 	
( 6 )   '	GEARFACTOR 		        >BODY , 		
( 7 )   '	BURNRATE 		        >BODY , 		
( 8 )   '	BACKEMF 		        >BODY , 	
( 9 )   '	RESGAMMA1 		        >BODY , 	
( 10)   '	RESGAMMA2 		        >BODY ,   ( 10 )
( 11)   '	RESGAMMA3 		        >BODY , 		
( 12)   '	MINSLOPE 		        >BODY , 	
( 13)   '	MAXSLOPE 		        >BODY , 	
( 14)   '	SLOPEGAMMA1 	        >BODY , 	
( 15)   '	SLOPEGAMMA2 	        >BODY , 	
( 16)   '	SLOPEGAMMA3 	        >BODY , 	
( 17)   '	BASERESTARGET 	        >BODY , 	
( 18)   '	AVCBAND 		        >BODY , 	
( 19)   '	AVCRAISETIME 	        >BODY , 	
( 20)   '	AVCLOWERTIME 	        >BODY ,   ( 20 )
( 21)   '	LORESLIMIT 		        >BODY , 		
( 22)   '	HIRESLIMIT 		        >BODY , 	
( 23)   '	MANHIVLIM 		        >BODY , 	
( 24)   '	MANLOVLIM 		        >BODY , 	
( 25)   '	MANHIACDLIM 	        >BODY , 	
( 26)   '	MANLOACDLIM 	        >BODY , 	
( 27)   '	BASEACDTARG+ACDOS       >BODY , 		
( 28)   '	ACDBAND 		        >BODY , 	
( 29)   '	MINACDLIMIT 	        >BODY , 	
( 30)   '	MAXACDLIMIT 	        >BODY , ( 30 )

HERE eng-log-params-float1 - 4/ EQU eng-log-params-float1-size 

 
HERE EQU eng-log-params-float2	    ( group 1 )

( 31)   '	BACKUPRESTARGET         >BODY ,   ( 0 )
( 32)   '	AEVOLTAGE 		        >BODY , 	
( 33)   '	MANUALAELIMIT 	        >BODY , 	
( 34)   '	INOM 		            >BODY , 		
( 35)   '	NOMCE  			        >BODY , 		
( 36)   '	AEPMAXSLOPE 	        >BODY , 	
( 37)   '	MILDLEVEL 		        >BODY , 		
( 38)   '	SEVERELEVEL 	        >BODY , 		
( 39)   '	BASESEARCHSLOPE         >BODY , 	
( 40)   '	TARGETSEARCHSLOPE       >BODY , 	
( 41)   '	SRCHACDOFFSET 	        >BODY ,   ( 10 )
( 42)   '	CRITSLOPE 		        >BODY , 		
( 43)   '	TAPACDOFFSET 	        >BODY , 	
( 44)   '	SETACDOFFSET 	        >BODY , 	
( 45)   '	FEEDFACTOR 		        >BODY , 	
( 46)   '	HIFEEDPCT 		        >BODY , 	
( 47)   '	LOFEEDPCT 		        >BODY , 	
( 48)   '	ACDRAISETIME 	        >BODY , 	
( 49)   '	ACDLOWERTIME 	        >BODY , 	
( 50)   '	AETERMLIMIT 	        >BODY , 	
( 51)   '	AETERMBAND 		        >BODY ,   ( 20 )
( 52)   '	TVCRESOFFSET 	        >BODY , 		
( 53)   '	MAXTVCRES 		        >BODY , 	
( 54)   '	MAXVALIDELTA 	        >BODY , 	
( 55)   '	RICHSLOPELIMIT 	        >BODY , 	
( 56)   '	MAXVALIDSTEP 	        >BODY , 	
( 57)   '	DR1 		            >BODY , 	
( 58)   '	DR2 		            >BODY , 		
( 59)	 '	DR3 		            >BODY , 	
( 60)	 '	DR4 		            >BODY , 	
( 61)	 '	DR5 		            >BODY , ( 30 )

HERE eng-log-params-float2 - 4/ EQU eng-log-params-float2-size 
 

HERE EQU eng-log-params-float3 	    ( group 1 )

( 62)	 '	DIFEEDMAX 		        >BODY ,   ( 0 )
( 63)	 '	MINACDALARM 	        >BODY , 	
( 64)	 '	MAXXSORE 		        >BODY , 	
( 65)	 '	SPAREF[1] 		        >BODY , 		
( 66)	 '	SPAREF[2] 		        >BODY , 		
( 67)	 '	SPAREF[3] 		        >BODY , 	
( 68)	 '	SPAREF[4] 		        >BODY , 		
( 69)	 '	SPAREF[5] 		        >BODY , 		
( 70)	 '	SPAREF[6] 		        >BODY , 	
( 71)	 '	T2-FEED 	            >BODY , 	
( 72)	 '	T2-QINTEGRAL 	        >BODY ,   ( 10 )
( 73)	 '	T2-SETTING 		        >BODY , 		
( 74)	 '	T2-ADDITIONS 	        >BODY , 	
( 75)	 '	ALPHA-ANTICIPATION      >BODY , 	
( 76)	 '	ALF3-PER-TONNE 	        >BODY , 	
( 77)	 '	ALPHA-ADDN 		        >BODY , 	
( 78)	 '	ALPHA-AE 		        >BODY , 	
( 79)	 '	ALPHA-FEED 		        >BODY , 	
( 80)	 '	ALPHA-SET 		        >BODY , 	
( 81)	 '	ANODE-VOL 		        >BODY , 	
( 82)	 '	CE 		                >BODY ,   ( 20 )
( 83)	 '	CRY-PER-TONNE 	        >BODY , 		
( 84)	 '	MAX-R-CHANGE 	        >BODY , 	
( 85)   '	MAX-R-TARGET 	        >BODY , 	
( 86)   '	MAX-Q-TARGET 	        >BODY , 	
( 87)   '	MIN-CALC-VOLTS 	        >BODY , 	
( 88)   '	MIN-R-TARGET 	        >BODY , 	
( 89)   '	MIN-Q-TARGET 	        >BODY , 		
( 90)   '	P.NO-UNSCHED-SET        >BODY , 	
( 91)	 '	Q-INTEGRAL-MAX 	        >BODY , 	
( 92)	 '	Q-INTEGRAL-MIN 	        >BODY ,   ( 30 )
( 93)	 '  Q-TARGET 		        >BODY , 	
( 94)   '  REXT 		            >BODY , 	
( 95)   '  Q-INTEGRAL 		        >BODY , 

HERE eng-log-params-float3 - 4/ EQU eng-log-params-float3-size 



( DYNAMIC INTS   - GROUP # 2 	  )    

HERE EQU eng-log-dynamic-int1 	    ( group 2 )

( 0 )  '	 PCNUMBER 		        >BODY ,   ( 0 )
( 1 )  '	 HOURS 		            >BODY , 	
( 2 )  '	 MINUTES 		        >BODY , 	    
( 3 )  '	 SECONDS 		        >BODY , 		    
( 4 )  '	 HIVOLTAGE 		        >BODY , 		
( 5 )  '	 COUNTLOVOLT 	        >BODY , 		   
( 6 )  '	 COUNTIFAULT 	        >BODY , 			   
( 7 )  '	 COUNTLINEOUT 	        >BODY , 		
( 8 )  '	 COUNTVALID 		    >BODY , 	
( 9 )  '	 LAMPS-FLAGS  	        >BODY , 	
( 10)  '	 OUTPUTS 		        >BODY ,   ( 10 )    
( 11)  '	 JACKOUTS 		        >BODY , 		
( 12)  '	 PORT0 		            >BODY , 	
( 13)  '	 LASTPORT0 		        >BODY , 	
( 14)  '	 PORT1 		            >BODY , 	
( 15)  '	 LASTPORT1 		        >BODY , 	
( 16)  '	 OUTIMER 		        >BODY , 	    
( 17)  '	 MOTORTIMER 		    >BODY , 	
( 18)  '	 JACKTIMER 		        >BODY , 	
( 19)  '	 SHAFTCOUNTER 	        >BODY , 	
( 20)  '	 SAVSHAFTCOUNTER        >BODY ,   ( 20 )	   
( 21)  '	 COUNTBS 		        >BODY , 		    
( 22)  '	 BSDELAY 		        >BODY , 	    
( 23)  '	 COUNTBSBREAK 	        >BODY , 	
( 24)  '	 COUNTBSTRIES 	        >BODY , 	
( 25)  '	 NBRKS 		            >BODY , 	
( 26)  '	 NDUMPS 		        >BODY , 	
( 27)  '	 FEEDSEQUENCE 	        >BODY , 		
( 28)  '	 FEEDELAY 		        >BODY , 	
( 29)  '	 FDUMPS 	    	    >BODY , 	
( 30)  '	 IFEED 		            >BODY ,   ( 30 )

HERE eng-log-dynamic-int1 - 4/ EQU eng-log-dynamic-int1-size 	


HERE EQU eng-log-dynamic-int2 	    ( group 2 )

( 31)  '	 COUNTMILD 		        >BODY ,   ( 0 )
( 32)  '	 COUNTSEVERE 	        >BODY , 		   
( 33)  '	 ONSEVERETIMER 	        >BODY , 	
( 34)  '	 TCONSECRAISES 	        >BODY , 		
( 35)  '	 TCONSECLOWERS 	        >BODY , 		
( 36)  '	 COUNTAEVOLT 	        >BODY , 		   
( 37)  '	 MANAETIMER 		    >BODY , 		
( 38)  '	 AESPERHOUR 		    >BODY , 		
( 39)  '	 AES24HR 		        >BODY , 	    
( 40)  '	 STABILTIMER 	        >BODY , 		   
( 41)  '	 TAPTIMER 		        >BODY ,   ( 10 )
( 42)  '	 COUNTMAXDUMPS 	        >BODY , 		
( 43)  '	 SETIMER 		        >BODY , 	    
( 44)  '	 SV0 		            >BODY , 	    
( 45)  '	 SEARCHINITIMER 	    >BODY , 	
( 46)  '	 WHENSEARCH 		    >BODY , 	
( 47)  '	 TIMESEARCH 		    >BODY , 	
( 48)  '	 BEAMRAISETIMER 	    >BODY , 	
( 49)  '	 MESSAGE 		        >BODY , 	    
( 50)  '	 RESETS 		        >BODY , 	
( 51)  '	 TLEDS 		            >BODY ,   ( 20 )
( 52)  '	 BIT 		            >BODY , 		    
( 53)  '	 EVENT1 		        >BODY , 	
( 54)  '	 EVENT2 		        >BODY , 	
( 55)  '	 EVENT3 		        >BODY , 	
( 56)  '	 EVENT4 		        >BODY , 	
( 57)  '	 EVENT5 		        >BODY , 	
( 58)  '	 EVENT6 		        >BODY , 		
( 59)  '	 SAVEVENTS[1] 	        >BODY , 	
( 60)  '	 SAVEVENTS[2] 	        >BODY , 	
( 61)  '	 SAVEVENTS[3] 	        >BODY , ( 30 )

HERE eng-log-dynamic-int2 - 4/ EQU eng-log-dynamic-int2-size  


HERE EQU eng-log-dynamic-int3 	    ( group 2 )

( 62)  '    SAVEVENTS[4] 	        >BODY ,   ( 0 )
( 63)  '	 SAVEVENTS[5] 	        >BODY , 	
( 64)  '	 SAVEVENTS[6] 	        >BODY , 	
( 65)  '	 FCOM 		            >BODY , 		
( 66)  '	 FTOUCH 		        >BODY , 		
( 67)  '	 FDOSEC 		        >BODY , 	
( 68)  '	 FDOMIN 		        >BODY , 		
( 69)  '	 FDOTENMIN 	            >BODY , 		
( 70)  '	 FDOHR 		            >BODY , 	
( 71)  '	 ASEARCH 	            >BODY , 	  
( 72)  '	 FLAG-SPARE   	        >BODY ,   ( 10 )
( 73)  '	 ADINDEX 		        >BODY , 		  
( 74)  '	 MVINDEX 		        >BODY , 	  
( 75)  '	 SLOPEDELAY 		    >BODY , 	
( 76)  '	 NSUMMINV 		        >BODY , 	
( 77)  '	 NSUMMINI 		        >BODY , 	
( 78)  '	 NSUMMINACD 		    >BODY , 	
( 79)  '	 NSUMMINSLOPE 	        >BODY , 	
( 80)  '	 TIMESINCELASTSEARCH    >BODY , 	
( 81)  '	 ACDRAMPONTIMER  	    >BODY , 	  
( 82)  '	 ACDHOLDTIMER 	        >BODY ,   ( 20 )
( 83)  '	 ACDRAMPOFFTIMER 	    >BODY , 		  
( 84)  '	 SRCHFEEDTIMER 	        >BODY , 	
( 85)  '	 PINDEX 		        >BODY , 	
( 86)  '	 COUNTAEP 		        >BODY , 	
( 87)  '	 NSUMAMPSH 		        >BODY , 	
( 88)  '	 ENDPOINT 		        >BODY , 	
( 89)  '	 NSETTING 		        >BODY , 		
( 90)  '	 MANAEDELAY 		    >BODY , 	
( 91)  '	 ADJTIME 		        >BODY , 	  
( 92)  '	 UHBORE-OLD 		    >BODY , ( 30 )
( 93)  '	 SUMDUMPS 		        >BODY ,
( 94)  '    TIMENOCOMMS 		    >BODY ,

HERE eng-log-dynamic-int3 - 4/ EQU eng-log-dynamic-int3-size  


HERE EQU eng-log-dynamic-int4 	    ( group 2 )

( 95)  '	 AEPDELAY  		        >BODY ,  
( 96)  '	 HB-NSETTING 		    >BODY , 	
( 97)  '	 ADDITIONS-NSETTING     >BODY , 	
( 98)  '	 DATA-COUNT 		    >BODY , 	
( 99)  '	 N-ANODES-SET 	        >BODY , 	
( 100) '	 N-ANODES-SET-PREV      >BODY , 	
( 101) '	 SUM-N-TAPS 		    >BODY , 	
( 102) '	 SUM-N-TAPS-PREV 	    >BODY , 	
( 103) '	 TENMINUTES 		    >BODY , 	
( 104) '	 TAPSW 		            >BODY , 	
( 105) '	 SETSW 		            >BODY ,  
( 106) '	 N-AVG-ACD 		        >BODY , 	
( 107) '	 N-AVG-HB 		        >BODY , 	
( 108) '	 N-CE-EFFECT-FEED       >BODY , 	

HERE eng-log-dynamic-int4 - 4/ EQU eng-log-dynamic-int4-size  
       	                        
( DYNAMIC-FLOAT   GROUP 3 )


HERE EQU eng-log-dynamic-float1 	    ( group 3 )

( 0 )  '	DEVIATION 		        >BODY ,  
( 1 )  '	PRES 		            >BODY , 	
( 2 )  '	PRES1 		            >BODY , 	
( 3 )  '	PRES2 		            >BODY , 	
( 4 )  '	PSLOPE 		            >BODY , 	
( 5 )  '	PSLOPE1 		        >BODY , 	
( 6 )  '	PSLOPE2 		        >BODY , 	
( 7 )  '	HIFRANGE 		        >BODY , 	
( 8 )  '	LOFRANGE 		        >BODY , 	
( 9 )  '	MEANHIFRNOISE 	        >BODY , 	
( 10)  '	MEANLOFRNOISE 	        >BODY ,  
( 11)  '	OFFSETACD 		        >BODY , 	
( 12)  '   SUMAEVOLT 		        >BODY , 	
( 13)  '   SUMAEAMP 		        >BODY , 	
( 14)  '	AVGAEVOLT 		        >BODY , 	
( 15)  '	AVGAEAMP 		        >BODY ,  
( 16)  '	AEDUR 	                >BODY , 	
( 17)  '	VAE 		            >BODY , 	
( 18)  '	D.PCTAEHIV 		        >BODY , 	
( 19)  '	SUMKWS 		            >BODY , 	
( 20)  '	NKWS 		            >BODY , 	
( 21)  '	HRSECS 		            >BODY , 	
( 22)  '	KWH24H  		        >BODY , 	
( 23)  '	SUMKWH24H 		        >BODY , 	
( 24)  '	SUMAMP24HRS 	        >BODY , 	
( 25)  '	SUMMINV 		        >BODY ,  
( 26)  '	SUMMINI 		        >BODY , 	
( 27)  '	SUMMINACD 		        >BODY , 	
( 28)  '	SUMMINSLOPE 		    >BODY , 	
( 29)  '	VOLTS1MIN  		        >BODY , 	
( 30)  '	AMPS1MIN  		        >BODY ,  

HERE eng-log-dynamic-float1 - 4/ EQU eng-log-dynamic-float1-size  


HERE EQU eng-log-dynamic-float2 	    ( group 3 )

( 31)  '	ACD1MIN  		        >BODY , 	
( 32)  '	SLOPE1MIN  		        >BODY , 	
( 33)  '	ALF3-ADDNS     	        >BODY , 	
( 34)  '	CRYADDNS 		        >BODY , 	
( 35)  '	RAMPONINC 		        >BODY , 	
( 36)  '	RAMPOFFDEC 		        >BODY , 	
( 37)  '	SUMAMPSH 		        >BODY , 	
( 38)  '	CFEED  			        >BODY , 	
( 39)  '	HBORE 		            >BODY , 	
( 40)  '	ACDOFFSET 		        >BODY ,  
( 41)  '	DELTARES 		        >BODY , 	
( 42)  '	STARTRES 		        >BODY , 	
( 43)  '	STEPRES 		        >BODY , 	
( 44)  '	SAVERES[0] 		        >BODY , 	
( 45)  '   SAVERES[1] 		        >BODY ,  
( 46)  '   SAVERES[2] 		        >BODY , 	
( 47)  '	SAVERES[3] 		        >BODY , 	
( 48)  '	SAVERES[4] 		        >BODY , 	
( 49)  '	IFEED-ONEMIN[0] 	    >BODY , 	
( 50)  '	IFEED-ONEMIN[1] 	    >BODY , 	
( 51)  '	IFEED-ONEMIN[2] 	    >BODY , 	
( 52)  '	IFEED-ONEMIN[3] 	    >BODY , 	
( 53)  '	IFEED-ONEMIN[4] 	    >BODY , 	
( 54)  '	IFEED-ONEMIN[5] 	    >BODY , 	
( 55)  '	IFEED-ONEMIN[6] 	    >BODY ,  
( 56)  '	IFEED-ONEMIN[7] 	    >BODY , 	
( 57)  '	IFEED-ONEMIN[8] 	    >BODY , 	
( 58)  '	IFEED-ONEMIN[9] 	    >BODY , 	
( 59)  '	UHBORE 		            >BODY , 	
( 60)  '	HEAT-ANTICIPATION       >BODY ,  

HERE eng-log-dynamic-float2 - 4/ EQU eng-log-dynamic-float2-size


HERE EQU eng-log-dynamic-float3 	    ( group 3 )

( 61)  '	SUM-AL2O3-ADDITION      >BODY , 	
( 62)  '	SUM-ALF3-ADDITION       >BODY , 	
( 63)  '	SUM-CRY-ADDITION        >BODY , 	
( 64)  '	SUM-AL2O3-CONSUM        >BODY , 	
( 65)  '	SUM-UMORE 		        >BODY , 	
( 66)  '	SUM-TOTALORE 	        >BODY , 	
( 67)  '	PREV-SUM-TOTALORE       >BODY , 	
( 68)  '	SUM-AVG-SHIFT-CE        >BODY , 	
( 69)  '	WT-AL2O3-ACCUM 	        >BODY , 	
( 70)  '	HB-ALF3ADDNS 	        >BODY ,  
( 71)  '	HB-CRYADDNS 		    >BODY , 	
( 72)  '	P.TOTALORE 		        >BODY , 	
( 73)  '	TOTAL-UMORE 		    >BODY , 	
( 74)  '	P-FEED-TOTAL 	        >BODY , 	
( 75)  '	P-SETTING-TOTAL 	    >BODY ,  
( 76)  '	P-ADDITIONS-TOTAL       >BODY , 	
( 77)  '	P-REACTION 	            >BODY , 	
( 78)  '	P-AE 		            >BODY , 	
( 79)	'   NO-UNSCHED-SET 	        >BODY , 	
( 80)	'	P-CELL 		            >BODY , 	
( 81)	'	P-ABSORB 	            >BODY , 	
( 82)	'	Q-AVAIL 		        >BODY , 	
( 83)	'	Q-DELTA 		        >BODY , 	
( 84)	'	P-FEED 		            >BODY , 	
( 85)	'	P-SETTING 		        >BODY ,  
( 86)	'	P-ADDITIONS 		    >BODY , 	
( 87)	'	P-FEED-OLD 		        >BODY , 	
( 88)	'	P-SETTING-OLD 	        >BODY , 	
( 89)	'	P-ADDITIONS-OLD 	    >BODY , 	
( 90)	'	P-REACTION-AVG 	        >BODY ,  

HERE eng-log-dynamic-float3 - 4/ EQU eng-log-dynamic-float3-size  
       

HERE EQU eng-log-dynamic-float4 	    ( group 3 )

( 91)	'	P-FEED-AVG 		        >BODY , 	
( 92)	'	P-SETTING-AVG 	        >BODY , 	
( 93)	'	P-ADDITIONS-AVG 	    >BODY , 	
( 94)	'	I-MEAN 		            >BODY , 	
( 95)	'	R-MEAN 		            >BODY , 	
( 96)	'	R-TARGET 		        >BODY , 	
( 97)  '	ADDITIONS-ALF3ADDNS     >BODY , 	
( 98)	'	ADDITIONS-CRYADDNS      >BODY , 	
( 99)  '	PC-HBORE 		        >BODY , 	
( 100) '	PC-UHBORE 		        >BODY ,  
( 101)	'	P-INTEGRAL 		        >BODY , 	
( 102)	'	P-SETTING-TRANSFER      >BODY , 	
( 103)	'	P-ADDITIONS-TRANSFR     >BODY , 	
( 104)	'	P-FEED-TRANSFER 	    >BODY , 	
( 105)	'	PERCNT-THEO-FDRATE      >BODY ,  
( 106)	'	AVG-SHIFT-CE-PREV       >BODY , 	
( 107)	'	WT-SHIFT-AL2O3 	        >BODY , 	
( 108)	'	WT-SHIFT-AL2O3-PREV     >BODY , 	
( 109)	'	CE-EFFECT-FEED 	        >BODY , 	
( 110)	'	CE-EFFECT-FEED-PREV     >BODY , 	
( 111) '   AVG-GOODSEARCH 	        >BODY , 	
( 112) '   AVG-GOODSEARCH-PREV     >BODY , 	
( 113) '	OTHER-SHIFT-ADDNS       >BODY , 	
( 114) '	OTH-SHFT-ADDNS-PRE      >BODY , 	
( 115) '	AVG-RES 		        >BODY ,  
( 116)	'	AVG-RES-PREV 	        >BODY , 	
( 117)	'	AVG-RTARG 		        >BODY , 	
( 118)	'	AVG-RTARG-PREV 	        >BODY , 	
( 119)	'	AVG-ACD 		        >BODY , 	
( 120)	'	AVG-ACD-PREV 	        >BODY ,  

HERE eng-log-dynamic-float4 - 4/ EQU eng-log-dynamic-float4-size 


HERE EQU eng-log-dynamic-float5 	    ( group 3 )

( 121)	'	AVG-AVAIL 		        >BODY , 	
( 122)	'	AVG-AVAIL-PREV 	        >BODY , 	
( 123)	'	AVG-QTARG 		        >BODY , 	
( 124)	'	AVG-QTARG-PREV 	        >BODY , 	
( 125)	'	AVG-QDELTA 		        >BODY , 	
( 126)	'	AVG-QDELTA-PREV 	    >BODY , 	
( 127)	'	AVG-QINTEGRAL 	        >BODY , 	
( 128)	'	AVG-QINTEGRAL-PREV      >BODY , 	
( 129)	'	AVG-SHIFT-CE 	        >BODY , 	
( 130)	'	P-BACKGROUND 	        >BODY ,  
( 131)	'	DQ-BACKGROUND 	        >BODY , 	
( 132)	'	Q-BACKGROUND 	        >BODY , 	
( 133)	'	R-DELTA 		        >BODY , 	
( 134)	'	SUMACD 		            >BODY , 	
( 135)	'	SUMAVAIL 		        >BODY ,  
( 136)	'	SUMGOODSEARCH 	        >BODY , 	
( 137)	'	SUMQDELTA 		        >BODY , 	
( 138)	'	SUMQINTEGRAL 	        >BODY , 	
( 139)	'	SUMQTARG 		        >BODY , 	
( 140)	'	P.SUMRES		        >BODY , 	
( 141)	'	SUMRTARG 		        >BODY , 	
( 142)	'	SUM-AVG-ACD 		    >BODY , 	
( 143)	'	SUM-AVG-AVAIL 	        >BODY , 	
( 144) '   SUM-AVG-GOODSEARCH      >BODY , 	
( 145) '   SUM-AVG-QDELTA 	        >BODY ,  
( 146) '	SUM-AVG-QINTEGRAL       >BODY , 	
( 147)	'	SUM-AVG-QTARG 	        >BODY , 	
( 148)	'	SUM-AVG-RES 		    >BODY , 	
( 149)	'	SUM-AVG-RTARG 	        >BODY , 	
( 150)	'	PREV-BASERESTARGET      >BODY , 	
( 151)	'	QINTEGRAL-DECAY 	    >BODY , 	

HERE eng-log-dynamic-float5 - 4/ EQU eng-log-dynamic-float5-size  

       
( ENGLOG INTS  - GROUP # 4	 )

HERE EQU eng-log-englog-int 	    ( group 4 )
                                           
( 0 )   '	AVCDELAY 		        >BODY , 	
( 1 )   '	ACDCDELAY  		        >BODY , 	
( 2 )   '	MOVEMENT 		        >BODY , 	
( 3 )   '	TIMELASTRAISE  	        >BODY , 	
( 4 )   '	WHENLASTRAISE  	        >BODY , 	
( 5 )   '	TIMELASTLOWER  	        >BODY , 	
( 6 )   '	WHENLASTLOWER  	        >BODY , 	
( 7 )   '	FEEDTIME 		        >BODY , 	
( 8 )   '	FEEDTIMER               >BODY , 	
( 9 )   '	TEORDE 		            >BODY , 	
( 10)   '	AETIMER  		        >BODY , 	
( 11)   '	AEHIVOLTIME 		    >BODY , 	
( 12)   '	RANGEDELAY 		        >BODY , 	
( 13)   '	NOISEDELAY 		        >BODY , 	
( 14)   '	NOISEBITS 		        >BODY , 	
( 15)   '	SEARCHTIMER  	        >BODY , 	
( 16)   '	PCFLAGS  		        >BODY , 	
( 17)   '	VOLTFLAGS  		        >BODY , 	
( 18)   '	FEEDFLAGS  		        >BODY , 	
( 19)   '	SLOPETIME 		        >BODY , 	
( 20)   '  FILTERTIME 		        >BODY , 	
( 21)   '  SHAFTIME 		        >BODY , 	
( 22)   '	SRCHWAIT 		        >BODY , 	

HERE eng-log-englog-int - 4/ EQU eng-log-englog-int-size    

                                   	
( ENGLOG FLOATS  - GROUP # 5 	 )  	
                                   	
HERE EQU eng-log-englog-float 

( 0 )   '	VOLTS   		        >BODY , 	
( 1 )   '	E.MEGAMP   	            >BODY , 	
( 2 )   '	RESISTANCE    	        >BODY , 	
( 3 )   '	RES1 		            >BODY , 	
( 4 )   '	RES2 		            >BODY , 	
( 5 )   '	SMOOTHRES  		        >BODY , 	
( 6 )   '	RESTARGET  		        >BODY , 	
( 7 )   '	RESDEVIATION 	        >BODY , 	
( 8 )   '	ACDTARGET 		        >BODY , 	
( 9 )   '	ACDDEVIATION 	        >BODY , 	
( 10)   '	ACD  			        >BODY , 	
( 11)   '	SLOPE 		            >BODY , 	
( 12)   '	SLOPE1 		            >BODY , 	
( 13)   '	SLOPE2 		            >BODY , 	
( 14)   '	SMOOTHSLOPE  	        >BODY , 	
( 15)   '	MINRES 		            >BODY , 	
( 16)   '	MAXRES 		            >BODY , 	
( 17)   '	MINRES1 		        >BODY , 	
( 18)   '	MAXRES1 		        >BODY , 	
( 19)   '	HIFRNOISE  		        >BODY , 	
( 20)   '	LOFRNOISE  		        >BODY , 	
( 21)   '	MAXAEVOLT 		        >BODY , 	
( 22)   '	AEKWH 		            >BODY , 	
( 23)   '	BASELEVELRES  	        >BODY , 	
( 24)   '	SLOPEBASELEVEL 	        >BODY , 	
( 25)   '	FPCT  			        >BODY , 	
( 26)   '  SUMFPCT 		        >BODY , 	
( 27)   '  NFPCT 		            >BODY , 	
( 28)   '	FPCT1H  		        >BODY , 	
( 29)   '	FPCT24H  		        >BODY , 	
( 30)   '	UMFPCT24H 		        >BODY , 	

HERE eng-log-englog-float - 4/ EQU eng-log-englog-float-size


( DATALOG INTS  - GROUP # 6	   )

HERE EQU eng-log-datalog-int 	    ( group 6 )
       
( 0 )   '	NAES 		            >BODY , 	
( 1 )   '	NMANAES 		        >BODY , 	
( 2 )   '	NSEARCHAES 		        >BODY , 	
( 3 )   '	NSEARCH 		        >BODY , 	
( 4 )   '	COUNTRAISES 		    >BODY , 	
( 5 )   '	TIMERAISES 		        >BODY , 	
( 6 )   '	COUNTLOWERS 		    >BODY , 	
( 7 )   '	TIMELOWERS 		        >BODY , 	
( 8 )   '	HOURSNOAE 		        >BODY , 	
( 9 )   '	TIMEAEHIVOLT 	        >BODY , 	
( 10)   '	NMANRAISE 		        >BODY , 	
( 11)   '	TMANRAISE 		        >BODY , 	
( 12)   '	NMANLOWER 		        >BODY , 	
( 13)   '	TMANLOWER 		        >BODY , 	
( 14)   '	NSUMNOISES 		        >BODY , 	
( 15)   '	NSEARCHTIME 		    >BODY , 	
( 16)   '	TIMEPOTOUT 		        >BODY , 	
( 17)   '	TMAN 		            >BODY , 	
( 18)   '	TOFFLINE 		        >BODY , 	
                                   
HERE eng-log-datalog-int - 4/ EQU eng-log-datalog-int-size  


( DATALOG FLOATS  - GROUP # 7 	   )

HERE EQU eng-log-datalog-float 	    ( group 7 )
( 0 )   '	NVOLTS 		            >BODY , 	
( 1 )   '  MEGAMP  			    >BODY , 	
( 2 )   '  SUMMEGAMP 		        >BODY , 	
( 3 )   '	NSUMRES 		        >BODY , 	
( 4 )   '	NRESTARGET 		        >BODY , 	
( 5 )   '	SUMSEARCHTIME 	        >BODY , 	
( 6 )   '	SSSEARCHTIME 	        >BODY , 	
( 7 )   '	SUMAEKWH 		        >BODY , 	
( 8 )   '	SUMAEVOLTMAX 	        >BODY , 	
( 9 )   '	SUMAEDUR 		        >BODY , 	
( 10)   '	SUMKWH 		            >BODY , 	
( 11)   '	KWSECS 		            >BODY , 	
( 12)   '	LOGSECS 		        >BODY , 	
( 13)   '	AMP24HRS 		        >BODY , 	
( 14)   '	SUMVOLTS 		        >BODY , 	
( 15)   '	SUMRES 		            >BODY , 	
( 16)   '	SUMRESTARGET 	        >BODY , 	
( 17)   '	TOTALORE 		        >BODY , 	
( 18)   '	MANORE 		            >BODY , 	
( 19)   '	ORE24HRS 		        >BODY , 	
( 20)   '	SUMHINOISE 		        >BODY , 	
( 21)   '	SUMLONOISE 		        >BODY , 	
( 22)   '	SUMVAE 		            >BODY , 	
( 23)   '	PCTAEHIV 		        >BODY , 	
       
HERE eng-log-datalog-float - 4/ EQU eng-log-datalog-float-size  

( TABLE USED BY ENG LOG DISPLAY TO SELECT ACTIVE DISPLAY GROUP )
EVEN

HERE EQU eng-logs-table

ENG-LOG1                 ,     ENG-LOG1-SIZE                ,   ( ENGLOG #1 )
ENG-LOG-PARAMS-INT1      ,     ENG-LOG-PARAMS-INT1-SIZE 	 ,   ( GROUP 0 )
ENG-LOG-PARAMS-INT2      ,     ENG-LOG-PARAMS-INT2-SIZE 	 ,   ( GROUP 0 )
ENG-LOG-PARAMS-INT3      ,     ENG-LOG-PARAMS-INT3-SIZE 	 ,   ( GROUP 0 )
ENG-LOG-PARAMS-INT4      ,     ENG-LOG-PARAMS-INT4-SIZE 	 ,   ( GROUP 0 )
ENG-LOG-PARAMS-FLOAT1    ,     ENG-LOG-PARAMS-FLOAT1-SIZE 	 ,   ( GROUP 1 )
ENG-LOG-PARAMS-FLOAT2    ,     ENG-LOG-PARAMS-FLOAT2-SIZE 	 ,   ( GROUP 1 )
ENG-LOG-PARAMS-FLOAT3    ,     ENG-LOG-PARAMS-FLOAT3-SIZE 	 ,   ( GROUP 1 )
ENG-LOG-DYNAMIC-INT1     ,     ENG-LOG-DYNAMIC-INT1-SIZE 	 ,   ( GROUP 2 )
ENG-LOG-DYNAMIC-INT2     ,     ENG-LOG-DYNAMIC-INT2-SIZE 	 ,   ( GROUP 2 )
ENG-LOG-DYNAMIC-INT3     ,     ENG-LOG-DYNAMIC-INT3-SIZE 	 ,   ( GROUP 2 )
ENG-LOG-DYNAMIC-INT4     ,     ENG-LOG-DYNAMIC-INT4-SIZE 	 ,   ( GROUP 2 )
ENG-LOG-DYNAMIC-FLOAT1   ,     ENG-LOG-DYNAMIC-FLOAT1-SIZE  ,   ( GROUP 3 )
ENG-LOG-DYNAMIC-FLOAT2   ,     ENG-LOG-DYNAMIC-FLOAT2-SIZE  ,   ( GROUP 3 )
ENG-LOG-DYNAMIC-FLOAT3   ,     ENG-LOG-DYNAMIC-FLOAT3-SIZE  ,   ( GROUP 3 )
ENG-LOG-DYNAMIC-FLOAT4   ,     ENG-LOG-DYNAMIC-FLOAT4-SIZE  ,   ( GROUP 3 )
ENG-LOG-DYNAMIC-FLOAT5   ,     ENG-LOG-DYNAMIC-FLOAT5-SIZE  ,   ( GROUP 3 )
ENG-LOG-ENGLOG-INT       ,     ENG-LOG-ENGLOG-INT-SIZE 	 ,   ( GROUP 4 )
ENG-LOG-ENGLOG-FLOAT     ,     ENG-LOG-ENGLOG-FLOAT-SIZE 	 ,   ( GROUP 5 )
ENG-LOG-DATALOG-INT      ,     ENG-LOG-DATALOG-INT-SIZE 	 ,   ( GROUP 6 )
ENG-LOG-DATALOG-FLOAT    ,     ENG-LOG-DATALOG-FLOAT-SIZE 	 ,   ( GROUP 7 )

HERE eng-logs-table - 8 / EQU eng-logs-table-size

HEX
( PAGE TABLE FOR OLD SYSTEM WITH NEXT PAGE BUTTONS )

HERE EQU pagetable
' HOMEPAGE	,	( HOME PAGE ) 
' PAGE4	,	( TEST DISPLAY FOR PAGE 4 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE8	,	( TEST DISPLAY FOR PAGE 8 )
' PAGE9	,	( TEST DISPLAY FOR PAGE 9 )
' PAGE9A	,	( TEST DISPLAY FOR PAGE 9A )
' PAGE10	,	( TEST DISPLAY FOR PAGE 10 - GRAPHICS )
HERE pagetable - 4/ 1+ EQU #pages


HEX EVEN
( ALARM FLAGS - WHERE, WHICH BIT AND THE MESSAGE TO PUKE OUT IF WE GOT ONE )

HERE EQU alarms
( FLAG PTR     BIT                 MESSAGE  )
0
1+ PCFLAGS    ,	AETFAIL    W,   ,C" A E Termination Failed"
1+ VOLTFLAGS  ,	RESLO      W,   ,C" Low Auto Voltage Ctrl Res"
1+ VOLTFLAGS  ,	RESHI      W,   ,C" High Auto Voltage Ctrl Res"
1+ FEEDFLAGS  ,	ACDHI      W,   ,C" High Anode/Cathode Distance"
1+ FEEDFLAGS  ,	ACDLO      W,   ,C" Low Anode/Cathode Distance"
1+ VOLTFLAGS  ,	XSNOISE	   W,   ,C" Excessive Noise "
1+ PCFLAGS    ,	MHIV       W,   ,C" High Resistance On Manual"
1+ PCFLAGS    ,	MLOV       W,   ,C" Low Resistance On Manual"
1+ VOLTFLAGS  ,	XSRAISE	   W,   ,C" Excessive Raises"
1+ VOLTFLAGS  ,	XSLOWER	   W,   ,C" Excessive Lowers"
1+ FEEDFLAGS  ,	BEAMSTUCK  W,   ,C" Stuck Beam"
1+ VOLTFLAGS  ,	MOTORTO    W,   ,C" Anode Motor Timeout"
1+ FEEDFLAGS  ,	LOAIR      W,   ,C" Low Air Pressure"
1+ VOLTFLAGS  ,	RSBEAM     W,   ,C" Beam Raising"
1+ DSPFLAGS   ,	COMFAIL    W,   ,C" Can't talk to PC"
1+ DSPFLAGS   ,	SCFAIL     W,   ,C" SC Comms Timeout"
1+ DSPFLAGS   ,	REQFAIL    W,   ,C" Can't Do Now"
EQU nalarms ( NUMBER OF ALARMS )

HERE EQU end-alarms

EVEN

HEX

: COMTBL   ( BUILD COMM TABLE INDEX OUT OF VARIABLE NAME )
   '  >BODY @             ( GET ADDRESS OF VARIABLE )
       DUP params-float <	   ( GROUP 0 )
       IF params-int - 4 / 0 
       ELSE
           DUP dynamic-int <	   ( GROUP 1 )
           IF params-float - 4 /  1
           ELSE
               DUP dynamic-float <	   ( GROUP 2 )
               IF dynamic-int - 4 / 2
               ELSE
                   DUP englog-int <	  ( GROUP 3 )
                   IF dynamic-float - 4 / 3
                   ELSE
                       DUP englog-float <	   ( GROUP 4 )
                       IF englog-int - 4 / 4
                       ELSE
                           DUP datalog-int <	   ( GROUP 5 )
                           IF englog-float - 4 / 5
                           ELSE
                               DUP datalog-float <	  ( GROUP 6 )
                               IF datalog-int - 4 / 6
                               ELSE                     
                                   DUP tc-vars  <       ( GROUP 7 )
                                   IF datalog-float - 4 / 7
                                   ELSE                    
                                       DUP tc-vars-end <   ( GROUP 8 )
                                       IF tc-vars - 4 / 8 
                                       ELSE DROP 0FF 0FF       ( FAILED )
                                       THEN
                                   THEN
                               THEN
                           THEN
                       THEN
                   THEN
               THEN
           THEN
       THEN
   C, C,  ( SAVE GROUP / ELEMENT INDEX INTO TABLE )
; IMMEDIATE

EVEN 

( COMMS - ENGINEERING LOG DATA REQUEST table )
HERE EQU eng-log-comm-tbl

COMTBL	VOLTS  				 
COMTBL	VOLTS1MIN 			 
COMTBL	MEGAMP 				 
COMTBL	AMPS1MIN 			 
COMTBL	KWH24H 				 
COMTBL	CFEED 				 
COMTBL	RESISTANCE 			 
COMTBL	SMOOTHRES 			 
COMTBL	SLOPE1MIN 			 
COMTBL	SMOOTHSLOPE 		 
COMTBL	LOFRNOISE 			 
COMTBL	HIFRNOISE 			 
COMTBL	WHENLASTLOWER 		 
COMTBL	TIMELASTLOWER 		 
COMTBL	WHENLASTRAISE 		 
COMTBL	TIMELASTRAISE 		 
COMTBL	RESTARGET 			 
COMTBL	BASELEVELRES 		 
COMTBL	ACD 				 
COMTBL	ACD1MIN 			 
COMTBL	BASEACDTARG+ACDOS 	 
COMTBL	ACDCDELAY 			 
COMTBL	FPCT 				 
COMTBL	FPCT1H 				 
COMTBL	FPCT24H 			 
COMTBL	FEEDTIMER 	         
COMTBL	SEARCHTIMER 		 
COMTBL	TIMESINCELASTSEARCH  
COMTBL	AETIMER 			 
COMTBL	NOMCE 				 
COMTBL	TIME.HRS 			 
COMTBL	TIME.MIN 			 
COMTBL	TIME.SEC 			 
COMTBL FEEDFLAGS
COMTBL VOLTFLAGS
COMTBL PCFLAGS
COMTBL SCFLAGS
COMTBL LAMPS-FLAGS
HERE EQU eng-log-comm-tbl-end




potvar-tbl-start                       CONSTANT POTVAR-TBL-START
params-int                             CONSTANT PARAMS-INT         
params-int-size                        CONSTANT PARAMS-INT-SIZE        
params-float                           CONSTANT PARAMS-FLOAT         
params-float-size                      CONSTANT PARAMS-FLOAT-SIZE                  
dynamic-int                            CONSTANT DYNAMIC-INT 
dynamic-int-size                       CONSTANT DYNAMIC-INT-SIZE 
dynamic-float                          CONSTANT DYNAMIC-FLOAT
dynamic-float-size                     CONSTANT DYNAMIC-FLOAT-SIZE
englog-int                             CONSTANT ENGLOG-INT 
englog-int-size                        CONSTANT ENGLOG-INT-SIZE 
englog-float                           CONSTANT ENGLOG-FLOAT 
englog-float-size                      CONSTANT ENGLOG-FLOAT-SIZE 
datalog-int                            CONSTANT DATALOG-INT 
datalog-int-size                       CONSTANT DATALOG-INT-SIZE 
datalog-float                          CONSTANT DATALOG-FLOAT 
datalog-float-size                     CONSTANT DATALOG-FLOAT-SIZE 
tc-vars                                CONSTANT TC-VARS         
tc-vars-end                            CONSTANT TC-VARS-END
potvar-tbl-end                         CONSTANT POTVAR-TBL-END        ( END OF POTVARS TABLE )
var-index-tbl                          CONSTANT VAR-INDEX-TBL 
var-index-tbl-size                     CONSTANT VAR-INDEX-TBL-SIZE 
eng-log1                               CONSTANT ENG-LOG1
eng-log1-size                          CONSTANT ENG-LOG1-SIZE
eng-log-params-int1 	                CONSTANT ENG-LOG-PARAMS-INT1 	  
eng-log-params-int1-size               CONSTANT ENG-LOG-PARAMS-INT1-SIZE
eng-log-params-int2                    CONSTANT ENG-LOG-PARAMS-INT2   
eng-log-params-int2-size 	            CONSTANT ENG-LOG-PARAMS-INT2-SIZE 	 
eng-log-params-int3                    CONSTANT ENG-LOG-PARAMS-INT3   
eng-log-params-int3-size 	            CONSTANT ENG-LOG-PARAMS-INT3-SIZE 	 
eng-log-params-int4                    CONSTANT ENG-LOG-PARAMS-INT4   
eng-log-params-int4-size 	            CONSTANT ENG-LOG-PARAMS-INT4-SIZE 	 
eng-log-params-float1                  CONSTANT ENG-LOG-PARAMS-FLOAT1 
eng-log-params-float1-size             CONSTANT ENG-LOG-PARAMS-FLOAT1-SIZE 
eng-log-params-float2                  CONSTANT ENG-LOG-PARAMS-FLOAT2 
eng-log-params-float2-size             CONSTANT ENG-LOG-PARAMS-FLOAT2-SIZE 
eng-log-params-float3                  CONSTANT ENG-LOG-PARAMS-FLOAT3 
eng-log-params-float3-size             CONSTANT ENG-LOG-PARAMS-FLOAT3-SIZE 
eng-log-dynamic-int1                   CONSTANT ENG-LOG-DYNAMIC-INT1  
eng-log-dynamic-int1-size 	            CONSTANT ENG-LOG-DYNAMIC-INT1-SIZE 	
eng-log-dynamic-int2                   CONSTANT ENG-LOG-DYNAMIC-INT2  
eng-log-dynamic-int2-size              CONSTANT ENG-LOG-DYNAMIC-INT2-SIZE  
eng-log-dynamic-int3                   CONSTANT ENG-LOG-DYNAMIC-INT3  
eng-log-dynamic-int3-size              CONSTANT ENG-LOG-DYNAMIC-INT3-SIZE  
eng-log-dynamic-int4                   CONSTANT ENG-LOG-DYNAMIC-INT4  
eng-log-dynamic-int4-size              CONSTANT ENG-LOG-DYNAMIC-INT4-SIZE  
eng-log-dynamic-float1                 CONSTANT ENG-LOG-DYNAMIC-FLOAT1
eng-log-dynamic-float1-size            CONSTANT ENG-LOG-DYNAMIC-FLOAT1-SIZE  
eng-log-dynamic-float2                 CONSTANT ENG-LOG-DYNAMIC-FLOAT2
eng-log-dynamic-float2-size            CONSTANT ENG-LOG-DYNAMIC-FLOAT2-SIZE
eng-log-dynamic-float3                 CONSTANT ENG-LOG-DYNAMIC-FLOAT3
eng-log-dynamic-float3-size            CONSTANT ENG-LOG-DYNAMIC-FLOAT3-SIZE  
eng-log-dynamic-float4                 CONSTANT ENG-LOG-DYNAMIC-FLOAT4 
eng-log-dynamic-float4-size            CONSTANT ENG-LOG-DYNAMIC-FLOAT4-SIZE 
eng-log-dynamic-float5                 CONSTANT ENG-LOG-DYNAMIC-FLOAT5
eng-log-dynamic-float5-size            CONSTANT ENG-LOG-DYNAMIC-FLOAT5-SIZE  
eng-log-englog-int                     CONSTANT ENG-LOG-ENGLOG-INT   
eng-log-englog-int-size                CONSTANT ENG-LOG-ENGLOG-INT-SIZE    
eng-log-englog-float                   CONSTANT ENG-LOG-ENGLOG-FLOAT 
eng-log-englog-float-size              CONSTANT ENG-LOG-ENGLOG-FLOAT-SIZE
eng-log-datalog-int                    CONSTANT ENG-LOG-DATALOG-INT  
eng-log-datalog-int-size               CONSTANT ENG-LOG-DATALOG-INT-SIZE  
eng-log-datalog-float                  CONSTANT ENG-LOG-DATALOG-FLOAT
eng-log-datalog-float-size             CONSTANT ENG-LOG-DATALOG-FLOAT-SIZE  
eng-logs-table                         CONSTANT ENG-LOGS-TABLE
eng-logs-table-size                    CONSTANT ENG-LOGS-TABLE-SIZE
pagetable                              CONSTANT PAGETABLE
#pages                                 CONSTANT #PAGES
alarms                                 CONSTANT ALARMS
nalarms                                CONSTANT NALARMS  ( NUMBER OF ALARMS )
end-alarms                             CONSTANT END-ALARMS
eng-log-comm-tbl                       CONSTANT ENG-LOG-COMM-TBL
eng-log-comm-tbl-end                   CONSTANT ENG-LOG-COMM-TBL-END
 

