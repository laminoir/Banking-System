# Banking System (8086 Assembly)

A console banking system written in **8086 assembly language** (MASM/TASM-style syntax with DOS interrupts), built for emu8086.

## Features
- **Account creation:** create a new account (savings or current) with a 2-digit PIN and an initial deposit
- **Login system:** login with 3 attempts; the account locks after 3 wrong attempts
- **Deposit:** add money to the account (balance capped at 9999)
- **Withdrawal:** withdraw money, blocked if the balance is insufficient
- **Daily withdrawal limit:** restricts the maximum amount withdrawn per day (5000)
- **Transaction history:** view previous deposits and withdrawals

## Files
- `bank_system.asm`: the source (507 lines), rebuilt from the printed listing in `;combine project 1.pdf`
- `;combine project 1.pdf`: the original source listing

## Run it
Open `bank_system.asm` in [emu8086](https://emu8086-microprocessor-emulator.en.softonic.com/) (or any 8086 assembler that supports `.MODEL SMALL` and DOS `INT 21H`), then compile and run.

## Concepts used
Macros (`PRINT_MSG`, `INPUT_2DIGIT`, `PRINT_DIGIT4`...), DOS interrupts for I/O, arrays of words/bytes in the data segment, conditional jumps and loops, register arithmetic.
