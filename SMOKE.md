# Toolchain smoke test

Tool: da65 V2.18 (cc65, Termux aarch64) -- same as jts-disasm.

Fixed-bank vectors, both variants (end of prg7):
- NMI   $C07B
- RESET $FF70
- IRQ   $FFF0

First rebuilds (2026-11-29, unseeded pipeline, no tentries):
- base: 8/8 PARITY-OK + ROM-PARITY-OK (262160B, crc32 e3c788b0)
- redux: 8/8 PARITY-OK + ROM-PARITY-OK (262160B, crc32 c9dbe1e2)
- discovery: base b0 30.2% b1 7.2% b2 4.8% b3 12.9% b4 14.6% b5 19.9%
  b6 17.8% b7 45.5%; redux within 1pp everywhere.
- vectors identical across variants; PRG differs 8.7% (11391B),
  CHR differs 32% (41874B, new Redux graphics).
- static survey: ind-jmp=0 in all banks both variants (computed
  dispatch lives in undiscovered code or uses RTS trampolines --
  the reference disassembly documents SwapToSavedPRG + bank-7
  helpers; lift follows that map).
- mapper writes: bank0=1, bank7=7 (bank-switch helper in fixed bank).

Conclusion: dumps are genuine, da65+ca65/ld65 chain is usable (full ROM
rebuilds byte-identical via make for both variants). Same Sunsoft-class
MMC1 board family, Nintendo first-party title with real battery SRAM.
