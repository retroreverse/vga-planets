#!/usr/bin/env python3
"""Rebuild the DOS programs of VGA Planets 3.20 and HOST 3.22.047 from BASIC source and verify
every one of them against a fresh copy extracted from the original archives.

    python3 build.py              everything
    python3 build.py host322 ref  only these programs

Compiler: Microsoft BASIC PDS 7.1 (BC 7.10, LINK 5.10) under emu2.  Four programs (both HOST.EXE,
HCONFIG, REF) were compressed with PKLITE 1.15 after linking; tools/pklite115.py does the same.
Nothing is patched after LINK.  The archives are only read.
"""
import os
import hashlib
import io
import shutil
import subprocess
import sys
import zipfile
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / "tools"))
import pds  # noqa: E402
import pklite115  # noqa: E402

SRC, OBJ, OUT, REF = ROOT / "src", ROOT / "obj", ROOT / "out", ROOT / "ref"
ZIPS = Path(os.environ.get('RETRO_WORKSPACE', '.')) / 'research/door-trials/classic-doors/vga-planets'
ARCHIVES = {
    "host32247.zip": "a6c16de64fa817b97231cb32eb249465e3994783c437eba621ba46b630ae606e",
    "vp320.zip": "8104dd2d1651649e0b1a379763a42931567b22d937e118ef4c287509c700b0b6",
}
# pinned tools
TOOLS = {
    "toolchain/pds71/BC.EXE": "3112bcc99a8d4d9e28bd16085a4592c3f251fea0dfaf0aa63ca4525d7611028d",
    "toolchain/pds71/LINK.EXE": "163d8b86c18b93ccae9b2380d850cd42a9a5e1fd89a163b16170979afbbabb07",
    "toolchain/pds71/BCL71EFR.LIB": "0e849aecb3d43e0f5cacd8d5437f9ad918a2989279ef4c7cf3b765b0850d40e7",
    "toolchain/pds71/QBX.LIB": "73d9bfe1694051d2227225306d8739c5115b7e3d19405f9b1a954e87c7ddc2d7",
    "toolchain/tasm/TASM.EXE": "c338721a4280f0302a4ba5505a94da2057fa155a83fa512379eecc83738013df",
}

# compiler options: far strings (/Fs), 80286 code (/G2), /E: ON ERROR, /X: RESUME
STD = "/O/Ot/T/C:512/Fs/G2"
RT, QBX = "BCL71EFR.LIB", "QBX.LIB"
HOSTSTUBS = "NOCOM NOEDIT NOLPT NOISAM SMALLERR TSCNIOFR NOFLTIN".split()
HOSTLINK = ("/EX /NOE /F /PACKC", HOSTSTUBS, [QBX, RT])


def author(tail):
    """copyright text the author gave PKLITE instead of PKWARE's"""
    return b"(c) 1991-1995 Tim Wisseman " + bytes.fromhex(tail) + b"\x07"


# source directory: modules, compiler options, (link options, stub objects, libraries),
# PKLITE arguments, original (archive, member inside a self-extracting archive or None)
PROGRAMS = {
    "host322": (["HOST", "VCRNOP", "HOSTII", "HOSTIII", "HOSTIV"], STD + "/E", HOSTLINK,
                dict(xor_seed=63320, text=author("949067836967a9867197858e74bfc48489b6b86a7d6b9da780")), ("host32247.zip", None, "HOST.EXE")),
    "host320": (["HOST", "VCRNOP", "HOSTII", "HOSTIII", "HOSTIV"], STD + "/E", HOSTLINK,
                dict(xor_seed=39835, text=author("7486997dc185c6c16ba47291b067b18664bbbd8866abb78468")), ("vp320.zip", "VP320D1.EXE", "HOST.EXE")),
    "planets": (["PLANETS", "SHIPDIS", "PLANDIS", "PLANETS2", "BASEDIS"], STD,
                ("/EX /NOE", "NOHERC NOEGA NOLPT NOEDIT NOCGA NOOGA".split(), [RT, QBX]), None,
                ("vp320.zip", "VP320D3.EXE", "PLANETS.EXE")),
    "vcr": (["VCR"], STD, ("/EX /NOE", [], [RT]), None, ("vp320.zip", "VP320D3.EXE", "VCR.EXE")),
    "master": (["MASTER", "MMOUSE"], STD + "/E/X", ("/EX /NOE", [], [RT, QBX]), None,
               ("vp320.zip", "VP320D1.EXE", "MASTER.EXE")),
    "maketurn": (["MAKETURN"], STD, ("/EX /NOE", "NOGRAPH NOLPT NOEVENT".split(), [RT]), None,
                 ("vp320.zip", "VP320D3.EXE", "MAKETURN.EXE")),
    "unpack": (["UNPACK"], STD, ("/EX", [], [RT]), None, ("vp320.zip", "VP320D3.EXE", "UNPACK.EXE")),
    "hconfig": (["HCONFIG"], STD, ("/EX", [], [RT]), dict(), ("vp320.zip", "VP320D1.EXE", "HCONFIG.EXE")),
    "rconfig": (["RCONFIG"], STD + "/E/X", ("/EX /NOE", [], [RT]), None, ("vp320.zip", "VP320D3.EXE", "RCONFIG.EXE")),
    "cplayer": (["CPLAYER", "CPLAYER2"], STD + "/E", ("/EX /NOE", [], [RT]), None,
                ("vp320.zip", "VP320D1.EXE", "CPLAYER.EXE")),
    "sendmess": (["SENDMESS"], STD, ("/EX", [], [RT]), None, ("vp320.zip", "VP320D1.EXE", "SENDMESS.EXE")),
    "namerace": (["NAMERACE"], STD, ("/EX /NOE", [], [RT]), None, ("vp320.zip", "VP320D2.EXE", "NAMERACE.EXE")),
    "ref": (["REF"], STD + "/E", ("/EX", [], [RT]), dict(xor_seed=3848, reserve=80),
            ("vp320.zip", "VP320D3.EXE", "REF.EXE")),
    "install": (["INSTALL"], STD, ("/EX", [], [RT]), None, ("vp320.zip", None, "INSTALL.EXE")),
}

