# 4-Channel Switch with Request-Acknowledge Protocol
This repository contains the digital design documentation for a 4-channel packet router, developed for a faculty project.

## Project Overview
The Device Under Test (DUT) functions as a packet router that receives data on a single input channel and distributes it to one of four output channels.

### Key Features
- Packet Distribution: Routes data packets to specific channels based on address decoding.
- Internal Buffering: Uses a circular FIFO memory to store pending packets.
- Automatic Destination Decoding: Identifies the target channel using the two Most Significant Bits (MSBs) of the data packet.
- Request-Acknowledge Protocol: Ensures reliable data transfer through a hardware handshake mechanism.

## Block Diagram (in Romanian)
<img width="717" height="733" alt="image" src="https://github.com/user-attachments/assets/d71db0b0-700c-4386-91be-f1efa79d74a6" />

## Technical Specifications
### Data Format
Each data packet is 10 bits wide:
- Bits [9:8]: Destination address (00, 01, 10, or 11).
- Bits [7:0]: Payload (useful data)
### Interfaces
#### Input Interface (Producer -> DUT)
| Signal Name    | Bits | Direction | Description |
| -------- | ------- | ------------| ------------ |
| req_i  | 1    | Input | Indicates that data on data_i is valid and requests a write operation. | 
| data_i | 10     | Input | Input data; MSBs [9:8] are the address, [7:0] are the payload.|
| ack_o    | 1    | Output | Acknowledges data receipt; active only if the FIFO is not full. |
 
#### Output Interface (DUT -> Consumers)
| Signal Name    | Bits | Direction | Description |
| -------- | ------- | ------------| ------------ |
| req_o  | 4    | Output  | Request vector; req_o[i] is active if data is destined for channel i. | 
| data_o | 4x10     | Output  | Contains the valid data for the corresponding channel. |
| ack_i    | 4    | Input | Acknowledge vector; ack_i[i] signals that consumer i has retrieved the data. |


## Functional Logic
### Input Handling
Writing to the FIFO occurs when both req_i and ack_o are active. The ack_o signal acts as a "ready" flag, dropping to 0 if the internal buffer is full (fifo_full_o), forcing the producer to wait.
### Output Routing & Consumption
The module inspects the packet at the FIFO's current read pointer (memory[rd_cnt_o]):
- Decoding: If data[9:8] is 00, 01, 10, or 11, it activates req_o[0], req_o[1], req_o[2], or req_o[3] respectively.
- Consumption: A packet is removed from the FIFO (incrementing rd_cnt_o) when any of the ack_i signals are active.
- Logic Formula: rd_i = ack_i[0] | ack_i[1] | ack_i[2] | ack_i[3].

### Corner Cases
- FIFO Full: ack_o transitions to 0 to prevent data overwriting.
- FIFO Empty: All req_o signals are deactivated and data_o is set to 0.
- Asynchronous Reset: Activating rst_i immediately resets FIFO pointers and control signals to 0.

## State Machines (FSM)
The module's operation is governed by two main Finite State Machines:
- Input FSM: Manages the IDLE and ACK_ACTIVE states for memory writing.
- Output FSM: Manages WAIT_DATA (waiting for FIFO data) and REQUEST (sending data to the consumer).
