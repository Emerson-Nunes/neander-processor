// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
// Date        : Wed Nov 18 16:59:08 2026
// Host        : CI-18 running 64-bit Rocky Linux release 9.8 (Blue Onyx)
// Command     : write_verilog -force -mode funcsim
//               /home/CI_INO-18/Emerson/fernanda/praticas/pratica6/neander/neander_matriz_vivado/neander_matriz_vivado.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_9,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_9,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    ena,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [7:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [7:0]addra;
  wire clka;
  wire [7:0]dina;
  wire [7:0]douta;
  wire ena;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [7:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "8" *) 
  (* C_ADDRB_WIDTH = "8" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.54005 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "blk_mem_gen_0.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "256" *) 
  (* C_READ_DEPTH_B = "256" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "8" *) 
  (* C_READ_WIDTH_B = "8" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "256" *) 
  (* C_WRITE_DEPTH_B = "256" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_9 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[7:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[7:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2024.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
FPXllyX2NFs/RMngGqZy2bLYbZr92CdofeZrJOHklWXExpaPgHNYp2Lzm4MnflbnrfSkCmLwwKT5
zfRgEip7FKQ5Zhb73p0MAIADixBZ/ZRt4hQkJL0T9brm0waLHfanjnov2aCX6jN3LbQc3ujmDga6
Dd73k78u4xjRTDv1/P4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kr7VKKvChFoiyRCReag+OvU3jnmG9pN0cv+BxhNmMKLthg/ksgNZyU3L+fQ7cmIQELtlUjwjkBAP
Jjq5RsCnHbJxj+Ys1GNhriiBsxLqxWCP8onhAVvgZN2xZFOih0UWpqlU8NVP8Eww1ohvkDgxTstC
3kDmYehxIUJjqCC/mgRZmuezqugrFdubYmBoz16tUvD17iA5qqCIMS9xSIXYp2LBNekmWEwrVqzu
R4koEo4UlXl/CEw0XY3QvMoHnlXgu6N/6sc+nxZtKSwjiMVvGnZE9UVvJPAC3Hn3zKFGlK53mmGO
Tj0dWzhwX0ahSYzkyJC/HLdbGZmriL2UNvDyFw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
CaLc9FGt3AdRHfNtGAsGFY/QEvHY1Vv4TvvgCDsdDMqiuDeLizFJDJeskBWjeKDoE2cufK8TxiBq
mySRQNJoeOKnxTiDdf+Rx6m0iR6h/YeswegYwgghpM5KVrl6mSwF3+4yEovPM7a+9ArDQ5vl+WT8
SilNGzyW0KnTwe7+szs=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
cEnudSW1X71p0Xuq6jrXOxHnBku87IA0RA3zKqmeZHZM0r+9rEm5MSzX8RecnQ994yiqeyxbIH2l
fGEzUzr0ZzryS3fkf2LnJuB39f2YARW9eVCSiaeWaraZuY1l89T+h3vgdlurS/1LIraYLS1MyOXa
6F1LAcQp3W4OO4ctc3q1FRMZGldRS1biMsKwJ8Lxj8NEOm67UfgFrJNQAxbVXEfbWRWhKtwNxcTB
JbgC8j4EHkIA46mzoHloeBAL6KieplQUBjKXSSTb66rxglbFhWLy+mirROHcocu9J4ZbvTRYZEww
4lso1lqAllVLAoKYqa3WImZuSRoTbGDngBt9Lg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rOyI+x4PlmKcVSFoN3oKgSYpVlmYxc194Ej04il/YmBg10xopy4zmtu5sdCP/uGSNYcNGWeAiw01
mNf98KyNgTUFXruHCA38qjhhEIvl4vfWWn3W3mFRxrIuwmnreT6qTvgMaxIkCdVBDP7Iy7O6WmCf
3Va5X5hnCHhtXgX5UYniBHiLjmupv63B8XMAYDH2n6mQ3H0DF7mtb7psBafd0Z6+IWUbmzwMtKrf
ZrRJBGAhNT0i1KrEjEh/rWjN7Z7N32zQ+Pl1kc5gYCQIX5McfdTdqSaRVXZ/HF90ymS7/8d5LDyj
Er+ORdcjnOn6oAyY4PuUUl4OYUHv5k+RglTe5Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2023_11", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bJa7kPSpDipzoJoQu1APEjc8vFLqBfQZK/grZvWijD7/FgMTerFCWLUY6n8DWeGdvjXvTeyrqCHE
2rP/H57wUqPC8tIJlGm6ZYQGjZ3TgYqLrJshDE5zYMTO//q0vuSraWvZP7A7SLuW6y7tFE/nplpx
L8gbYORx6j70okGUwnamCMS9yhFr7Z2QTJne1k4GNFGvy66URk3k5cBPl5j4/1yc4xGV+aWYl6L8
q8RorRU/CltObHKrji/jdiY1WtdGrkpRyCEFc+XNPazL9xSLLu5bz6XlvKwoks+8a5KYT/VFUovM
JbM0bpAXM8Z7rGaPuXjqXtZBg5praTZLu/WNcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PYKBDinOGc/kIVdFzXrz2wA4/QNFxLDrQfTWfR5TjYE6bm49vrZi0bawcr9HXp4OP1+XxPLB3oCP
oV5e/rYeDln531ebt8yEg27XCoSHEX4FU8oG8aBJ8fqgWayOnAMJt025WodOxuZXbhT1zPo7J3uh
6iO9Mv7RtYE2fZ1W+G8oN//FTOEJYPWlKYnt0cDeZrN3I4rHHptZHuu7l8T+df0PYea3x6U3Mvkl
ojZ+TwQtdu0NuYY5j3QNgx3+W2XYq1M773FAnEz/deW54EjE+jf1jjrBk2pl8SYxeKuutS15oPVF
eHdqXYVcJxoUY5JH8z04lITKEnZ4oq6sYS6dog==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
tl+2vFCWZ583gQGsVC7oopz2NCKBiJ9uOHYBGzJZheOHJMqI/ehNvo25l710eBx00tztXzM30AH6
ZhAJg+kJwE2jO0MV5fmG5dnwXmLqoGEJMBs7xwWxvYK7w/0z9M0AJKD7HnuC+IiLhNU/fIxyuE+I
+vWqp//RcfY0tMMp2I2J1yEW6GUahS1ve/4JchssZ7Xu7VthoSDWXMQWATbvsUsDzeSo2+Ruz8Kq
Dc05HqEU8NgBxDPPEKLCcdKLp4byglwj7iCAtCjsPy8P18qjgb2sycFjNgmaiNMMB51WqeD+hneG
hLOue9bqVdEojkrb3q4WbsGZKz0bAGsryxslOlYHP1b8vey3yI2ixA80wyERe8d3GRIeZiSxGykH
qWxsE6x/iyi8QRb5mXZPMApA+Fln8tYmn7+1rFCm8gF4gJWhr1PsSJqTi658symGrzT0Ghjvf2QL
SvvoaeNdy0pOsWs7jLBFndd4GiFA+9K6Y33sziLToU9EvvFokENIslod

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oYiCujFRj1F3wKsGZlHR9niEtR9MLXEVAVfy+f/3xrmpW6Ye5a+fBCvm4TH+iRQefGHNdMPnzTNW
K/pEPAS9uMJjOdFiu+APT+LYrSRnEg4W0dX5buSDGM6LBWAuMseoTMjbJJoYDGLRckJgW43E30mX
ej4823nkbfwc+Ecbrup825qLyv8RTQLNHafvJA5lSapdqXwnlOIYRmcHn+sfAh5pGv9kW9aokcdh
ObR2XYxX99rYloyvz3x0pmjxD5ILW4SQMB1IUEuuyqX6eb5IQ+kZ41hjvsHIuQH29vzpCfV9Jqha
WC5yxxK1R+cleZSKD1H1gVzbTei8uFs/91Bgeg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
urNc+S8AFPj+GVFdqJE5V7P8O6QI6MA3nkwYb8NKbYbVufnXKg6voJIRYYeYr7EOa8mrqirozWbY
Lln9SLWnkaAy2LvL/N6WahoQdCt++4RH+xe768XvSrVUFPrIwZRixqMLurc/tPov4i5P/ukZKl18
ZPZvXRzUNlvCZnMPcF+5QCQihqPbjcZ0YyGgWgX/ipTGG3sNqmylGN7qLa4Rgqu/mB5a2xVyu5Wc
911+/X3VVFx697WVaP5V0SbOzYN8R8+8B8kdznwixMA+f4lSbBXyRysVOSzYjo8bKEMqyKMVBQn9
xDmEuV0DvVWXdO7VPvWA1LuJFwS07OxeI2GCcQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QcP7fsLZxaDrG29e9HQeXfu2TsKsdyW7Yc1vWct6lbmDEfXkWMU1fFWSPIjPzRc9UOnfEu0bRn+B
D+8MWokqes3WF7txljBmgUPiNGZ8arUU6ENa/IY/Wv7iaB/ZKM5PtdnFAkjDIrYyKFCTz/U6Yzwi
hBGGarK/wYQOLzeeKRewiPTiNUL7tztWuMZ1t1msxD951EeKrwjrjcXIIuf/TzrOGUOlWgjHlnrl
4Q/lfMAnRLBNTSWG+5wWewCE8jK2X/gJ5AV4p3x1WP3+JglbxpP39l3pzedXqciZPbuz2XlFnRPV
KByaUaAShzJ56p8+0HjWebibqQdieGNPiPWW0Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20864)
`pragma protect data_block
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
hU0=
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
