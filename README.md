# Final Verification Exercises

This repository contains advanced exercises in digital circuit verification.

## Directory Structure

### 📁 SystemVerilog
SystemVerilog exercises focusing on advanced testbenches.

- **[Parallel-2-serial TB](SystemVerilog/Parallel-2-serial%20TB/README.md)** - Parallel to serial converter verification exercise

### 📁 UVM
Exercises using UVM (Universal Verification Methodology).

- **[APB](UVM/APB/README.md)** - APB protocol verification with UVM

### 📁 Verilog
Basic Verilog exercises.

- Directory ready for future exercises

## System Requirements

- SystemVerilog simulator with UVM support
- Appropriate simulation environment setup
- Synthesis tools (optional)

## Usage

Each exercise contains configuration files and documentation. Refer to your simulation environment for execution procedures.

## File Structure

```
Final Exercises/
├── SystemVerilog/
│   └── Parallel-2-serial TB/
│       ├── parallel_to_serial.sv
│       ├── intf_PTS.sv
│       ├── my_classes.sv
│       ├── tb.sv
│       ├── waveforms/
│       └── README.md
├── UVM/
│   └── APB/
│       ├── sv/
│       ├── tb/
│       ├── clock_and_reset/
│       ├── waveforms/
│       └── README.md
└── Verilog/
    └── README.md
```

## Documentation

- Waveform screenshots demonstrate expected simulation behavior
- Log files show successful test execution
- Each exercise includes reference materials for verification

## Git Repository Notes

- Log files (*.log, *.history) are included to show simulation results
- Simulation databases and temporary files may be present for reference
- Each exercise contains source files, testbenches, and configuration files

## Notes

- These exercises were developed and tested using Cadence tools
- Ensure your environment is properly set up before running exercises
- For questions and issues, refer to the specific exercise README
- Log files demonstrate successful simulation runs