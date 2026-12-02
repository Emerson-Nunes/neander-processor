`timescale 1ns / 1ps

// Testbench for multiplication by repeated addition (program mem/mult.hex)
// To change the values: edit A and B below, or run ./scripts/run_xrun.sh mult 5 -3
// With +define+TIMING_SIM (netlist with delay) the values in the .coe apply: 12 x 10.
// Limit: 8-bit two's complement goes from -128 to 127. The largest positive product
// is 127 (127 x 1); with both factors greater than 1 the maximum is 126 (e.g. 9 x 14).
// Above that it overflows: 11 x 12 = 132 shows as -124.
module tb_neander_mult;

    // ---------- Test values (you may change) ----------
    parameter A   = 12;
    parameter B   = 10;
    parameter HEX = "mem/mult.hex";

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

`ifndef TIMING_SIM
    // ---------- Write A and B into memory ----------
    initial begin
        #5;
        dut.mem_dut.memoria[8'h80] = A;
        dut.mem_dut.memoria[8'h81] = B;
    end
`endif

    // ---------- Test ----------
    integer esperado;       // A x B
    integer resultado;      // AC read as two's complement

    initial begin
        #200 rst = 0;                       // release reset at 200 ns

        @(posedge halt);                    // wait for HLT
        #20;

        esperado  = A * B;
        resultado = ac_out;
        if (resultado > 127) resultado = resultado - 256;

        if (ac_out == esperado[7:0])
            $display("Resultado: %0d x %0d = %0d  OK", A, B, resultado);
        else
            $display("Resultado: %0d x %0d = %0d  ERRO (esperado %0d)", A, B, resultado, esperado);

        $display("Ciclos ate o HLT: %0d | Tempo a 50 MHz: %0d ns", ciclos, ciclos * 20);
`ifndef TIMING_SIM
        $display("Instrucoes executadas: %0d", instrucoes);
`endif
        if (ac_out == esperado[7:0]) $display("Total: 0 erro(s)");
        else                         $display("Total: 1 erro(s)");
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
