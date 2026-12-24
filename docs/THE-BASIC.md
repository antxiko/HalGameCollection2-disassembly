# The BASIC

## AUTOEXEC.BAS

The MSX runs it by itself when switched on. It loads the menu and, depending on what that returns, one program or another.

| on the disk | what it does |
|---|---|
| <code>10 ON STOP GOSUB 20:ON ERROR GOTO 30:STOP ON</code> | CTRL+STOP and errors load the menu again: there is no way to stop the program |
| <code>20 BLOAD "TITLE.BIN":DEF USR 0=&amp;HA000:A= USR 0(0):ON A GOTO 40,70,100,130</code> | The menu. It returns 1 to 4 |
| <code>30 RESUME 20</code> | After an error (no disk in the drive, for instance), again |
| <code>40 ON STOP GOSUB 50:ON ERROR GOTO 60</code> | Hole in One Professional. From here on, what is retried is its loading |
| <code>50 BLOAD "HP1.BIN",R:BLOAD "HP2.BIN",R</code> | The first one looks for RAM and comes back; the second one starts the game |
| <code>60 RESUME 50</code> |  |
| <code>70 ON STOP GOSUB 80:ON ERROR GOTO 90</code> | Super Billiards |
| <code>80 RUN "BILL.BAS"</code> | It is another BASIC program |
| <code>90 RESUME 80</code> |  |
| <code>100 ON STOP GOSUB 110:ON ERROR GOTO 120</code> | Roller Ball |
| <code>110 BLOAD "BALL.BIN",R</code> | It loads where the cartridge goes, and starts |
| <code>120 RESUME 110</code> |  |
| <code>130 ON STOP GOSUB 140:ON ERROR GOTO 150</code> | Eddy II |
| <code>140 CLEAR 400,&amp;HE3FF:BLOAD "EDDY2.BIN",R:&#95;EDDY2</code> | Sets memory aside, copies it to the RAM underneath BASIC and calls it as if it were a cartridge |
| <code>150 RESUME 140</code> |  |

It is built so that it cannot be stopped: before each load, `ON STOP` and `ON ERROR` point at the load itself. Tested: CTRL+STOP while the golf loads makes it read `HP1.BIN` again from the start; Roller Ball, read in one go, does not even notice. Without a disk it keeps trying, and when the disk goes back in it carries on and starts the game.

## BILL.BAS

The billiards. It is the cartridge's program, with the changes told in [THE PROGRAMS](THE-PROGRAMS.html): line 100 split into four, `CMD` instead of `CALL`, and the bonus on line 490.

