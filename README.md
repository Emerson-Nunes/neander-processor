# Processador Neander em Verilog

Implementação do processador didático **Neander** (8 bits, acumulador, complemento de 2,
memória de 256 × 8) com a instrução extra **SUB**, simulada no **Xcelium**, implementada no
**Vivado** (Nexys A7-100T, `xc7a100tcsg324-1`) e sintetizada no **Genus** (biblioteca tsmc18).

## Estrutura

```
neander/
├── rtl/
│   ├── source/      módulos sintetizáveis (um por arquivo)
│   ├── tb/          testbenches (módulos e sistema)
│   └── mem/         programas de teste antigos (p1..p5.hex, programa.hex)
├── asm/             programas em assembly (sintaxe do Hidra): matriz.asm, mult.asm
├── mem/             imagens de memória: <prog>.hex (Xcelium) e <prog>.coe (BRAM do Vivado)
├── scripts/
│   ├── run_xrun.sh        simulação sem atraso (Xcelium)
│   ├── run_gate.sh        simulação com atraso (Xcelium, netlist do Vivado + SDF)
│   ├── neander_asm.py     montador para conferir os bytes do Hidra (.asm -> .hex/.coe)
│   ├── hex2coe.py         converte/compara .hex e .coe
│   ├── vivado/            build.tcl (fluxo completo) e neander.xdc (50 MHz)
│   └── genus/             synth.tcl e neander.sdc (síntese ASIC do neander_cpu)
├── docs/            diagrama de blocos (Mermaid)
├── logs/            logs das simulações e sínteses
└── reports/         relatórios do Vivado e do Genus
```

## Módulos (`rtl/source/`)

| Módulo | Função |
|---|---|
| `pc_reg` | Contador de programa (`load` tem prioridade sobre `inc`) |
| `rem_reg`, `rdm_reg`, `ri_reg`, `ac_reg` | Registradores de 8 bits com carga |
| `nz_reg` | Flags N e Z (reset: N=0, Z=1) |
| `mpx` | MUX do REM: `s1=0` → PC, `s1=1` → dado da memória |
| `ula` | `000` LDA (y), `001` ADD, `010` OR, `011` AND, `100` NOT, `101` SUB (x + ~y + 1) |
| `decode` | Opcode → uma linha por instrução; HLT = `1111`; opcodes livres = NOP |
| `unidade_controle` | Contador t0..t7: 4 ciclos (NOP, NOT, salto não tomado), 6 (salto tomado), 8 (STA, LDA, ADD, OR, AND, SUB); HLT trava em t3 |
| `mem` | Memória síncrona 256 × 8 (modelo da BRAM, inicializada com `$readmemh`) |
| `neander_cpu` | Núcleo (tudo menos a memória) |
| `neander_top` | CPU + memória. Com o define `USE_BRAM_IP` usa o IP `blk_mem_gen_0` no lugar da `mem` |

Todos os registradores usam reset assíncrono, ativo em 1.

## Como rodar

Todos os comandos são dados **a partir da pasta `neander/`**.

### 1. Simulação sem atraso (Xcelium)

```bash
./scripts/run_xrun.sh matriz        # ou mult, ou instrucoes; acrescente "gui" para o SimVision
```

Resultado esperado (fim de `logs/xrun_<prog>.log`):

| Programa | Saída |
|---|---|
| `matriz` | 9 linhas `ciclo ...: C[i][j] = ... OK`, `Ciclos ate o HLT: 1170`, `Instrucoes executadas: 153`, `Total: 0 erro(s)` |
| `mult` | `Resultado: 12 x 10 = 120  OK`, `Ciclos ate o HLT: 644`, `Instrucoes executadas: 89`, `Total: 0 erro(s)` |
| `instrucoes` | 11 linhas `MEM[..] = .. OK`, `AC final = 0a OK`, 270 ciclos, 38 instruções, `Total: 0 erro(s)` |

Outros valores na multiplicação: `./scripts/run_xrun.sh mult 5 -3`.
Vários casos de uma vez (0×0, 10×0, 5×5, 5×9, 10×12, 9×14, 12×10, 5×−3, −4×6, −3×−2): `./scripts/run_mult_casos.sh`.
Limite: o resultado precisa caber em 8 bits com sinal (−128 a 127); acima disso há estouro (ex.: 11×12 = 132 aparece como −124).

