#!/usr/bin/env python3
"""
Convert the casper_dsp SystemVerilog library to Verilog-2005 for Quartus Lite.

Quartus Prime Lite (24.1 and 25.1 tested) only accepts SystemVerilog-2005, and
casper_dsp uses newer syntax. sv2v (https://github.com/zachjs/sv2v) converts the
library to Verilog-2005; a few leftovers it cannot express are rewritten here.
The result is one file, casper_dsp_v2005.v, with every module still
parameterised. It is a generated artifact: regenerate it whenever casper_dsp
changes. `--check` tells you whether it is out of date (no sv2v needed).

    make_quartus_lib.py                 # (re)generate
    make_quartus_lib.py --check         # exit 1 if the generated file is stale

sv2v is looked up in --sv2v, then $SV2V, then PATH.
"""
import argparse
import hashlib
import os
import re
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MLIB_SCILAB = os.path.abspath(os.path.join(HERE, '..'))
DEFAULT_LIB = os.path.join(MLIB_SCILAB, 'hdl_sources', 'casper_dsp')
DEFAULT_OUT = os.path.join(MLIB_SCILAB, 'hdl_sources', 'casper_dsp_v2005', 'casper_dsp_v2005.v')


def rtl_files(lib):
    files = []
    for root, _, names in os.walk(os.path.join(lib, 'rtl')):
        files += [os.path.join(root, n) for n in names if n.endswith(('.sv', '.v'))]
    return sorted(files)


def source_hash(lib, files):
    h = hashlib.sha256()
    for f in files:
        h.update(os.path.relpath(f, lib).encode() + b'\0')
        h.update(open(f, 'rb').read() + b'\0')
    # the fix-ups are part of the output, so a change to this script also makes it stale
    h.update(open(os.path.abspath(__file__), 'rb').read())
    return h.hexdigest()


def git_describe(lib):
    try:
        rev = subprocess.run(['git', '-C', lib, 'rev-parse', '--short=12', 'HEAD'],
                             capture_output=True, text=True, check=True).stdout.strip()
        dirty = subprocess.run(['git', '-C', lib, 'status', '--porcelain', '--', 'rtl'],
                               capture_output=True, text=True, check=True).stdout.strip()
        return rev + ('-dirty' if dirty else '')
    except Exception:
        return 'unknown'


def find_sv2v(arg):
    for cand in (arg, os.environ.get('SV2V')):
        if cand and os.path.isfile(cand):
            return cand
    found = shutil.which('sv2v')
    if found:
        return found
    sys.exit('sv2v not found: pass --sv2v PATH, set $SV2V, or put it on PATH '
             '(https://github.com/zachjs/sv2v/releases)')


# ---------------------------------------------------------------- fix-ups
DIGIT_FN = ("\tfunction automatic [7:0] sv2v_digit;\n\t\tinput integer d;\n"
            "\t\tsv2v_digit = 8'd48 + d;\n\tendfunction\n")


def split_top_level(s):
    """Split on commas that are not inside (), [] or {} or a string."""
    parts, depth, cur, in_str = [], 0, '', False
    for ch in s:
        if ch == '"':
            in_str = not in_str
        if not in_str:
            if ch in '([{':
                depth += 1
            elif ch in ')]}':
                depth -= 1
            elif ch == ',' and depth == 0:
                parts.append(cur.strip())
                cur = ''
                continue
        cur += ch
    parts.append(cur.strip())
    return parts


def digits_expr(x, ndig):
    if ndig == 1:
        return 'sv2v_digit(%s)' % x
    if ndig == 2:
        return 'sv2v_digit((%s) / 10), sv2v_digit((%s) %% 10)' % (x, x)
    return 'sv2v_digit((%s) / 100), sv2v_digit(((%s) / 10) %% 10), sv2v_digit((%s) %% 10)' % (x, x, x)


def expand_itoa_concat(parts):
    """parts: the items of a {...} concatenation, some of them itoa(x).
    Returns an expression that picks the right fixed-width concatenation at
    elaboration time (numbers below 1000; each digit count is its own concatenation,
    the result is right-aligned so leading NULs are ignored by $readmemh)."""
    idx = [i for i, p in enumerate(parts) if p.startswith('itoa(')]
    args = {i: parts[i][len('itoa('):-1] for i in idx}

    def build(k, chosen):
        if k == len(idx):
            items = []
            for i, p in enumerate(parts):
                items.append(digits_expr(args[i], chosen[i]) if i in args else p)
            return '{' + ', '.join(items) + '}'
        i = idx[k]
        x = args[i]
        return ('((%s) >= 100) ? %s : ((%s) >= 10) ? %s : %s' % (
            x, build(k + 1, {**chosen, i: 3}), x, build(k + 1, {**chosen, i: 2}),
            build(k + 1, {**chosen, i: 1})))
    return '(' + build(0, {}) + ')'


