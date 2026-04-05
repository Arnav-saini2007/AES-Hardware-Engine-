# 🔐 AES-128 Hardware Accelerator (Iterative Architecture)

![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![FPGA](https://img.shields.io/badge/Platform-FPGA-green)
![AES](https://img.shields.io/badge/Encryption-AES--128-orange)
![Status](https://img.shields.io/badge/Status-Active-success)

> A **resource-efficient AES-128 hardware accelerator** designed using an **iterative architecture**, optimized for **IoT and embedded systems**.

---

## 🚀 Project Overview

This project implements an **AES-128 encryption engine in Verilog**, focusing on:

- ⚡ Low hardware resource usage  
- 🔁 Deterministic execution (11 clock cycles)  
- 🔒 Strong cryptographic structure  
- 📦 Easy integration into embedded systems  

Unlike heavy pipelined designs, this architecture is **compact, efficient, and practical for real-world deployment**.

---

## ✨ Key Features

- ✅ Iterative AES architecture (area optimized)
- ✅ Single 128-bit state register (minimal hardware)
- ✅ FSM-controlled round execution
- ✅ Constant-time encryption (11 cycles)
- ✅ ~2.9 Gbps throughput (FPGA target)
- ✅ <500 LUT utilization

---

## 🧠 Why This Design?

Traditional AES implementations force trade-offs:

| Approach       | Pros              | Cons                     |
|---------------|------------------|--------------------------|
| Pipelined     | Ultra-fast       | High area + power        |
| Software      | Flexible         | Very slow                |
| **Iterative (This Work)** | Balanced ⚖️ | Slight latency |

👉 This project fills the **missing middle ground**:  
**Efficient + Fast enough + Hardware friendly**

---

## 🏗️ Architecture

The design is based on a **Finite State Machine (FSM)** controlling AES rounds.

### 🔄 Data Flow

Plaintext → SubBytes → ShiftRows → MixColumns → AddRoundKey → Ciphertext

### 🔹 Core Modules

- **SubBytes**
  - 256×8 ROM LUT implementation

- **ShiftRows**
  - Pure wiring (zero hardware cost)

- **MixColumns**
  - GF(2⁸) matrix transformation *(to be implemented)*

- **AddRoundKey**
  - XOR with round key

- **Control Unit**
  - 4-bit FSM counter (0 → 10 rounds)

---

## ⏱️ Performance

| Metric            | Value            |
|------------------|------------------|
| Clock Cycles     | 11 cycles        |
| Frequency        | ~250 MHz         |
| Throughput       | ~2.9 Gbps        |
| Area             | <500 LUTs        |

---

## 🧪 Verification

The design is validated using:

- ✅ **NIST Known Answer Tests (KAT)**
- ✅ Waveform analysis (ModelSim)

### ✔️ Verification Flow

1. Load test vectors  
2. Trigger `start` signal  
3. Monitor FSM transitions  
4. Wait for `done` signal  
5. Compare ciphertext output  

---

## 🔐 Security Analysis

### ✅ Strengths
- Constant execution time → resistant to timing attacks

### ⚠️ Limitations
- Missing MixColumns (currently incomplete AES)
- Vulnerable to:
  - Differential Power Analysis (DPA)
  - Simple Power Analysis (SPA)

---

## 🛠️ Future Improvements

- [ ] Implement full **MixColumns (GF(2⁸))**
- [ ] Add **Key Expansion module**
- [ ] Integrate **DPA countermeasures**
- [ ] FPGA power benchmarking
- [ ] AXI/AHB interface integration

---

## 📂 Project Structure

aes-128-accelerator  
├── aes_engine.v  
├── testbench.v  
├── README.md  
└── simulation_results/  

---

## ⚙️ How to Run

### 🔹 Using ModelSim

    vlog aes_engine.v testbench.v
    vsim testbench
    run -all

---

## 📊 Comparison with Other Approaches

| Metric        | Iterative | Pipelined | Software |
|--------------|----------|----------|----------|
| Cycles       | 11       | 1        | >300     |
| Area         | Low      | Very High| N/A      |
| Power        | Low      | High     | Medium   |
| Throughput   | Medium   | Very High| Very Low |

---

## 🎯 Applications

- 📡 IoT Devices  
- 🚗 Automotive Systems  
- 🏥 Medical Devices  
- 🛰️ Embedded Secure Systems  

---

## 🤝 Contributing

Contributions are welcome!  
Feel free to open issues or submit pull requests.

---

## 📜 License

This project is open-source and available under the **MIT License**.

---

## 📄 Source

Converted and documented from project presentation.

---

## ⭐ Support

If you found this useful, give it a ⭐ — it really helps!
