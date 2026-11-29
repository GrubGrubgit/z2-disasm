# Zelda II - The Adventure of Link (USA) -- disassembly repo

Device-local 6502 disassembly of Zelda II: The Adventure of Link (USA)
(NES, mapper 1/MMC1 with battery SRAM). Target: a ca65/ld65-reassemblable
disassembly that rebuilds byte-identical ROM.

ROMs (never committed; live at ../work/roms-new/):
- zelda-ii-usa.nes: size 262160B, crc32 e3c788b0 (base game)
- zelda-2-redux-v3.nes: size 262160B, crc32 c9dbe1e2 (Redux v3.0 Antilag
  main file; optional/ IPS variants NOT supported -- user combos)
Both: PRG 8x16KB = 131072B, CHR 16x8KB = 131072B, mapper 1 (MMC1),
battery SRAM, horizontal mirror. Vectors (both): NMI $C07B,
RESET $FF70, IRQ $FFF0.

Pipeline (tools/rebuild.sh, reproducible from either ROM alone): same
mechanism as jts-disasm -- split_rom.py -> harvest.py -> analyze.py ->
da65 -> ca65 -> ld65 -> per-bank cmp -> full ROM cmp. No game-specific
entry seeds yet; bank 7 starts from harvest entries + fixed-bank refs +
iNES vectors. Variant support: SUFFIX/ROM env select the work dir +
source ROM (default SUFFIX=zelda2 base; SUFFIX=zelda2-redux ROM=...
runs Redux into banks-zelda2-redux + info-zelda2-redux).