def fix_strings(src, report):
    # 1. the helper functions that use the SV 'string' type become an 8-bit digit helper
    pat = re.compile(r"\tfunction automatic string (?:stage_file|itoa);.*?\n\tendfunction\n", re.S)
    src, report['string_functions_replaced'] = pat.subn(lambda m: DIGIT_FN, src)
    # 2. stage_file(DIR, s) is {DIR, "twiddle_stage", itoa(s), ".mem"}
    src = re.sub(r"stage_file\((\w+), (\w+)\)",
                 lambda m: '{%s, "twiddle_stage", itoa(%s), ".mem"}' % (m.group(1), m.group(2)), src)
    # 3. every .INIT_FILE({...}) concatenation that contains itoa(...)
    count, pos, start = 0, 0, re.compile(r"\.INIT_FILE\(\{")
    while True:
        m = start.search(src, pos)
        if not m:
            break
        op = m.end() - 1                      # the '{'
        depth, j = 0, op
        while True:
            depth += (src[j] == '{') - (src[j] == '}')
            if depth == 0:
                break
            j += 1
        body = src[op + 1:j]
        if 'itoa(' in body:
            new = expand_itoa_concat(split_top_level(body))
            src = src[:op] + new + src[j + 1:]
            pos = op + len(new)
            count += 1
        else:
            pos = j
    report['file_name_concats_expanded'] = count
    return src


def fix_all(src):
    report = {}
    # module-level 'input reg': sv2v keeps reg for ports that had a default value;
    # the default is already applied at every instantiation. Function arguments are
    # indented two tabs and are legal, so only one-tab declarations change.
    src, report['input_reg'] = re.subn(r'^\tinput reg ', '\tinput wire ', src, flags=re.M)
    # assignment-pattern initialiser sv2v leaves unflattened (single_port_ram, GENERIC)
    pat = re.compile(r"(reg \[\(LATENCY \* DATA_WIDTH\) - 1:0\] pipe = )'\{\s*LATENCY - 1: INIT_OUT,"
                     r"\s*default: 1'sb0\s*\};")
    src, report['pipe_init'] = pat.subn(
        r"\1{(LATENCY * DATA_WIDTH){1'b0}} | (INIT_OUT << ((LATENCY - 1) * DATA_WIDTH));", src)
    src = fix_strings(src, report)
    return src, report


def verify(src):
    """Constructs Quartus Lite's Verilog-2005 parser cannot take. Empty list = fine."""
    problems = []
    checks = [
        (r"'\{", "assignment pattern ('{)"),
        (r"\bstring\b", "'string' type"),
        (r"\$(fatal|error|warning)\b", "elaboration system task"),
        (r"^\s*(typedef|struct|interface|package|import)\b", "SystemVerilog declaration"),
        (r"^\tinput reg ", "module-level 'input reg'"),
        (r"\b(always_comb|always_ff|always_latch)\b", "SystemVerilog always"),
    ]
    for pattern, what in checks:
        for m in re.finditer(pattern, src, re.M):
            line = src.count('\n', 0, m.start()) + 1
            problems.append('line %d: %s' % (line, what))
    return problems


# ---------------------------------------------------------------- main
HEADER = """\
// casper_dsp_v2005.v -- GENERATED, do not edit.
// Verilog-2005 version of the casper_dsp library for Quartus Prime Lite.
// Regenerate with scilab_library/utils/make_quartus_lib.py (see its docstring).
//   casper_dsp commit : {commit}
//   sv2v              : {sv2v}
//   source hash       : {hash}
"""


def read_header_hash(path):
    try:
        for line in open(path):
            m = re.match(r"//\s+source hash\s+:\s+(\w+)", line)
            if m:
                return m.group(1)
    except OSError:
        pass
    return None


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--casper-dsp', default=DEFAULT_LIB, help='casper_dsp checkout (default: %(default)s)')
    ap.add_argument('--out', default=DEFAULT_OUT, help='generated file (default: %(default)s)')
    ap.add_argument('--sv2v', help='path to the sv2v executable')
    ap.add_argument('--check', action='store_true', help='only report whether the generated file is stale')
    args = ap.parse_args()

    files = rtl_files(args.casper_dsp)
    if not files:
        sys.exit('no rtl files under %s (is the casper_dsp submodule checked out?)' % args.casper_dsp)
    want = source_hash(args.casper_dsp, files)

    if args.check:
        have = read_header_hash(args.out)
        if have == want:
            print('up to date: %s' % args.out)
            return 0
        print('STALE: %s is %s; run make_quartus_lib.py' % (
            args.out, 'missing' if have is None else 'older than casper_dsp or this script'))
        return 1

    sv2v = find_sv2v(args.sv2v)
    ver = subprocess.run([sv2v, '--version'], capture_output=True, text=True).stdout.strip()
    res = subprocess.run([sv2v] + files, capture_output=True, text=True)
    if res.returncode != 0:
        sys.exit('sv2v failed:\n' + res.stderr)
    src, report = fix_all(res.stdout)
    problems = verify(src)
    if problems:
        sys.exit('converted library still has constructs Quartus Lite cannot parse:\n  ' +
                 '\n  '.join(problems[:20]))
    os.makedirs(os.path.dirname(args.out), exist_ok=True)
    with open(args.out, 'w') as fh:
        fh.write(HEADER.format(commit=git_describe(args.casper_dsp), sv2v=ver, hash=want))
        fh.write(src)
    print('wrote %s (%d lines, %d modules)' % (args.out, src.count('\n'), len(re.findall(r'^module ', src, re.M))))
    print('fix-ups:', report)
    return 0


if __name__ == '__main__':
    sys.exit(main())
