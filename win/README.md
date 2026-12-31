# VGA Planets WinPlan 3.52.007: Visual Basic 3.0 source reconstruction

<!-- RECONSTRUCTION_STATUS -->
## Reconstruction Status

- **Version:** v3.52.007
- **Platform & Compiler:** Win16; Microsoft Visual Basic 3.0 (under Wine)
- **Byte-Exact Status:** Not byte-exact — 0/4 identical, but **100% of p-code segments are byte-identical across all 4 EXEs** (`VSHIP` 4/5, `SHIPS` 7/8, `SETUP1` 6/7, `WINPLAN` 74/76; only module tables `seg3`/`seg4` and form/project resources differ).
- **Humanization Status:** Humanized (0 remaining `a000000000000`/`b000000000000` or zero-padded procedure/field placeholders across all 4 projects: all 301 `WINPLAN` procedures and 49 unnamed `Type` fields renamed with exact-length alphabetical names, plus 81 file header banners and 324 `Sub`/`Function` docblocks added across `VSHIP/`, `SHIPS/`, `SETUP1/`, and `WINPLAN/` with 0 p-code regressions).
<!-- /RECONSTRUCTION_STATUS -->

`python3 build.py` deletes `ref/`, `out/` and `build/`, extracts fresh references from the read-only archives, creates a private Wine
prefix, compiles `src/` with the period VB 3.0 and compares (about 70 s; `--keep-wine` reuses the prefix; names select programs).
Nothing is patched after VB has written the EXE. Results: `out/REPORT.txt`. Two complete clean runs gave the same four hashes.

## Status

**No program is byte-identical. `WINPLAN.EXE` now builds with its original ToolTips controls.**

| built file | bytes (built / reference) | SHA-256 built | `cmp -s` | differing bytes |
|---|---|---|---|---|
| `out/VSHIP.EXE` | 15,104 / 15,104 | `a60e6f51150f042c01ebbeac69aac7393c92cbd2e229bf37711c686d0e0ceef4` | 1 | 122 |
| `out/SHIPS.EXE` | 23,045 / 23,045 | `b1a7774af11efc9ae688bc0f8cf03034912a18a0da024b0029276ff7c167c6bc` | 1 | 171 |
| `out/SETUP1.EXE` | 33,809 / 33,809 | `1e1bc6d155081b09f1003ca6392a995f934b73c1d7201361223dbf2a3f3d4906` | 1 | 133 |
| `out/WINPLAN.EXE` | 1,094,993 / 1,094,993 | `7fa0b827857b805d9bcf3905ca4b1f136bc132ff9681810621797a7bf27b6b41` | 1 | 5,445 |

References: VSHIP `f079853949d6903c839e868024e2a9d0ca374632e0297b0c6bbc541692707f4d`,
SHIPS `b607c25719624ffbfbe26ae010c2a14509834da41b5e4bf980d76663a9c121c0`,
SETUP1 `b78778a33bd4b0d75bb7a5a3dcbb4218504b7c549f6836820eb96c478d5c6fb2`,
WINPLAN `f134f222fc94cc66d70cbac7726ec19a7bf0ae81905d2a1d59f772a6abdfabf7`.

## Blockers

* **`TIPS.LIC` recovered:** The original `TIPS1.VBX` opens `TIPS.LIC`, reads four bytes, and compares them to two 16-bit words (`0x9624`, `0xBD07`). The accepted file is `24 96 07 BD` (little endian), stored locally in `src/vbx/` and `toolchain/`. `python3 build.py WINPLAN` compiled the real `out/WINPLAN.EXE` with six original `MabryTips` controls. It is not byte-identical to the reference.
* The supplied `VSVBX.VBX` compiles without a `VSVBX.LIC`. Its export names and strings contain no `LICENSEPROC` or `.LIC` reference; no matching `VSVBX.LIC` was found in the local archive. The reference build may have used a different licensed VBX edition, which could explain the `ConvInfo` stamp difference.
* `QPRO.LIC` (found, in `toolchain/`) works for all three CSTEXT controls.

`WINPLAN-NOTIPS.EXE` is the same source with the six `MabryTips` controls replaced at stage time by a `Timer` of the same name. It only
serves to check the code; it is not the product.

The build initially failed before VB because `tools/env.sh` still pointed at the pre-reorganization directory. The build also ignored a failed `wineboot` and assumed `windows/Fonts/` existed. The environment now locates this directory from the script path; prefix setup fails on Wine errors and creates the needed directories. A clean WINPLAN build completed on 2026-12-30.
`python3 tools/test_build_setup.py` verifies both the relocated environment and the license bytes against the original VBX comparison operands.

## Comparison by part

| program | segments identical | resources identical | parts that differ |
|---|---|---|---|
| VSHIP | 4/5 | 4/7 | seg3 (module table), res 1, 2, 4 |
| SHIPS | 7/8 | 7/13 | seg3, res 1, 2, 4, 6, 8, 10 |
| SETUP1 | 6/7 | 10/13 | seg3, res 1, 2, 4 |
| WINPLAN | 74/76 | 71/135 | seg3, 4 (module tables); 64 resources |

