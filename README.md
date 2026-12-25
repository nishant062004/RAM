# 16 × 8-Bit Synchronous Single-Port RAM (Verilog RTL)

RTL design, Vivado schematic elaboration, and behavioral verification of a **16 × 8-bit Synchronous RAM (`sync_ram`)** supporting clocked single-port read and write operations in **Verilog HDL** using **Xilinx Vivado**.

---

## 1. Architecture & Specifications

| Parameter | Specification |
| :--- | :--- |
| **Module Name** | `sync_ram` |
| **Memory Depth** | 16 locations (`0x0` – `0xF`) |
| **Address Width** | 4-bit (`addr[3:0]`) |
| **Data Width** | 8-bit (`din[7:0]`, `dout[7:0]`) |
| **Total Capacity** | 128 bits (16 Bytes) |
| **Operation Mode** | Synchronous Read / Synchronous Write (rising edge of `clk`) |
| **Control Signal** | Active-high Write Enable (`we = 1` writes, `we = 0` reads) |

### Functional Behavior
On every positive edge of `clk`:
* **Write (`we = 1`):** `mem[addr] <= din` — stores input data at the specified address while `dout` holds its previous value.
* **Read (`we = 0`):** `dout <= mem[addr]` — drives stored data from the specified address onto `dout` (1-clock-cycle read latency).

---

## 2. Port Description (`sync_ram.v`)

| Port | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `clk` | Input | 1-bit | System clock (rising-edge triggered) |
| `we` | Input | 1-bit | Write Enable (`1` = Write, `0` = Read) |
| `addr` | Input | 4-bit `[3:0]` | Memory address (`0x0` to `0xF`) |
| `din` | Input | 8-bit `[7:0]` | Input data bus for write operations |
| `dout` | Output (`reg`) | 8-bit `[7:0]` | Registered output data bus for read operations |

---

## 3. RTL Elaborated Schematic (Vivado)

* **Elaborated Resources:** `10` cells (`RTL_RAM` array `mem_reg`, 8-bit `RTL_REG` output register `dout_reg[7:0]`, and `RTL_MUX` clock-enable logic `dout_i`), `22` I/O ports, and `33` nets.

![Synchronous RAM RTL Schematic](Schematic.png)

---

## 4. Verification & Simulation Results (`tb_sync_ram.v`)

The module is verified using a `10 ns` clock period (`100 MHz`, rising edges at `5 ns`, `15 ns`, `25 ns`, ..., `85 ns`). Four distinct bytes (`0xAA`, `0xBB`, `0xCC`, `0xDD`) are written sequentially to addresses `0x0`–`0x3` and then read back synchronously.

### Observed Transaction Sequence
| Operation | Stimulus Time (ns) | Capture Edge (ns) | `we` | `addr` | `din` | `dout` (After Edge) | Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| Init | 0 | 5 | `0` | `0x0` | `0x00` | `0xXX` (uninitialized) | — |
| Write | 10 | 15 | `1` | `0x0` | `0xAA` | `0xXX` (held) | ✅ |
| Write | 20 | 25 | `1` | `0x1` | `0xBB` | `0xXX` (held) | ✅ |
| Write | 30 | 35 | `1` | `0x2` | `0xCC` | `0xXX` (held) | ✅ |
| Write | 40 | 45 | `1` | `0x3` | `0xDD` | `0xXX` (held) | ✅ |
| Read | 50 | 55 | `0` | `0x0` | `0xDD` | **`0xAA`** | ✅ |
| Read | 60 | 65 | `0` | `0x1` | `0xDD` | **`0xBB`** | ✅ |
| Read | 70 | 75 | `0` | `0x2` | `0xDD` | **`0xCC`** | ✅ |
| Read | 80 | 85 | `0` | `0x3` | `0xDD` | **`0xDD`** | ✅ |

### Behavioral Simulation Waveform
![Synchronous RAM Simulation Waveform](Simulation.png)

### Tcl Console `$monitor` Output
![Tcl Console Output](TCL.png)

> 📄 **Full Report:** See [`RAM_Simulation_Report.pdf`](RAM_Simulation_Report.pdf) for the complete formatted simulation report.

---

## 5. Repository Structure

```text
RAM/
├── sync_ram.v                  # 16x8 Synchronous RAM RTL module
├── tb_sync_ram.v               # Verilog testbench (10 ns clock, write/read sequence)
├── Schematic.png               # Vivado RTL elaborated schematic
├── Simulation.png              # Behavioral simulation waveform
├── TCL.png                     # Vivado Tcl console $monitor log
├── RAM_Simulation_Report.pdf   # Detailed simulation report
└── README.md                   # Project documentation
