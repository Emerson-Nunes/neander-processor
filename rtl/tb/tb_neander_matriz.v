`timescale 1ns / 1ps

// Testbench for 3x3 matrix subtraction, C = A - B (program mem/matriz.hex)
// Checks each value the program writes to C (addresses A0h..A8h) at the moment
// of the write. Works the same with and without delay (+define+TIMING_SIM).
module tb_neander_matriz;

    parameter HEX = "mem/matriz.hex";

    // ---------- Matrices (same as asm/matriz.asm), row by row ----------
    integer A [0:8];
    integer B [0:8];
    initial begin
        A[0] = 10;  A[1] = 25;  A[2] = 100;
        A[3] = 40;  A[4] = 127; A[5] = 90;
        A[6] = 50;  A[7] = 33;  A[8] = 8;

        B[0] = 3;   B[1] = 40;  B[2] = 20;
        B[3] = 15;  B[4] = 1;   B[5] = 20;
        B[6] = 5;   B[7] = 50;  B[8] = 1;
    end

    // ---------- 50 MHz clock ----------
    reg clk = 0;
    always #10 clk = ~clk;                  // 20 ns period

    // ---------- Processor ----------
    reg        rst = 1;
    wire       halt;
    wire [7:0] ac_out;
`ifdef TIMING_SIM
    neander_top dut (.clk(clk), .rst(rst), .halt(halt), .ac_out(ac_out));
`else
    neander_top #(.INIT_FILE(HEX)) dut (.clk(clk), .rst(rst), .halt(halt), .ac_out(ac_out));
`endif

    // ---------- Probes for SimVision (same names as the RTL) ----------
    wire [7:0] addr     = dut.addr;     // memory address (REM output)
    wire [7:0] dout     = dut.dout;     // memory output
    wire [7:0] din      = dut.din;      // data written by STA (RDM output)
    wire       wr       = dut.wr;       // 1 in the cycle STA writes
`ifndef TIMING_SIM
    wire [7:0] pc_out    = dut.neander_cpu_dut.pc_out;
    wire [2:0] time_step = dut.neander_cpu_dut.time_step;   // step t0..t7
    wire       n_out     = dut.neander_cpu_dut.n_out;
    wire       z_out     = dut.neander_cpu_dut.z_out;
    wire [23:0] instr_name;                                 // show as ASCII
    nome_instrucao nome (.opcode(dut.neander_cpu_dut.ri_out[7:4]), .texto(instr_name));
`elsif NETLIST_SIM
    // Vivado netlist (run_gate.sh): same module hierarchy, different internal net names
    wire [7:0]  pc_out = dut.neander_cpu_dut.p_reg_dut.Q;
    wire [23:0] instr_name;                                 // show as ASCII
    nome_instrucao nome (.opcode(dut.neander_cpu_dut.ri_reg_dut.ri_out), .texto(instr_name));
`endif

    // ---------- Counters ----------
    integer ciclos     = 0;     // clock edges from reset release to HLT
    integer instrucoes = 0;     // each pass through t2 (fetch) is one instruction
    always @(posedge clk) begin
        if (!rst && !halt) ciclos = ciclos + 1;
`ifndef TIMING_SIM
        if (!rst && !halt && time_step == 2) instrucoes = instrucoes + 1;
`endif
    end

    // ---------- Check each write to C ----------
    integer i;              // element index (0 to 8)
    integer esperado;       // A[i] - B[i]
    integer valor;          // written data, read as two's complement
    integer gravados = 0;
    integer erros    = 0;

    always @(posedge clk) begin
        if (!rst && wr && addr >= 8'hA0 && addr <= 8'hA8) begin
            i        = addr - 8'hA0;
            esperado = A[i] - B[i];
            valor    = din;
            if (valor > 127) valor = valor - 256;

            if (valor == esperado)
                $display("ciclo %4d: C[%0d][%0d] = %0d - %0d = %0d  OK",
                         ciclos, i / 3, i % 3, A[i], B[i], valor);
            else begin
                $display("ciclo %4d: C[%0d][%0d] = %0d  ERRO (esperado %0d)",
                         ciclos, i / 3, i % 3, valor, esperado);
                erros = erros + 1;
            end
            gravados = gravados + 1;
        end
    end

    // ---------- Test ----------
    initial begin
        #200 rst = 0;                       // release reset at 200 ns

        @(posedge halt);                    // wait for HLT
        #20;

        if (gravados != 9) begin
            $display("Foram gravados %0d elementos de C  ERRO (esperado 9)", gravados);
            erros = erros + 1;
        end
        $display("Ciclos ate o HLT: %0d | Tempo a 50 MHz: %0d ns", ciclos, ciclos * 20);
`ifndef TIMING_SIM
        $display("Instrucoes executadas: %0d", instrucoes);
`endif
        $display("Total: %0d erro(s)", erros);
        $finish;
    end

    // ---------- Safety: stop if HLT never arrives ----------
    initial begin
        #1000000;
        $display("TIMEOUT: nao chegou no HLT");
        $display("Total: 1 erro(s)");
        $finish;
    end

endmodule
