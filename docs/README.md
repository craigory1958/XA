# XA


## Lexing and Parsing

[ANTLR (ANother Tool for Language Recognition)](https://www.antlr.org/) is used to lex and parse the source files assembled by  XA.  [ANTLR](https://www.antlr.org/) takes a description of an assembly  language (a grammar) and generates Java classes that are used to process source code.  XA uses these generated classes to parse the source file into a tree structure.  The tree is walked to germinate the assembled output. 

A grammar are segmented into 4 parts:

* CPU/MPU instruction specifics
* assembler directives
* syntax of expressions
* assembly – the overall structure of a source file

The grammar segments are reconstituted into **Assembly.g4** and ***processor*_.g4**.  [ANTLR](https://www.antlr.org/) is used to transform **Assembly.g4** into **AssemblyBaseListener.java** and ***processor*_.g4** into  ***processor*_BaseListener.java**.  The Bash script **buildGrammer.sh** accoplishes these tasks.

```
$ ./buildGrammar.sh 6502 MOS6502 v4 v2 v6 v4 
buildGranner.sh - ANTLR build grammer utility

       uP Family: 6502
              uP: MOS6502
          uP Ver: v4
    Assembly Ver: v2
  Directives Ver: v6
 Expressions Ver: v4
         Command: 

    scrubing workspace @/home/craigory1958/_cwg-base__Home/Computer-Architecture/Retro-Computing/XA/grammars/__workspace ...
    provisioning ANTLR Assembly.g4 @/home/craigory1958/_cwg-base__Home/Computer-Architecture/Retro-Computing/XA/grammars/__workspace/Assembly.g4 ...
    provisioning ANTLR uP @/home/craigory1958/_cwg-base__Home/Computer-Architecture/Retro-Computing/XA/grammars/__workspace/MOS6502_.g4 ...
    generating Java sources @/home/craigory1958/_cwg-base__Home/Computer-Architecture/Retro-Computing/XA/grammars/__workspace/xcom/retro/xa/antlr ...
    generating Java sources @/home/craigory1958/_cwg-base__Home/Computer-Architecture/Retro-Computing/XA/grammars/__workspace/xcom/retro/xa/antlr/processors/MOS6502 ...
done.
$ 
```
##### *Generating ANTLR parsing tools.*
