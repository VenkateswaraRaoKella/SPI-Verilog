# SPI-Verilog

A collection of Serial Peripheral Interface (SPI) controller implementations in Verilog HDL. This repository is organized to include multiple SPI architectures, starting with **Single Master – Single Slave (SM-SS)** and later expanding to **Single Master – Multiple Slaves (SM-MS)**.

## Repository Structure

```text
SPI-Verilog/
│
├── README.md
├── LICENSE
├── .gitignore
│
└── SPI_SM_SS/
    ├── src/
    ├── rtl/
    ├── tb/
    ├── waveforms/
    ├── synthesis/
    ├── docs/
    └── README.md
```

## Implementations

### SPI_SM_SS (Available)

* Single Master – Single Slave Architecture
* Configurable Data Width
* SPI Master RTL
* SPI Slave RTL
* Top-Level Integration
* Individual Testbenches
* Functional Verification
* RTL Schematics
* Synthesized Schematics
* Yosys Netlists
* Timing Waveforms
* Documentation

### SPI_SM_MS (Coming Soon)

* Single Master – Multiple Slaves
* Multiple Chip Select Support
* Configurable Slave Selection
* Independent Slave Communication
* Verification and Documentation

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Vivado
* Yosys
* Graphviz

## Repository Contents

* RTL Source Code
* Testbenches
* Waveform Captures
* RTL Schematics
* Synthesized Schematics
* Synthesized Netlists
* Synthesis Reports
* Block Diagrams
* FSM Diagrams
* Documentation

## Future Work

* SPI Single Master – Multiple Slaves (SM-MS)
* Support for Multiple SPI Modes
* Parameterized Clock Divider
* Additional Verification Scenarios

## Author

**K. Venkateswara Rao**

Aspiring ASIC Design Engineer

---

## License

This project is released under the MIT License.