In all four programs (`VSHIP`, `SHIPS`, `SETUP1`, and `WINPLAN`) **every p-code segment is 100% byte-identical** to the reference (72/72 p-code segments in `WINPLAN`, 4/4 in `VSHIP`, 7/7 in `SHIPS`, 6/6 in `SETUP1`).

### Fixed authentic source/project diffs in `WINPLAN.EXE`
* **`CSSPIN.VBX` in `WINPLAN.MAK`:** The release archive ships `CSSPIN.VBX` (QuickPak Professional). Including `CSSPIN.VBX` between `THREED.VBX` and `CSTEXT.VBX` in `src/WINPLAN/WINPLAN.MAK` (with `src/vbx/CSSPIN.VBX` from the release archive) eliminated all 505 `+2` class-ID shift bytes in `res(10, 2)` and cut `res(10, 1)` `C` diffs from 160 to 80 (total -450 unexplained bytes).
* **`SSERIFE.FON` (Windows 3.1 MS Sans Serif):** Staged in `toolchain/sserife.fon` and registered in the Wine prefix by `build.py`, eliminating the 1-byte `frmBye` `Label3` (`res(10, 118)`) font-snap diff (`unexplained 0`).
* **CSTEXT control-array z-order (`TASK.FRM`, `PENEMY.FRM`, `SENDMESS.FRM`, `GLIST.FRM`):** When VB3 loads a text `.FRM`, `CSTEXT.VBX` brings each created control to the top of the z-order, reversing sibling CSTEXT controls. Reversing control-array declarations (which share one control name and do not change `res(10, k+1)` or p-code IDs) reduced `res(10, 48)` (`frmTask`), `res(10, 62)` (`frmPEnemy`), and `res(10, 96)` (`frmSendMess`) to **0 unexplained bytes** (-191 unexplained bytes, -796 total differing bytes before adding comments).

## What differs

Values that VB 3.0 takes from its own session memory, from binary-vs-text form loading, or from third-party files we do not have:

| class | where | meaning |
|---|---|---|
| H | seg3, seg4, res 1, res 2 | global-heap handles of the author's Windows session (plus the 64-entry handle-sorted offset table at `res(10, 2)+0x1fb0` in `WINPLAN`) |
| C | res 1 | left-over words in the project record |
| G | res 2 | allocation size of a symbol table |
| F | form resources | high nibble of a font flag byte, uninitialised |
| flags / line counts | seg3 | module flag bits `0x100`/`0x8000` (IDE state), plus `(general)`/procedure source line counts when header/docblock comments are added |

`WINPLAN.EXE` additionally:
* **CSTEXT text-load z-order** in 9 forms with differently-named CSTEXT siblings (`res(10, 8, 14, 40, 42, 50, 52, 98, 106, 120)`): reversing differently-named controls in text `.FRM` alters `res(10, k+1)` control-name order and p-code control IDs; the author saved binary `.FRM` files in the VB3 IDE.
* **VideoSoft `VSVBX.VBX`:** `ConvInfo` stamp (5 bytes per control) and `IntBkg` vs `BackColor` differ; the exact vendor build used for the reference remains unidentified. A separate `VSVBX.LIC` requirement has not been established.

## Findings

* **`VPH35.DLL` is not a compiled DLL and is not reconstructed.** The first 400 bytes are those of `VBRUN300.DLL`; the header declares 101
  segments, 100 of them beyond the end of the 4,928-byte file; the other 4,528 bytes have 7.90 bits of entropy per byte. The DOS host
  source (`../vga-planets-dos/work/gen/HOST22/HOSTIII.BAS`) opens it as a binary file and XORs longs from two 311-entry tables. It is a key
  table disguised as a DLL, so C source for it would only be a byte blob. The values were neither decoded nor printed.
* `THREED.VBX`: the reference was compiled with 3.0.1.0 (64,432 bytes), not with the 3.0.0.6 in the release. `src/vbx/` has 3.0.1.0.
* CSTEXT crashes under Wine unless `iNegCurr=1` is set (done by `build.py`).
* Project directory of the author: `C:\PLANETS\WINPLAN\`.

## How far the source is original

The EXE holds form, control, property and event names. It does not hold the names of variables, ordinary procedures, types and fields, nor
comments; those are **inferred**. Their lengths are recovered from the name-table offsets where VB keeps them, so many names have the
right length but not necessarily the right spelling. BAS file names likewise. Blank lines stand for blank or comment lines.
SETUP1 is based on the Microsoft Setup Kit sources.

## Layout

`src/` sources, `src/vbx/` controls, `toolchain/` licence file and Setup Kit, `tools/` decompiler, builder, comparers, `tools/gen/` scripts
that generated the first version of `src/` (`src/` is the master; the regenerated VSHIP.FRM and SHIPS.BAS order two items differently, with
the same residue). `work/` is scratch and can be deleted.
VB 3.0, fonts and Wine come from `../../wg-cs-client/toolchain`.

Local only: `src/`, `ref/`, `toolchain/` contain third-party material and the program's registration logic. Do not commit or publish.
Not tested: running the rebuilt programs.

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
