; mult.asm - R = A x B por somas sucessivas (complemento de 2, 8 bits)
; R recebe A somado B vezes. Se B < 0, troca o sinal de A e de B,
; pois A x B = (-A) x (-B). No fim, LDA R deixa o resultado no AC.

        ORG 0
        LDA ZERO
        STA R           ; R <- 0
        LDA A
        STA MCAND       ; MCAND <- A (preserva A)
        LDA B
        STA CONT        ; CONT <- B (STA nao altera N e Z)
        JZ  FIM         ; B = 0 -> R = 0
        JN  NEGB        ; B < 0 -> troca os sinais
LOOP:   LDA R
        ADD MCAND       ; R <- R + MCAND
        STA R
        LDA CONT
        SUB UM          ; CONT <- CONT - 1
        STA CONT
        JZ  FIM
        JMP LOOP
NEGB:   LDA CONT
        NOT
        ADD UM          ; CONT <- -B
        STA CONT
        LDA MCAND
        NOT
        ADD UM          ; MCAND <- -A
        STA MCAND
        JMP LOOP
FIM:    LDA R           ; AC <- R (resultado visivel na porta ac_out)
        HLT

        ORG 128
A:      DB 12
B:      DB 10
R:      DB 0
CONT:   DB 0
MCAND:  DB 0
UM:     DB 1
ZERO:   DB 0
