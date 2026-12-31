# VGA Planets (DOS & WinPlan)

<!-- RECONSTRUCTION_STATUS -->
## Reconstruction Status

- **Version:** DOS Host v3.22.047 & v3.20 / DOS Client v3.20 (`dos/`); WinPlan v3.52.007 (`win/`)
- **Platform & Compiler:**
  - **DOS (`dos/`):** DOS 16-bit; Microsoft BASIC PDS 7.1 (`BC` + `LINK 5.10`) + PKLITE 1.15 reimplementation
  - **Windows (`win/`):** Win16; Microsoft Visual Basic 3.0 (under Wine)
- **Byte-Exact Status:**
  - **DOS (`dos/`):** Byte-exact (`cmp -s` exit 0 on all 14 EXEs: `HOST` [both], `PLANETS`, `VCR`, `MASTER`, `MAKETURN`, `UNPACK`, `HCONFIG`, `RCONFIG`, `CPLAYER`, `SENDMESS`, `NAMERACE`, `REF`, `INSTALL`).
  - **Windows (`win/`):** Not byte-exact — 0/4 identical, but **100% of p-code segments are byte-identical across all 4 EXEs** (`VSHIP` 4/5, `SHIPS` 7/8, `SETUP1` 6/7, `WINPLAN` 74/76 at exact reference size 1,094,993 bytes).
- **Humanization Status:**
  - **DOS (`dos/`):** Humanized — all 14 programs (28 `.BAS` modules) use idiomatic 1990s BASIC PDS 7.1 names for `TYPE`s/fields, procedures, globals, locals, and labels with file/procedure docblocks (0 address-derived placeholders remaining).
  - **Windows (`win/`):** Humanized — 0 remaining `a000000000000`/`b000000000000` or zero-padded procedure/field placeholders across all 4 projects (301 `WINPLAN` procedures + 49 `Type` fields renamed; 81 file headers + 324 `Sub`/`Function` docblocks added with 0 p-code regressions).
<!-- /RECONSTRUCTION_STATUS -->

> **Architecture Note:** DOS VGA Planets (Microsoft BASIC PDS 7.1) and WinPlan (Microsoft Visual Basic 3.0 `.FRM`/`.VBX` event-driven Win16 app) are distinct languages and UI architectures without a shared preprocessor, so their source trees live side-by-side under [`dos/`](dos/) and [`win/`](win/) with a unified build selector below.

## Build & Verify

```sh
# Build DOS (default, 100% byte-exact)
python3 build.py
python3 build.py --version dos NAMERACE

# Build WinPlan (Win16 VB3)
python3 build.py --version win

# Build both
python3 build.py --version all
```

See also: [dos/README.md](dos/README.md), [win/README.md](win/README.md).

## Preservation & Rights Disclaimer

I claim **no ownership, copyright, or rights of any kind** over this software or this reconstructed source code. All rights remain with the original author(s) and rights holder(s).

This full decompilation is shared solely for historical preservation, education, bug fixing, and keeping decades-old software running on modern systems where the original source code is no longer publicly available. With modern LLMs, anyone can already decompile legacy binaries like this on their own—by sharing the finished reconstruction, I hope to save others from repeating the exact same compute-heavy experiments, wasting time, money, and electricity, and driving up power and GPU prices for everyone else.

- **If you are the original rights holder and lost your source code:** You are completely free to take this reconstruction and make it your own.
- **If you are the original rights holder and do not want this code hosted here:** Please contact me and I will gladly remove the reconstructed source code right away. If removed, I will replace it with a deterministic decompiler and script pipeline so that anyone who already owns an original binary can regenerate the code locally without needing an LLM—avoiding the wasted power, money, time, and hardware/energy cost of repeating the work.
