# VGA Planets (DOS): byte-identical BASIC sources

<!-- RECONSTRUCTION_STATUS -->
## Reconstruction Status

- **Version:** Host v3.22.047 & v3.20 / Client v3.20
- **Platform & Compiler:** DOS 16-bit; Microsoft BASIC PDS 7.1 (`BC` + `LINK 5.10`) + PKLITE 1.15 reimplementation
- **Byte-Exact Status:** Byte-exact (`cmp -s` exit 0 on all 14 EXEs: `HOST` [both], `PLANETS`, `VCR`, `MASTER`, `MAKETURN`, `UNPACK`, `HCONFIG`, `RCONFIG`, `CPLAYER`, `SENDMESS`, `NAMERACE`, `REF`, `INSTALL`).
- **Humanization Status:** Humanized — all 14 programs (28 `.BAS` modules) have idiomatic 1990s BASIC PDS 7.1 names for `TYPE` records/fields, `SUB`/`FUNCTION` procedures, `COMMON SHARED`/module variables, locals, parameters, and labels, with file header banners and procedure docblocks (0 address-derived placeholders remaining).
<!-- /RECONSTRUCTION_STATUS -->

`python3 build.py` deletes `obj/`, `out/` and `ref/`, extracts the originals again from
`research/door-trials/classic-doors/vga-planets/{host32247,vp320}.zip` (read only, SHA-256 pinned),
compiles, links, and compares each program with `cmp -s` and SHA-256. It needs `7z`.

All 14 programs match: HOST 3.22.047 and 3.20, PLANETS, VCR, MASTER, MAKETURN, UNPACK, HCONFIG,
RCONFIG, CPLAYER, SENDMESS, NAMERACE, REF, INSTALL.

## Toolchain
- BASIC PDS 7.1: `BC /O/Ot/T/C:512/Fs/G2` (plus `/E`, or `/E/X`), `LINK 5.10 /EX`, library BCL71EFR.
  Per-program link options and stub objects are in the table in `build.py`.
- HOST (both), HCONFIG and REF were compressed with PKLITE 1.15 after linking.
  `tools/pklite115.py` reimplements that packer; its loader stubs are assembled from `src/pklite`.
  Values that cannot come from BASIC source are passed as parameters: PKLITE's `-e` encryption seed
  (`xor_seed`), the author's text in place of PKWARE's copyright line, and for REF 80 extra
  paragraphs of memory (`reserve`; the reason for that value is not known).

## Sources
The original names are not in the executables. All 28 `.BAS` modules across the 14 programs have been
humanized with idiomatic 1990s BASIC PDS 7.1 identifiers inferred from VGA Planets 3.x file formats,
strings, and logic (`ShipRec`, `PlanetRec`, `BaseRec`, `HostConfigRec`, `VcrRec`, etc.), plus file
headers and `SUB`/`FUNCTION` docblocks, while preserving 100% byte-identical compilation under BC 7.1.
Statement structure is what BC needs to produce the same code; where two spellings compile
to the same bytes, the original spelling is unknown.

## Decompiler (`tools/`, needs `capstone`; not used by build.py)
`unpackall.py` (references to `work/unp`), `go.sh PROG` (generate to `work/gen` and compare every
procedure), `fit2.py PROG` (search undecided statement forms, kept in `flips_*.json`), `qbcfg.py`
(per-program facts and hand corrections), `reg.sh` (all programs), `mk.py`/`lk.py` (link and compare).
RCONFIG and MASTER also need `etfit.py` after generating. NAMERACE was written by hand.
`src/` is authoritative: later decompiler changes alter some spellings without changing the code.

### Plain DOS Build

On MS-DOS / FreeDOS / DOSBox with the period toolchain on `PATH`, run [`BUILD.BAT`](BUILD.BAT).

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