def sha(data):
    return hashlib.sha256(data).hexdigest()


def fresh_references():
    """extract the originals again; returns program -> path"""
    shutil.rmtree(REF, ignore_errors=True)
    for name, want in ARCHIVES.items():
        data = (ZIPS / name).read_bytes()
        if sha(data) != want:
            sys.exit(f"{ZIPS / name}: unexpected SHA-256")
        d = REF / name.split(".")[0]
        d.mkdir(parents=True)
        zipfile.ZipFile(io.BytesIO(data)).extractall(d)
    for sfx in sorted((REF / "vp320").glob("VP320D?.EXE")):        # LHA self-extractors
        d = sfx.with_suffix("")
        d.mkdir()
        subprocess.run(["7z", "x", "-y", f"-o{d}", str(sfx)], capture_output=True)
    refs = {}
    for prog, spec in PROGRAMS.items():
        arc, sfx, member = spec[4]
        d = REF / arc.split(".")[0]
        refs[prog] = d / sfx.split(".")[0] / member if sfx else d / member
    return refs


def compile_module(job):
    prog, mod, opts = job
    wd = OBJ / prog
    text = (SRC / prog / f"{mod}.BAS").read_bytes().replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
    mwd = wd / mod.lower()           # BC under emu2: one directory per module, so they can run in parallel
    mwd.mkdir(parents=True)
    (mwd / f"{mod}.BAS").write_bytes(text)
    obj, _ = pds.bc(str(mwd), mod, opts + " ")
    shutil.copy(obj, wd / f"{mod}.OBJ")


def link_program(prog):
    mods, _, (lopts, stubs, libs), pk, _ = PROGRAMS[prog]
    wd = OBJ / prog
    exe = PROGRAMS[prog][4][2]
    pds.put(str(wd), *[s + ".OBJ" for s in stubs])
    path, _ = pds.link(str(wd), mods + stubs, exe[:-4], lopts, libs)
    data = Path(path).read_bytes()
    if pk is not None:
        data = pklite115.pack_mz_exe(data, **pk)
    out = OUT / prog / exe
    out.parent.mkdir(parents=True)
    out.write_bytes(data)
    return out


def main():
    want = [p.lower() for p in sys.argv[1:]] or list(PROGRAMS)
    if bad := [p for p in want if p not in PROGRAMS]:
        sys.exit(f"unknown program {bad}; known: {' '.join(PROGRAMS)}")
    for rel, digest in TOOLS.items():
        if sha((ROOT / rel).read_bytes()) != digest:
            sys.exit(f"{rel}: unexpected SHA-256")
    shutil.rmtree(OBJ, ignore_errors=True)
    shutil.rmtree(OUT, ignore_errors=True)
    refs = fresh_references()
    jobs = [(p, m, PROGRAMS[p][1]) for p in want for m in PROGRAMS[p][0]]
    with ProcessPoolExecutor() as pool:
        list(pool.map(compile_module, jobs))
        outs = dict(zip(want, pool.map(link_program, want)))
    failed = 0
    for prog in want:
        out, ref = outs[prog], refs[prog]
        rc = subprocess.run(["cmp", "-s", out, ref]).returncode
        a, b = sha(out.read_bytes()), sha(ref.read_bytes())
        ok = rc == 0 and a == b
        failed += not ok
        print(f"{'OK  ' if ok else 'FAIL'} {str(out.relative_to(ROOT)):<26} {out.stat().st_size:>7} bytes  "
              f"cmp={rc}  sha256={a}" + ("" if ok else f"  expected {b} ({ref.stat().st_size})"))
    print(f"{len(want) - failed} of {len(want)} byte-identical")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
