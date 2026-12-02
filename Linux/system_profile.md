# System Profile

> Collected on macOS (Apple Silicon) using macOS system commands alongside POSIX/Linux command workflows.

| Component | Specification |
| --- | --- |
| CPU Model Name & Cores | Apple M5 (10 cores) |
| Total & Free/Available RAM | 16 GB total (see `vm_stat` page counts in `Linux/commands_output.txt`) |
| Primary Storage Size & Type | 494.3 GB (460Gi APFS) Solid State (SSD) |
| Operating System & Kernel Version | macOS 27.2.1 (Build 26B131) — Darwin 27.2.0 (`arm64`) |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)
- 75 ÷ 2 = 37 remainder **1**
- 37 ÷ 2 = 18 remainder **1**
- 18 ÷ 2 = 9 remainder **0**
- 9 ÷ 2 = 4 remainder **1**
- 4 ÷ 2 = 2 remainder **0**
- 2 ÷ 2 = 1 remainder **0**
- 1 ÷ 2 = 0 remainder **1**

Reading remainders bottom-to-top: **1001011**

### Binary 110101 to Decimal (Positional Weight Method)
- (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)
- = 32 + 16 + 0 + 4 + 0 + 1
- = **53**

### Why Computers Use Binary Internally
Computers use binary internally because electronic circuits and transistors reliably distinguish between two distinct voltage states (off/on or low/high) without noise errors.
