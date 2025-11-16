
.orig x3000
;ASSUMING THE ANSWER IS ALSO 16 BITS and the multiplier is the only negative

ld r0 multiplicand

AND r6 r6 #0 ; Holds the negative flag
ld r1 multiplier

BRzp START;
jsr NEGMULTI ;if its negative change the multiplier
START:
AND r3 r3 #0 ; clear out r3, this will hold the answer
AND r4 r4 #0 ; will hold the multiplicand shifted value
AND r5 r5 #0 ; To know if the value is 0 or the shifted value, we need to bit mask
ADD r5 r5 #1
AND r2 r2 #0 ; clear out r2
AND r7 r7 #0 ; will hold the result of the bitmask

add r4 r4 r0 ; holds the shifted multiplicand
add r2 r2 r1 ; load in pos multiplier
add r1 r1 #0 ; need it for branch
Loop:
    BRz DONE ; while the multiplier is not zero continue
    AND r7 r5 r2 ; mask Multiplier by 1, figure out if there is a 1 or 0
    BRz idk;If its 0 nothing needs to happen, if its 1 we add the shifted multiplicand
    add r3 r3 r4 ; if its here that means there is 1, add the shifte muliplicand to the sum
    idk:
    add r4 r4 r4 ; shift multiplicand
    add r5 r5 r5 ; shift bitmask-> 0000 0001-> 0000 0010
    add r1 r1 #-1 ; decrement the other multiplier NOT the one being compared to, in the bit mask
    BR LOOP

DONE:
    add r6 r6 #0
    brz stop;if its zero do nothing, if its postive, it means multiplier is negative, so we have to make r3 negative
    not r3 r3
    add r3 r3 #1 ; r1 now holds the postive version
STOP: HALT
multiplicand .fill #3
multiplier .fill #0



NEGMULTI:
    add r6 r6 #1 ; set the negative flag
    not r1 r1
    add r1 r1 #1 ; r1 now holds the postive version
    ret
    
    
    


.end

