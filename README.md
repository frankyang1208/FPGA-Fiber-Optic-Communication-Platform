# FPGA-Based Fiber Optic Communication and I/O Platform

## Overview

This project is a family of FPGA-based fiber optic communication products for telephone (POTS), analog signals, and digital I/O. All products share a common hardware architecture based on an FPGA, an Ethernet PHY (transceiver), and an SFP fiber optic interface.

The platform transports signals over a fiber optic link, supporting complementary transmitter/receiver devices as well as a bidirectional I/O device.

## Common Hardware Architecture

```text
Local Signal Interface
(POTS / Analog / Digital I/O)
           |
           v
    +-------------+
    |    FPGA     |
    +-------------+
           |
    +-------------+
    | Ethernet PHY|
    +-------------+
           |
    +-------------+
    | SFP Module  |
    +-------------+
           |
      Optical Fiber
```

- **FPGA:** Signal acquisition, digital processing, data transport, and I/O control.
- **Ethernet PHY (transceiver):** Physical-layer Ethernet communication.
- **SFP:** Pluggable fiber optic transceiver interface.
- **Product-specific interface circuitry:** POTS FXO/FXS, analog input/output, or digital input/output.

## Product Portfolio

| Project | Device configuration | Channels per device | Device types |
| --- | --- | --- | ---: |
| 4-Channel POTS | FXO and FXS | 4 telephone channels | 2 |
| 4-Channel Analog I/O | Analog input and analog output | 4 analog inputs or 4 analog outputs | 2 |
| 8-Channel Digital I/O | Digital input (wet/dry contact) and digital output | 8 digital inputs or 8 digital outputs | 2 |
| 4-Channel Bidirectional Digital I/O (BIDI) | Combined input/output | 4 digital inputs + 4 digital outputs | 1 |

Four project families and seven device configurations share the common FPGA-based platform.

### 1. 4-Channel POTS over Fiber

A pair of complementary devices extends four Plain Old Telephone Service (POTS) channels over fiber.

| Device | Function |
| --- | --- |
| 4-Channel FXO | Connects to telephone lines or FXS ports on a telephone system. |
| 4-Channel FXS | Provides telephone interfaces for analog telephone equipment. |

```text
Telephone Line / PBX                          Analog Telephones
        |                                            |
 [4-CH FXO Device] <====== Optical Fiber ======> [4-CH FXS Device]
```

### 2. 4-Channel Analog I/O over Fiber

Two complementary devices acquire and reproduce analog signals across a fiber optic link.

| Device | Function |
| --- | --- |
| 4-Channel Analog Input | Acquires four analog input signals. |
| 4-Channel Analog Output | Reproduces four analog output signals. |

```text
4 Analog Inputs                                 4 Analog Outputs
        |                                               ^
 [4-CH Analog Input] ====== Optical Fiber ======> [4-CH Analog Output]
```

### 3. 8-Channel Digital I/O over Fiber

Two complementary devices transport digital signal states over fiber.

| Device | Function |
| --- | --- |
| 8-Channel Digital Input | Accepts eight digital inputs with wet/dry contact support. |
| 8-Channel Digital Output | Provides eight corresponding digital outputs. |

```text
8 Wet/Dry Digital Inputs                        8 Digital Outputs
          |                                              ^
 [8-CH Digital Input] ====== Optical Fiber ======> [8-CH Digital Output]
```

### 4. 4-Channel Bidirectional Digital I/O (BIDI) over Fiber

A single device design combines four digital inputs and four digital outputs. Two units of the same device type can exchange signals in both directions across a fiber link.

```text
   4 DI + 4 DO                                     4 DI + 4 DO
        |                                               |
 [4-CH BIDI Device] <====== Optical Fiber ======> [4-CH BIDI Device]
```

Each unit supports:

- 4 digital input channels
- 4 digital output channels
- Bidirectional signal transport using the shared FPGA, Ethernet PHY, and SFP architecture

## Repository Structure

The repository contains the following top-level FPGA project directories:

| Directory | Project |
| --- | --- |
| [`SFP_POTS`](SFP_POTS/) | POTS over fiber |
| [`SFP-420`](SFP-420/) | Analog I/O over fiber |
| [`SFP_INPUT_OUTPUT_IO`](SFP_INPUT_OUTPUT_IO/) | Digital input/output over fiber |
| [`SFP-Serial-Converter`](SFP-Serial-Converter/) | Additional serial converter project |

The FPGA design sources include Verilog and VHDL.

## Shared FPGA Development Scope

The common platform provides a basis for reusable FPGA design across all product families:

- Ethernet PHY interface and optical-link data transport
- Product-specific signal acquisition and output control
- Channel mapping and data formatting
- Clocking, reset, synchronization, and buffering
- Link monitoring and diagnostic functions
- Simulation, hardware integration, and functional verification

Product-specific implementation details, interface specifications, build instructions, and test procedures should be documented alongside the corresponding FPGA design sources.

## Applications

- Industrial signal extension and remote I/O
- Telecommunications and POTS extension
- Fiber optic analog signal replication
- Digital contact and status signal transport
- Bidirectional remote monitoring and control
