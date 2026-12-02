`timescale 1ns / 1ps

// Testbench for the program with all instructions and jumps (mem/instrucoes.hex = rtl/mem/p5.hex)
// Keeps the last value written to each address and, at the end, checks the result
// positions 90h..99h and 9Fh and the AC. Works the same with and without delay (+define+TIMING_SIM).
module tb_neander_instrucoes;

    parameter HEX = "mem/instrucoes.hex";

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

    // ---------- Last value written to each address ----------
    reg [7:0] gravado [0:255];
    integer i;
    initial for (i = 0; i < 256; i = i + 1) gravado[i] = 8'h00;
    always @(posedge clk) if (!rst && wr) gravado[addr] = din;

    // ---------- Expected results ----------
    // 90h..99h: results of SUB, OR, AND, NOT and the jumps; 9Fh stays 00 (HLT stops before)
    reg [7:0] end_esp [0:10];
    reg [7:0] val_esp [0:10];
    initial begin
        end_esp[0]  = 8'h90;  val_esp[0]  = 8'h16;
        end_esp[1]  = 8'h91;  val_esp[1]  = 8'h02;
        end_esp[2]  = 8'h92;  val_esp[2]  = 8'h0E;
        end_esp[3]  = 8'h93;  val_esp[3]  = 8'h08;
        end_esp[4]  = 8'h94;  val_esp[4]  = 8'hF3;
        end_esp[5]  = 8'h95;  val_esp[5]  = 8'h01;
        end_esp[6]  = 8'h96;  val_esp[6]  = 8'h02;
        end_esp[7]  = 8'h97;  val_esp[7]  = 8'h01;
        end_esp[8]  = 8'h98;  val_esp[8]  = 8'h0A;
        end_esp[9]  = 8'h99;  val_esp[9]  = 8'h0A;
        end_esp[10] = 8'h9F;  val_esp[10] = 8'h00;
    end

    // ---------- Test ----------
    integer erros = 0;

    initial begin
        #200 rst = 0;                       // release reset at 200 ns

        @(posedge halt);                    // wait for HLT
        #20;

        for (i = 0; i < 11; i = i + 1) begin
            if (gravado[end_esp[i]] == val_esp[i])
                $display("MEM[%h] = %h  OK", end_esp[i], gravado[end_esp[i]]);
            else begin
                $display("MEM[%h] = %h  ERRO (esperado %h)", end_esp[i], gravado[end_esp[i]], val_esp[i]);
                erros = erros + 1;
            end
        end

        if (ac_out == 8'h0A)
            $display("AC final = %h  OK", ac_out);
        else begin
            $display("AC final = %h  ERRO (esperado 0a)", ac_out);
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