**Ver as ondas:** acrescente `gui` (ex.: `./scripts/run_xrun.sh mult gui`). Os testbenches
trazem, no nível de cima (`tb_neander_<prog>`), cópias dos sinais do RTL com os mesmos nomes
originais: `ac_out`, `pc_out`, `instr_name` (nome da instrução; mostre em ASCII), `time_step`
(passo t0..t7), `addr`, `dout`, `din`, `wr`, `n_out`, `z_out`, além de `clk`, `rst` e `halt`.
Na simulação com atraso (`run_gate.sh`, que define `NETLIST_SIM`) existem `ac_out`, `addr`, `dout`,
`din`, `wr`, `pc_out` e `instr_name`; `time_step`, `z_out` e `n_out` só existem no RTL.

Testbenches de módulo (a partir de `rtl/`):

```bash
cd rtl
xrun -64bit +access+rwc -timescale 10ns/1ps source/ula.v tb/tb_ula.v
```

Troque pelo par `source/<modulo>.v` + `tb/tb_<modulo>.v` (`decode`, `mem`, `mpx`,
`unidade_controle`, registradores). Os testes `ula`, `decode`, `mem`, `mpx` e
`unidade_controle` terminam com a contagem de erros (esperado: 0).

### 2. Vivado: BRAM, síntese, implementação e simulação com atraso

```bash
vivado -mode batch -source scripts/vivado/build.tcl -tclargs mult   # ou matriz, ou instrucoes
```

Cria o projeto em `vivado/proj_<prog>/` com o IP *Block Memory Generator* inicializado pelo
`mem/<prog>.coe`. Ele roda a simulação comportamental, a síntese, a implementação e a
simulação pós-implementação com atraso, e grava em `reports/vivado_<prog>/` os arquivos
`utilization.rpt`, `timing_summary.rpt`, `power.rpt`, a netlist com SDF e os logs `xsim_*.log`.

No Vivado o testbench roda com o define `TIMING_SIM`: confere o resultado só pelas portas
(`ac_out` e `halt`), porque a netlist não tem mais a hierarquia interna.

### 3. Simulação com atraso no Xcelium (netlist do Vivado + SDF)

```bash
./scripts/run_gate.sh mult           # depois do build.tcl do mesmo programa; "gui" abre o SimVision
```

Resultado esperado: o mesmo da simulação sem atraso (mult 120 em 644 ciclos, matriz 9 voltas OK
em 1170 ciclos, instrucoes AC final 0a em 270 ciclos), `Total: 0 erro(s)` e nenhuma
`Timing violation`.

> **Por que não a simulação com atraso do próprio Vivado (xsim)?** No Vivado 2024.2 o xsim não
> aplica o atraso do fio de relógio aos flip-flops cujo nome tem colchetes (`time_step_reg[0]`,
> `data_out_reg[3]`...), mas aplica aos de nome simples (`z_out_reg`, `halt_flag_reg`). Isso cria
> uma diferença artificial de ~1,8 ns entre eles e a flag Z perde escritas (mult termina com 72, a
> matriz não chega ao HLT). A mesma netlist com o mesmo SDF no Xcelium funciona, e o
> `report_timing_summary` fecha setup e hold, então o problema é do simulador, não do circuito.

### 4. Genus (síntese ASIC do núcleo)

```bash
genus -batch -files scripts/genus/synth.tcl
```

Sintetiza o `neander_cpu` (sem a memória, que num ASIC seria uma macro de SRAM) com a
biblioteca `slow.lib` (tsmc18). Ajuste `LIB_DIR` no topo do script. Gera `reports/genus/`
com `area.rpt`, `gates.rpt`, `timing.rpt`, `power.rpt`, a netlist e o SDF.

### 5. Programas

Os `.asm` seguem a sintaxe do Hidra (máquina AHMES, que tem o SUB = 70h). Para conferir
os bytes ou regenerar `.hex`/`.coe`:

```bash
python3 scripts/neander_asm.py asm/mult.asm mem/mult
python3 scripts/hex2coe.py --comparar mem/mult.hex mem/mult.coe
```

Autor: Emerson Nunes
