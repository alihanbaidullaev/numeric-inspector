# Assignment 1: Numeric Data Inspector

## A. Project Overview
In this assignment, I created a simple x86-64 assembly program named `numeric_inspector.asm` using NASM syntax. The goal was to learn how different data types are stored in memory, how to move data between memory and CPU registers, and how basic math operations work at a low level.

The program declares several variables of different sizes, copies them into 64-bit registers, saves them into new memory locations, and calculates basic math (`ADD`, `SUB`, `IMUL`, `DIV`, and signed addition). I verified all results using the SASM debugger.

---

## B. Environment and Program Structure
I used **SASM IDE** with the **NASM** assembler in **x86-64** mode and Intel syntax.

A NASM program has three main sections:
- `section .data` — stores initialized variables with known values (like `byte_value` or `first_number`).
- `section .bss` — reserves empty memory space for results during program execution (like `copy_byte` or `result_add`).
- `section .text` — contains the actual code and CPU instructions.

The program starts at the `main:` label, which is made visible with `global main`. Memory stores all our variables, while CPU registers (`RAX`, `RBX`, `RCX`, etc.) are fast temporary storage inside the processor where we load data to perform calculations.

---

## C. Data Representation

### Data Types and Constants
In `section .data`, I used four data directives:
- `db` (Define Byte) — 1 byte (8 bits). Used for `byte_value = 0x2A`.
- `dw` (Define Word) — 2 bytes (16 bits). Used for `word_value = 0x1234`.
- `dd` (Define Doubleword) — 4 bytes (32 bits). Used for `dword_value = 0x12345678`.
- `dq` (Define Quadword) — 8 bytes (64 bits). Used for `qword_value = 0x1122334455667788`, `first_number = 125`, `second_number = 8`, and `signed_number = -37`.

The difference between a variable and a constant (`MULTIPLIER equ 3`) is that a variable takes up real space in RAM, while a constant does not use any memory — NASM just replaces its name with `3` when compiling the code.

### Number Systems, Signed Integers, and Little-Endian
- **Conversions:** Decimal `42` is `00101010` in binary and `0x2A` in hexadecimal.
- **Signed integers:** Unsigned integers store only positive numbers (`0` and higher), while signed integers use two's complement to store both positive and negative numbers. To get `-37` in 64-bit two's complement, we take `37` (`0x0000000000000025`), invert all bits (`0xFFFFFFFFFFFFFFDA`), and add `1`, which gives `0xFFFFFFFFFFFFFFDB`.
- **Little-endian:** x86-64 stores the smallest byte first (at the lowest memory address). For `qword_value = 0x1122334455667788`, the bytes in memory are stored in reverse order: `88 77 66 55 44 33 22 11`.

---

## D. Implementation and Results

### How It Works
To load smaller variables into 64-bit registers cleanly, I used `MOVZX` for `byte_value` and `word_value` so the upper bits are filled with zeros. For `dword_value`, moving into `ECX` automatically clears the upper 32 bits of `RCX`. For 64-bit variables, I used normal `MOV`. Since x86-64 cannot copy directly from memory to memory, I moved values into registers first and then saved them to `.bss`.

For the math part:
- `ADD` and `SUB` calculated `125 + 8` and `125 - 8` in `RAX`.
- `IMUL` multiplied `125` by `8`.
- Before `DIV`, I cleared `RDX` using `xor rdx, rdx`. After `DIV`, the quotient stayed in `RAX` and the remainder stayed in `RDX`.
- For signed math, I added `8` to `-37` in `RAX` and got `-29` (`0xFFFFFFFFFFFFFFE3`).

### Results
- `copy_byte`: expected `0x2A` (42), got `42`
- `copy_word`: expected `0x1234` (4660), got `4660`
- `copy_dword`: expected `0x12345678` (305419896), got `305419896`
- `copy_qword`: expected `0x1122334455667788`, got `0x1122334455667788`
- `result_add` (`125 + 8`): expected `133`, got `133`
- `result_sub` (`125 - 8`): expected `117`, got `117`
- `result_imul` (`125 * 8`): expected `1000`, got `1000`
- `div_quot` (`125 / 8`): expected `15`, got `15`
- `div_rem` (`125 % 8`): expected `5`, got `5`
- `result_signed` (`-37 + 8`): expected `-29`, got `-29`

![SASM Debugger](docs/screenshots/Screenshot%202026-12-10%20102447.png)

---

## E. Data Representation Analysis (Questions)

1. **Difference between binary, decimal, and hexadecimal:** Decimal is base-10 (used by people), binary is base-2 (0s and 1s used by the CPU), and hexadecimal is base-16 (a shorter way to write binary numbers, where 1 hex digit = 4 bits).
2. **Convert 42 to binary and hex:** `42` in decimal = `00101010` in binary = `0x2A` in hex.
3. **Number of bits:** A byte has 8 bits, a word has 16 bits, a doubleword has 32 bits, and a quadword has 64 bits.
4. **Signed vs. unsigned integers:** Unsigned integers only hold non-negative values (`0` and up), while signed integers use the highest bit as a sign bit to hold both negative and positive values.
5. **Negative integer in two's complement:** Take the positive binary number, flip all bits (0 to 1, 1 to 0), and add `1`.
6. **Why x86-64 uses little-endian:** It makes it easier for the CPU hardware to read smaller parts of a number from the same starting address and perform addition byte by byte. For `qword_value = 0x1122334455667788`, the bytes in memory are ordered as `88 77 66 55 44 33 22 11`.
7. **CPU register vs. memory location:** Registers are inside the CPU and work almost instantly, while RAM is outside the CPU, uses addresses, and is slower.
8. **What happens with `MOVZX`:** It loads a smaller value (8-bit or 16-bit) into a 64-bit register and sets all remaining upper bits to `0`.
9. **`MOV` vs. `MOVZX`:** `MOV` copies data between operands of the same size, while `MOVZX` copies a smaller source into a larger register and fills the extra bits with zeros.
10. **Instruction pointer and general-purpose registers:** The instruction pointer (`RIP`) holds the address of the next instruction to execute, and general-purpose registers (`RAX`, `RBX`, etc.) store temporary data and math results.

---

## F. Instructions to Assemble and Run

1. Open **SASM IDE**.
2. Go to **Settings -> Build** and select **NASM** assembler and **x64** mode.
3. Open `src/numeric_inspector.asm`.
4. Press **F9** to build and run the code.
5. To check registers and memory, set a breakpoint at `xor rax, rax` before `ret`, press **F5** to start debugging, and look at the **Registers** and **Memory** windows.

---

## G. Reflection

Doing this task helped me understand how a computer actually works with numbers and memory at a low level. In languages like C++ or Python, you just write `a = b + c` and do not think about registers or data sizes. In assembly, you have to load everything into registers manually, watch the exact size of every variable, and remember rules like clearing `RDX` before division.

At first, it was a bit confusing to check results without normal console output, because I had to use the debugger and look at hex numbers in memory. Once I figured out how to add variables to the memory watch window in SASM, it became much easier to verify that all values were correct.
