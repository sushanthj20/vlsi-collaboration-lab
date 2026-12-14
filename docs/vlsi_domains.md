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

## 3. Physical Design (PD) & Back-End Implementation
* **Objective:** Convert the synthesized gate-level netlist into a manufacturable geometric layout (GDSII/OASIS) meeting Power, Performance, and Area (PPA) targets.
* **Key Activities:** Floorplanning, power grid network design, standard-cell placement, Clock Tree Synthesis (CTS), global/detailed routing, Static Timing Analysis (STA), and physical sign-off (DRC/LVS).
* **Tools:** Cadence Innovus, Synopsys IC Compiler II, OpenROAD, Magic, PrimeTime (STA), Calibre (DRC/LVS).

## 4. Design for Testability (DFT) & Post-Silicon Validation
* **Objective:** Ensure fabricated chips can be rapidly tested on Automated Test Equipment (ATE) to screen out manufacturing defects.
* **Key Activities:** Scan chain insertion, Automatic Test Pattern Generation (ATPG), Memory/Logic Built-In Self-Test (MBIST/LBIST), JTAG boundary scan (IEEE 1149.1), and silicon bring-up.
* **Tools:** Synopsys TestMAX, Siemens Tessent.

---

## End-to-End Flow Summary

| Stage | Domain | Primary Input | Primary Output |
| :--- | :--- | :--- | :--- |
| 1 | RTL Design | Architecture Spec | Synthesizable RTL (`.v` / `.sv`) |
| 2 | Verification | RTL + Spec | Coverage Closure & Sign-off |
| 3 | Physical Design | Gate-Level Netlist + SDC | Clean GDSII Layout |
| 4 | DFT & Silicon | Netlist + Layout | Test Patterns (STIL/WGL) & Validated Silicon |
