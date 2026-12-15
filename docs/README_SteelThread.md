
A *Steel Thread* is used to validate major features of the XA assembler.  An online 6502 emulator validates the generated object code.


*Steel Thread* overview:

* Example.a65 is assembled by XA and demonstrates"
  * including libraries using the **.include** directive
  * poper identifier scope
  * use of the **.macro** directive
  * passing identifiers into a **.macro**
  * foward referencing

 The *Steel Thread* demonstrates a proposed method for passing parameters to a subroutine.


```
;
;   Label           OPC     Operand/Arg(s)
;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;   ;
;

               .include     "STDLIB.a65"

               .include     "STDLIB.def.a65", as=.STDL

                   .STDL:.DECLARE   .STDL:V1


               .org      $0800

                   .STDL:.JSRWPB    mySub, @eopb, list=.list
        argA       .byte    $00
        argB       .word    $FFFF
        @eopb

                    NOP                 ; Execution returns here
                    BRK                 ; Halt execution


               .align    0x0F

    mySub
                    NOP                 ; Body of subroutine

                   .STDL:.RTSWPB    list=.list

```
##### *Example.a65*

## Assemble Emulation Using XA

## Assemble Emulation Using [online 6502 tools](https://www.masswerk.at/6502/)

**Example.a65** is modified for assembly by [online 6502 tools](https://www.masswerk.at/6502/). (See **Example.asm**)

```
    .org=$0800

     JSR mySub
    .WORD eopb-1
    .BYTE $00
    .WORD $FFF
eopb

     NOP
     BRK


    .org=$0810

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
```
##### *Example.asm*

Assemble the Steelthread:
* Copy/paste **Example.asm** into *src* window, or click **Choose File**
* Click **Assemble**


<img src="_assets/images/SteelThread_Assemble.png" width="750">

Save the assembled code:
* Copy 0800 thru 0820 from *object code* window
* Save object code in **Example.hex**

```
0800: 20 10 08 07 08 00 FF 0F
0808: EA 00 00 00 00 00 00 00
0810: EA 68 A8 68 AA C8 84 00
0818: D0 01 E8 86 01 A0 01 B1
0820: 00 48 88 B1 00 48 60 00
```
##### *Example.hex*


## Run Emulation

<img src="_assets/images/SteelThread_LoadMemory.png" width="750">
<img src="_assets/images/SteelThread_TraceEmulation.png" width="750">

The assembled code is loaded and executed in the emulator.

```
LOC   CODE       LABEL      INSTRUCTION

0800                         * = $0800                  ┌──────────────────────────────────────────────────────────┐
0800  20 10 08               JSR $0810                  │                                                          │
0803  07 08                 .WORD $0807                 │   LOC  CODE      INSTRUCTION   |AC XR YR SP|-NV-DIZC|#   │
0805  00                    .BYTE $00                   │                                                          │
0806  FF 0F                 .WORD $0FFF                 │   0800 20 10 08  JSR $0810     |00 00 00 FD|-00-0110|6   │
0808              EOPB                                  │   0810 EA        NOP           |00 00 00 FD|-00-0110|2   │
0808  EA                     NOP                        │   0811 68        PLA           |08 00 00 FE|-00-0100|4   │
0809  00                     BRK                        │   0812 A8        TAY           |08 00 08 FE|-00-0100|2   │
0810                         * = $0810                  │   0813 68        PLA           |08 00 08 FF|-00-0100|4   │
0810              MYSUB                                 │   0814 AA        TAX           |08 08 08 FF|-00-0100|2   │
0810  EA                     NOP                        │   0815 C8        INY           |08 08 03 FF|-00-0100|2   │
0811  68                     PLA                        │   0816 84 00     STY $00       |08 08 03 FF|-00-0100|3   │
0812  A8                     TAY                        │   0818 D0 01     BNE $081B     |08 08 03 FF|-00-0100|3   │
0813  68                     PLA                        │   081B 86 01     STX $01       |08 08 03 FF|-00-0100|3   │
0814  AA                     TAX                        │   081D A0 01     LDY #$01      |08 08 01 FF|-00-0100|2   │
0815  C8                     INY                        │   081F B1 00     LDA ($00),Y   |08 08 01 FF|-00-0100|5   │
0816  84 00                  STY $00                    │   0821 48        PHA           |08 08 01 FE|-00-0100|3   │
0818  D0 01                  BNE $081B                  │   0822 88        DEY           |08 08 00 FE|-00-0110|2   │
081A  E8                     INX                        │   0823 B1 00     LDA ($00),Y   |07 08 00 FE|-00-0100|5   │
081B              NE                                    │   0825 48        PHA           |07 08 00 FD|-00-0100|3   │
081B  86 01                  STX $01                    │   0826 60        RTS           |07 08 00 FF|-00-0100|6   │
081D  A0 01                  LDY #$01                   │   0808 EA        NOP           |07 08 00 FF|-00-0100|2   │
081F  B1 00                  LDA ($00),Y                │   0809 00        BRK           |07 08 00 FC|-00-0100|7   │
0821  48                     PHA                        │   * BRK at 0809 => 0000                                  │
0822  88                     DEY                        │                                                          │
0823  B1 00                  LDA ($00),Y                └──────────────────────────────────────────────────────────┘
0825  48                     PHA
0826  60                     RTS
0000                         * = $0000
0000  FF FF       RAP       .WORD $FFFF
```
##### *Consolidated output from 6592 Virtual Assembler and Emulator.*
