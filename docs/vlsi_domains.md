# VLSI Design Flow & Its Four Major Domains

Very Large Scale Integration (VLSI) integrates millions to billions of transistors onto a single silicon die. Modern semiconductor engineering divides the RTL-to-GDSII lifecycle into four core domains.

---

## 1. RTL Design & Front-End Architecture
* **Objective:** Translate architectural specifications into synthesizable Register Transfer Level (RTL) code.
* **Key Activities:** Microarchitecture definition, Finite State Machine (FSM) design, datapath/control-path partitioning, Clock Domain Crossing (CDC) synchronization, and linting.
* **Languages & Tools:** Verilog, SystemVerilog, VHDL, Chisel; SpyGlass (linting), Synopsys Design Compiler / Yosys (logic synthesis).

## 2. Design Verification (DV)
* **Objective:** Prove functionally that the RTL matches the architectural specification before fabrication.
* **Key Activities:** Building layered testbenches, constrained-random stimulus generation, functional & code coverage closure, formal property checking, and SystemVerilog Assertions (SVA).
* **Languages & Tools:** SystemVerilog, UVM (Universal Verification Methodology), Python (cocotb); VCS, QuestaSim, Verilator, Icarus Verilog.
