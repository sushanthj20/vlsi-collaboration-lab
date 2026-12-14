# VLSI Collaboration & Advanced Version Control Lab

A structured VLSI RTL repository demonstrating professional Git branching, Pull Request workflows, merge conflict resolution, and technical documentation across the four core semiconductor domains.

## Repository Structure
```text
vlsi-collaboration-lab/
├── docs/
│   └── vlsi_domains.md    # RTL, Verification, Physical Design, and DFT guide
├── rtl/
│   └── alu.v              # Parameterized Verilog ALU module
├── tb/
│   └── alu_tb.v           # Self-checking directed testbench
├── scripts/
│   └── run_sim.sh         # Icarus Verilog simulation script
├── .gitignore
└── README.md
```

## Git Commit & Branch Topology
```text
* 29bc82d Revert "chore(scripts): remove placeholder .gitkeep"
* 719a58a chore(scripts): remove placeholder .gitkeep
* 663ff47 chore(scripts): add Icarus Verilog simulation runner
*   ed848bb Merge pull request #8 from sushanthj20/fix/alu-width-32
|\  
| *   274f082 fix(merge): resolve ALU bus width parameter conflict in favor of 32-bit
| |\  
| |/  
|/|   
* |   938cd00 Merge pull request #7 from sushanthj20/fix/alu-width-16
|\ \  
| * | 46c5e0d feat(rtl): scale ALU default bus width to 16-bit
|/ /  
| * 12d93d9 feat(rtl): configure ALU default bus width to 32-bit
|/  
*   d49d499 Merge pull request #6 from sushanthj20/feat/alu-rtl
|\  
| * c54585f test(tb): add self-checking directed testbench for ALU
| * e5afb5d feat(rtl): implement parameterized ALU module
|/  
*   ff1af69 Merge pull request #5 from sushanthj20/docs/vlsi-domains
|\  
| * 247012f docs: complete physical design, DFT, and flow summary table
| * 9a2dd2d docs: add front-end RTL design and verification domain sections
| * f63137c docs: add front-end RTL design and verification domain sections
|/  
* f624eee chore: initialize standard VLSI directory structure and .gitignore
* 5fd8f1c Initial commit
```

Closes #4
