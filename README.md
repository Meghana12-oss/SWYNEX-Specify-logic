# SWYNEX-Specify-logic
# Digital Traffic Light Controller Using Verilog HDL

## 1. Project Overview

This project implements a Digital Traffic Light Controller using Verilog HDL. The controller manages three traffic signals: Red, Green and Yellow.

The design uses a Finite State Machine (FSM) to control the sequence of traffic lights. The project is developed and simulated using EDA Playground with Icarus Verilog.

## 2. Objective

To design, implement and simulate a digital traffic light controller that switches between Red, Green and Yellow signals in a predefined sequence.

## 3. Tools and Technologies

- Hardware Description Language: Verilog HDL
- Simulation Platform: EDA Playground
- Simulator: Icarus Verilog
- Waveform Viewer: EPWave
- Version Control: GitHub

## 4. Working Principle

The controller operates using three states:

1. RED – Red signal is ON.
2. GREEN – Green signal is ON.
3. YELLOW – Yellow signal is ON.

The controller follows this sequence:

**RED → GREEN → YELLOW → RED**

A clock signal controls the state transitions, while the reset signal initializes the controller to the RED state.

## 5. Input and Output Specifications

### Inputs
- `clk` – Clock signal.
- `reset` – Reset signal.

### Outputs
- `red` – Red traffic light indicator.
- `green` – Green traffic light indicator.
- `yellow` – Yellow traffic light indicator.

## 6. Design Assumptions and Decisions

- The controller uses three states.
- Only one traffic light is ON at a time.
- State transitions occur at the positive edge of the clock.
- An active-high reset initializes the controller to the RED state.
- Each state lasts for one clock cycle.
- The controller is designed for educational simulation purposes.

## 7. Simulation and Validation

The design was simulated using Icarus Verilog on EDA Playground.

The testbench provides clock and reset inputs and checks the expected traffic light outputs.

The simulation waveform was generated using VCD (Value Change Dump) and viewed using EPWave.

### Expected Output

| State | Red | Yellow | Green |
|---|---|---|---|
| RED | 1 | 0 | 0 |
| GREEN | 0 | 0 | 1 |
| YELLOW | 0 | 1 | 0 |

The observed simulation output follows the expected state sequence.

## 8. Limitations

- This is a simplified traffic light controller.
- Each state lasts only one clock cycle.
- Real-world traffic timing and pedestrian signals are not included.
- The project is simulated and does not use physical hardware.

## 9. Conclusion

The Digital Traffic Light Controller was successfully designed using Verilog HDL and simulated using EDA Playground.

The simulation demonstrates the correct sequence of traffic light operations and the use of Finite State Machine concepts in digital system design.

## 10. Project Files

- `design.sv` – Verilog design implementation.
- `testbench.sv` – Simulation testbench.
- `waveform.png` – Simulation waveform evidence.
- `README.md` – Project documentation.
