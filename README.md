Verilog Pulse Generator:
A Verilog-based Pulse Generator project implemented and simulated using Icarus Verilog. The output waveform is verified using GTKWave.
 Overview:
This project demonstrates the design and simulation of a pulse generator using Verilog HDL.
Tools Used:
 Verilog HDL
 Visual Studio Code
 Icarus Verilog
 GTKWave
Project Structur:
  Verilog-Pulse-Generator/
│
├── PULSE GENERATED.V
├── tb_pulse_generator.v
└── README.md
Simulation Steps:
 Compile the Verilog files using Icarus Verilog.
 Run the simulation using VVP.
 Generate the VCD waveform file.
 View the waveform using GTKWave.
Commands:
    iverilog -g2012 -o pulse_sim "PULSE GENERATED.V" tb_pulse_generator.v
    vvp pulse_sim
    gtkwave pulse.vcd
Objective:
   To design and simulate a pulse generator and analyze its output waveform.
submitted by:
  Appana Aruna
submitted to:
  Dev Chadha
