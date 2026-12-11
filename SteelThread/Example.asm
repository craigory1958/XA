
    .org=$0200

     JSR mySub
    .WORD eopb-1
    .BYTE $00
    .WORD $FFF
eopb

     NOP
     BRK


    .org=$0210

mySub
     NOP

     PLA
     TAY
     PLA
     TAX
     INY
     STY rap
     BNE ne-1
     INX
ne
     STX rap+1
     LDY #$01
     LDA (rap),Y
     PHA
     DEY
     LDA (rap),Y
     PHA
     RTS


    .org=$0000

rap .WORD $FFFF