| on the disk | what it does |
|---|---|
| <code>100 CLEAR 300,&amp;H9FFF:BLOAD "BILL.BIN":DEF USR 0=&amp;HA000:A= USR 0(0)</code> | Sets memory aside, loads the new commands and turns them on |
| <code>101 ON STOP GOSUB 120:ON ERROR GOTO 720</code> | CTRL+STOP leads to line 120, and an error to 720. In BILL.BAK this line is turned off with an apostrophe |
| <code>102 DEFINT A-Y:DIM X,Y,JY(1),B(6),ZC(1):DEF FNV$(X)=MID$(STR$(X),2):CMD SYSI</code> | All variables are integers except Z and ZC (the score). CMD SYSI sets up the screen |
| <code>103 FR=120:NS=20:SW=1000:LP=30:TI$="SUPER BILLIARDS":PLAY "V9":WIDTH 31:KEY OFF:LOCATE 13,23:PRINT "(C)1983 HAL Japan";</code> | Friction, shots, score to win and lucky pocket get their factory values |
| <code>110 D=-1:GM=0:NT=0:DZ=0:LOCATE 1,22:PRINT "Hit [space] or [trigger]":GOTO 310</code> | The demo: D is -1 and there are no shots. The title, on the table |
| <code>120 JY(0)=0:RETURN 130</code> | CTRL+STOP: player 1 goes back to the keyboard, and to the menu |
| <code>130 CMD CCC:CMD POCKET(0):CMD SCRI:T$=STRING$(6,28):Q$=CHR$(9):W$=Q$+STRING$(3,29):LOCATE 1,22:PRINT SPC(25):LOCATE 4,3:PRINT TI$:PRINT:PRINT T$"PLAY GAME":PRINT:PRINT T$"Friction"Q$W$FR:PRINT T$T$"(0-128)":PRINT T$"No. of shots"W$NS:PRINT T$T$"(9-99)"</code> | The menu: the empty table and the current values |
| <code>140 PRINT T$"Score to win"W$SW:PRINT T$T$"(10-9999)":PRINT T$"Lucky Pocket"W$LP:PRINT T$T$"(0-100)":PRINT T$"Place cueball"W$;-QS:PRINT T$T$"(0-1)":ERASE ZC:DIM ZC(1):MC=0:MN=1</code> | The rest of the menu. Clears the scores and puts the cursor on PLAY GAME |
| <code>150 LOCATE 5,2&#42;MN+3:PRINT "&gt;"CHR$(29);:CMD JOY(JY(0);X):IF X THEN MC=0:PRINT " ":IF X=1 THEN MN=(MN+4) MOD 6+1 ELSE IF X&gt;1 THEN MN=MN MOD 6+1</code> | The cursor. Up (1) goes to the previous one; any other direction, to the next. There are six and it wraps around |
| <code>160 CMD TRIG(JY(0);X):IF X THEN 180</code> | Pressed: off to the chosen one |
| <code>170 IF MC&gt;500 THEN 110 ELSE MC=MC+1:Z=RND(1):GOTO 150</code> | After 500 loops with nothing touched, the demo. While it waits, it uses up random numbers |
| <code>180 IF MN&gt;1 THEN 240</code> | From 2 to 6 they are values to change |
| <code>190 LOCATE 16,5:PRINT GM+1:CMD JOY(JY(0);X):IF X THEN GM=1-GM</code> | PLAY GAME: any direction switches between one and two players |
| <code>200 CMD TRIG(JY(0);X):IF NOT X THEN 190</code> | Until it is pressed |
| <code>210 IF GM=0 THEN 230 ELSE FOR I=0 TO 999:NEXT:LOCATE 5,5:PRINT "Player2,Hit trigger"</code> | With two, the second has to say what they play with |
| <code>220 FOR I=0 TO 3:CMD TRIG(I;X):IF X THEN JY(1)=I ELSE NEXT:GOTO 220</code> | Whichever is pressed: 0 the keyboard, 1 and 2 the joysticks, 3 the trackball in port 2 |
| <code>230 NT=NS:LV=1:D=0:PL=0:LOCATE 0,20:PRINT SPC(90):GOTO 310</code> | The game starts: level 1 |
| <code>240 IF INKEY$&lt;&gt;"" THEN 240 ELSE LOCATE 1,22:LINE INPUT "Set value&#95;";V$:V=VAL(V$):ON MN-1 GOSUB 260,270,280,290,300</code> | A new value, typed on the keyboard |
| <code>250 GOTO 130</code> | And back to the menu |
| <code>260 IF V&lt;0 OR V&gt;128 THEN BEEP:RETURN ELSE FR=V:RETURN</code> | Friction, from 0 to 128. If it is not valid, a beep |
| <code>270 IF V&lt;9 OR V&gt;99 THEN BEEP:RETURN ELSE NS=V:RETURN</code> | Shots, from 9 to 99 |
| <code>280 IF V&lt;10 OR V&gt;9999 THEN BEEP:RETURN ELSE SW=V:RETURN</code> | Score to win, from 10 to 9,999. It only counts with two players |
| <code>290 IF V&lt;0 OR V&gt;100 THEN BEEP:RETURN ELSE LP=V:RETURN</code> | How often the lucky pocket comes up, from 0 to 100 |
| <code>300 IF V&lt;0 OR V&gt;1 THEN BEEP:RETURN ELSE QS=-V:RETURN</code> | Whether the player (1) or chance (0) places the cue ball |
| <code>310 CT=NT:PQ=-1:CMD AAA:IF D THEN LOCATE 7,5:PRINT TI$:LOCATE 8,13:PRINT "by S.Matsuoka":LOCATE 11,14:PRINT "M.Kanai":LOCATE 11,15:PRINT "S.Iwata"</code> | A new table, with the six balls. In the demo, the title and the names |
| <code>320 IF NOT D THEN GOSUB 640:CMD POCKET(0):GOSUB 690:IF GM=0 AND CT&lt;1 THEN 630</code> | Every shot starts here: the score, and no lucky pocket. With one player and no shots left, it ends |
| <code>330 X=-1:IF PQ THEN IF QS=0 OR D THEN CMD PLACEQ(RND(1)&#42;48+179,RND(1)&#42;110+61;X) ELSE M$="Place cueball":GOSUB 680:CMD PLACEQ(0,JY(PL);X):IF NOT X THEN GOSUB 710</code> | If the cue ball has to be placed: at random in its area, or wherever the player says |
| <code>340 IF NOT X THEN 330</code> | On top of another one it is not valid: again |
| <code>350 IF RND(1)&#42;100&gt;LP THEN SP=7 ELSE SP=1+RND(1)&#42;6:CMD POCKET(SP)</code> | The lucky pocket: LP times out of a hundred, one of the six. With 7 there is none |
| <code>360 IF NOT D THEN M$="Set target":GOSUB 680</code> | Time to aim |
| <code>370 CMD DDD(JY(PL),D;X,Y):Z=SQR(X&#42;X+Y&#42;Y):IF Z=0 THEN GOSUB 710:GOTO 370</code> | The sight. Z is how far it is from the cue ball; right on top is not valid |
| <code>380 IF NOT D THEN M$="Set strength":GOSUB 680</code> | The strength |
| <code>390 CMD BBB(JY(PL),D;S):X=X/Z&#42;S:Y=Y/Z&#42;S</code> | The same direction, with that strength |
| <code>400 IF NOT D THEN M$="Shoot!":GOSUB 680</code> |  |
| <code>410 CMD SHOT(X,Y,FR,D;B(0),JY(PL))</code> | The shot. B(0) to B(6) say where each ball has ended up |
| <code>420 IF D AND(JY(0)&lt;4) THEN:GOTO 130</code> | In the demo, if someone has pressed a button, to the menu; and that will be player 1's controller |
| <code>430 PQ=0:OK=-1:CT=CT-1:GOSUB 690:IF B(0)&gt;6 THEN 460</code> | One shot fewer. If the cue ball is still on the table (255), off to count |
| <code>440 OK=0:PQ=-1:CT=CT-1:CMD SCRTCH:IF NOT D THEN M$="Scratch":GOSUB 680</code> | The cue ball went in: another shot fewer, the ones that fell come back and there are no points |
| <code>450 BO=0:GOTO 520</code> |  |
| <code>460 SM=0:SS=0:BO=0:FOR I=1 TO 6:IF B(I) AND(B(I)&lt;7) THEN SM=SM+1:SS=SS+I</code> | SM, how many fell; SS, the sum of their numbers |
| <code>470 IF B(I)=SP THEN BO=200</code> | One in the lucky pocket: 200 |
| <code>480 NEXT:IF SM=0 THEN OK=0:GOTO 510</code> | None: the turn is lost |
| <code>490 IF D THEN 540 ELSE LOCATE 1,20:PRINT "score":S=SM&#42;SS&#42;10:LOCATE 1,21:PRINT FNV$(SS&#42;10)"x"FNV$(SM)"x"FNV$(LV);:IF BO THEN PRINT "+"FNV$(BO)  </code> | The points: 10 times the sum times how many, and times the level. In the cartridge the bonus was shown multiplied by the level, which was not true: here they fixed it |
| <code>500 FOR I=10 TO S+BO STEP 10:PLAY "M999S0O7C16M1":NEXT:ZC(PL)=ZC(PL)+S&#42;LV+BO</code> | One note for every ten points. The bonus is added without multiplying it by the level |
| <code>510 IF SM=0 THEN 530</code> |  |
| <code>520 FOR I=0 TO 2000+BO&#42;10:NEXT</code> | A wait, longer with a bonus |
| <code>530 IF GM=1 THEN 610</code> | With two players, to see whose turn it is |
| <code>540 IF D THEN DZ=DZ+1:IF DZ&gt;100 THEN JY(0)=JY:GOTO 130</code> | The demo gets tired after 100 shots |
| <code>550 CMD CLRBL(;X):IF X THEN 320 ELSE IF GM=0 THEN GOSUB 570</code> | Any balls left? Another shot. If not, with one player, the bonus |
| <code>560 FOR I=0 TO 3000:NEXT:GOTO 310</code> | And a new table |
| <code>570 FOR I=0 TO 999:NEXT:IF CT=0 THEN 590</code> | With no shots to spare there is no bonus |
| <code>580 IF NOT D THEN M$="Bonus "+FNV$(50&#42;CT):GOSUB 680:FOR I=CT-1 TO 0 STEP -1:PLAY "M999S0O8C64M1":LOCATE 23,19:PRINT I:ZC(PL)=ZC(PL)+50:GOSUB 640:FOR J=0 TO 99:NEXT J,I</code> | 50 points for every shot to spare |
| <code>590 LV=LV+1-GM:IF NT&gt;10 THEN NT=NT-1 ELSE IF NS&lt;15 THEN NT=NS ELSE NT=15</code> | The next level, with one shot fewer until it gets to ten; and after that, 15 (or the chosen number, if lower) |
| <code>600 RETURN</code> |  |
| <code>610 IF NOT OK THEN PL=1-PL</code> | If none went in, it is the other one's turn |
| <code>620 IF ZC(PL)&lt;SW THEN 550</code> | Nobody has reached the score: it goes on |
| <code>630 GOSUB 640:M$="&#42;GAME OVER&#42;":GOSUB 680:FOR I=0 TO 5000:NEXT:GOTO 130</code> | It is over |
| <code>640 IF CT&lt;0 THEN CT=0</code> |  |
| <code>650 LOCATE 15,20:IF GM=0 THEN PRINT " SCORE ="ZC(0):LOCATE 15,21:PRINT " LEVEL"LV ELSE PRINT " PLAYER1="ZC(0):LOCATE 15,21:PRINT " PLAYER2="ZC(1)</code> | The score and the level, or both players' scores |
| <code>660 IF GM=1 THEN LOCATE 15,20+PL:PRINT "&#42;"</code> | An asterisk for whoever is playing |
| <code>670 RETURN</code> |  |
| <code>680 LOCATE 1,21:PRINT M$SPC(14-LEN(M$)):LOCATE 1,20:PRINT SPC(5):RETURN</code> | Writes M$ at the bottom left |
| <code>690 IF NOT D THEN LOCATE 14,19:IF GM=1 THEN PRINT "TO WIN:"SW ELSE PRINT " SHOT ="CT</code> | The shots left, or the score to win |
| <code>700 RETURN</code> |  |
| <code>710 SOUND 7,190:PLAY "V9O2C16":RETURN</code> | That is not valid: a low beep |
| <code>720 CMD RES</code> | Any error: restart the computer |
