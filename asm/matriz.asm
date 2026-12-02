; matriz.asm - C = A - B, matrizes 3x3 de 8 bits (complemento de 2)
; A em 128..136, B em 144..152, C em 160..168 (linha a linha)
; O Neander nao tem enderecamento indireto: a cada volta o laco soma 1
; aos operandos das proprias instrucoes LDA/SUB/STA (codigo automodificavel).

        ORG 0
LOOP:   LDA 128         ; AC <- A[i]         (operando no endereco 1)
        SUB 144         ; AC <- A[i] - B[i]  (operando no endereco 3)
        STA 160         ; C[i] <- AC         (operando no endereco 5)
        LDA 1           ; proximo elemento de A
        ADD UM
        STA 1
        LDA 3           ; proximo elemento de B
        ADD UM
        STA 3
        LDA 5           ; proximo elemento de C
        ADD UM
        STA 5
        LDA CONT        ; CONT <- CONT - 1
        SUB UM
        STA CONT
        JZ  FIM         ; acabaram os 9 elementos
        JMP LOOP
FIM:    HLT

        ORG 128         ; matriz A
        DB 10, 25, 100
        DB 40, 127, 90
        DB 50, 33, 8

        ORG 144         ; matriz B
        DB 3, 40, 20
        DB 15, 1, 20
        DB 5, 50, 1

        ORG 160         ; matriz C (resultado)
        DB 0, 0, 0, 0, 0, 0, 0, 0, 0

        ORG 176         ; constantes
CONT:   DB 9
UM:     DB 1
