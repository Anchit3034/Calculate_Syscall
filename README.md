# Calculate_Syscall

A menu-driven 64-bit x86-64 NASM assembly calculator for Linux that combines raw Linux syscalls (`sys_read`, `sys_write`, `sys_exit`) with `libc` functions (`atoi`, `printf`).

## Overview

`Calculate_Syscall` (`Calc.asm`) prompts the user for two numbers and an operation, parses the input, performs the calculation in assembly, and prints the result.

- **Custom string length routine:** `_string_length` computes null-terminated string lengths before printing.
- **Raw Linux syscalls:** Uses `sys_write` (`rax = 1`) for prompts/menus, `sys_read` (`rax = 0`) for reading user input, and `sys_exit` (`rax = 60`) to terminate cleanly.
- **C standard library integration:** Calls `atoi` to convert string input into integers and `printf` to format and display the result.

## Operations

When run, the program displays a menu with the following options:

| Choice | Operation | Handler |
| :--- | :--- | :--- |
| `1` | Addition | `_addition` |
| `2` | Subtraction | `_subtraction` |
| `3` | Multiplication | `_multiple` |
| `4` | Division | `_divide` |
| Any other | Exit | `_exit` |

## Build & Run

Clone the repository:

```bash
git clone https://github.com/Anchit3034/Calculate_Syscall.git
cd Calculate_Syscall
```

Assemble with NASM and link with `gcc` (required for `extern printf` and `extern atoi`):

```bash
nasm -f elf64 Calc.asm -o Calc.o
gcc Calc.o -o calc
./calc
```

*(If your system builds PIE binaries by default and you hit relocation errors, pass `-no-pie` to `gcc`: `gcc -no-pie Calc.o -o calc`.)*

## Usage

Run `./calc` and follow the interactive prompts:

```text
Welcome to the calculator
What opertion you want to do
1->add
2->Sub
3->MUL
4->div
Any other ->Exit
Enter First Number: 10
Enter Second Number: 5
Enter Operation: 1
Addition Result is: 15
```

## Project Structure

```text
Calculate_Syscall/
├── Calc.asm
├── LICENSE
└── README.md
```

## License

This project is licensed under the [MIT License](LICENSE).