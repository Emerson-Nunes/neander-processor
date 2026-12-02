// Converts the IR opcode into the instruction name, to view in SimVision.
// In SimVision, show the signal as ASCII (right click -> Radix -> ASCII).
module nome_instrucao (
        input  wire [3:0]     opcode,
        output reg  [8*3-1:0] texto
    );

    always @(*) begin
        case (opcode)
            4'h0:    texto = "NOP";
            4'h1:    texto = "STA";
            4'h2:    texto = "LDA";
            4'h3:    texto = "ADD";
            4'h4:    texto = "OR ";
            4'h5:    texto = "AND";
            4'h6:    texto = "NOT";
            4'h7:    texto = "SUB";
            4'h8:    texto = "JMP";
            4'h9:    texto = "JN ";
            4'hA:    texto = "JZ ";
            4'hF:    texto = "HLT";
            default: texto = "NOP";   // free opcodes act as NOP
        endcase
    end

endmodule
