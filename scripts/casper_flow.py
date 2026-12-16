#!/usr/bin/env python3
"""
Run the CASPER Scilab flow from the command line, without the Xcos GUI.

    casper_flow.py run   SCRIPT.sce                      run a Scilab script with the CASPER library loaded
    casper_flow.py build DESIGN.zcos                     jasper(): front end, DSP IP, full compile, .fpg
    casper_flow.py set   DESIGN.zcos [--out F.zcos] BLOCK.PARAM=VALUE ...
                                                         set block parameters through the block's own
                                                         'set' path (ports are updated), headless
    casper_flow.py make  SPEC.json [--out F.zcos]        create a design from a description

The environment comes from <mlib_devel>/startsg.local (the same file startsg uses), so
SCILAB_PATH, QUARTUS_PATH, HDL_ROOT and the other variables are as when you start the
flow by hand. MLIB_DEVEL_PATH is this checkout, whatever startsg.local says.

Python for the toolflow's own scripts (jasper_frontend.py, gen_dsp_ip.py, exec_flow.py):
the first of --python-dir, $CASPER_PYTHON_DIR, or the directory of `python` on PATH.
It needs the packages in requirements.txt (an Anaconda install that already has
xml2vhdl and casperfpga works).

`set` finds each block by the name in its first parameter. Parameter names and values are
those of the block's JSON template (scilab_blocks/casper_*/<block>.json); values are
strings, as the masks write them. An unknown parameter is an error. Example:

    casper_flow.py set design.zcos --out design_32.zcos counter.n_bits=32 fft0.FFTSize=6

`make` reads a JSON description and writes a .zcos:

    {"blocks": [{"name": "de10nano", "type": "de10nano"},
                {"name": "cnt", "type": "counter", "params": {"n_bits": "32"}},
                {"name": "wreg", "type": "swreg"}],
     "links":  [["cnt.dout", "wreg.user_data_in"]]}

A block is "name", "type" (the Xcos block, e.g. counter) and optional "params" (as for `set`).
Blocks are laid out by signal flow (sources on the left, sized by their real dimensions);
"layout": "grid" in the description instead places them on a grid, in order, five to a row,
or at "at": [column, row] where a block gives it. A link is
"block.output_port" to "block.input_port", by the labels shown on the blocks. Each output
can feed one input; add a split block for more.

Exit status is Scilab's: nonzero if the Scilab script raised an error.
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
MLIB = os.path.abspath(os.path.join(HERE, '..'))


def startsg_env(python_dir=None):
    """The environment startsg.local sets up, as startsg would, for headless Scilab."""
    local = os.path.join(MLIB, 'startsg.local')
    if not os.path.isfile(local):
        sys.exit('%s not found: copy startsg.local.example and fill it in' % local)
    # let bash evaluate the file, so exports, $HOME and quoting behave as in startsg
    out = subprocess.run(['bash', '-c', 'set -a; source "%s"; env -0' % local],
                         capture_output=True, check=True).stdout
    env = dict(kv.split('=', 1) for kv in out.decode().split('\0') if '=' in kv)
    # startsg clears these before starting Scilab (its own Java and libraries must win)
    for var in ('LD_PRELOAD', 'LD_LIBRARY_PATH', 'SCI', 'CLASSPATH', '_JAVA_OPTIONS',
                'JAVA_HOME', 'JDK_HOME', 'JAVA_TOOL_OPTIONS'):
        env.pop(var, None)
    env['MLIB_DEVEL_PATH'] = MLIB
    scilab = env.get('SCILAB_PATH')
    if not scilab or not os.path.isfile(scilab):
        sys.exit('SCILAB_PATH in startsg.local is not an executable file: %r' % scilab)
    exe = os.path.realpath(scilab)
    home = os.path.dirname(os.path.dirname(exe))
    env['SCI'] = os.path.join(home, 'share', 'scilab')
    env['LD_LIBRARY_PATH'] = ':'.join([os.path.join(home, 'lib', 'scilab'),
                                       os.path.join(home, 'thirdparty', 'redist'),
                                       os.path.join(home, 'thirdparty')])
    env['_CASPER_SCILAB_EXE'] = exe
    pydir = python_dir or env.get('CASPER_PYTHON_DIR') or os.environ.get('CASPER_PYTHON_DIR')
    if not pydir:
        py = shutil.which('python', path=os.environ.get('PATH'))
        pydir = os.path.dirname(py) if py else None
    if pydir:
        env['PATH'] = pydir + os.pathsep + os.environ.get('PATH', '')
    else:
        env['PATH'] = os.environ.get('PATH', '')
    return env


def run_scilab(sce_text, env, log=None, timeout=None):
    """Run Scilab headless (-nw -nb) on the given script text; stream and optionally log output."""
    with tempfile.TemporaryDirectory(prefix='casper_flow_') as tmp:
        sce = os.path.join(tmp, 'script.sce')
        with open(sce, 'w') as fh:
            fh.write(sce_text)
        cmd = [env['_CASPER_SCILAB_EXE'], '-nw', '-nb', '-f', sce]
        logf = open(log, 'w') if log else None
        try:
            proc = subprocess.Popen(cmd, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                    text=True, cwd=MLIB)
            try:
                for line in proc.stdout:
                    sys.stdout.write(line)
                    if logf:
                        logf.write(line)
                proc.wait(timeout=timeout)
            except subprocess.TimeoutExpired:
                proc.kill()
                print('casper_flow: timed out after %s s' % timeout, file=sys.stderr)
                return 124
            return proc.returncode
        finally:
            if logf:
                logf.close()


LOAD = """\
cd(getenv('MLIB_DEVEL_PATH'));
exec('scilab_library/scilab_blocks/load_casper_lib.sci', -1);
"""


def wrap(body):
    """Load the library, run body, and turn any Scilab error into exit status 1.
    (With -f, an uncaught error would otherwise leave Scilab waiting at its prompt.)"""
    return ("try\n" + LOAD + body + "\ncatch\n"
            "  [msg, num, fn, ln] = lasterror();\n"
            "  disp('ERROR: ' + msg);\n  exit(1);\nend\nexit(0);\n")


def sci_str(s):
    """A Scilab string literal."""
    return "'" + s.replace("'", "''").replace('"', '""') + "'"


def cmd_run(args):
    env = startsg_env(args.python_dir)
    text = open(args.script).read()
    return run_scilab(wrap(text), env, timeout=args.timeout)


def cmd_build(args):
    if args.seed is not None:
        os.environ['CASPER_QUARTUS_SEED'] = str(args.seed)
    env = startsg_env(args.python_dir)
    design = os.path.abspath(args.design)
    if not os.path.isfile(design):
        sys.exit('no such design: %s' % design)
    log = os.path.splitext(design)[0] + '_build.log'
    print('casper_flow: building %s (log: %s)' % (design, log))
    body = "jasper(%s);\ndisp('JASPER FINISHED');\n" % sci_str(design)
    rc = run_scilab(wrap(body), env, log=log, timeout=args.timeout)
    # jasper() reports front-end failures (validation) as text and returns normally
    text = open(log).read()
    if rc == 0 and ('Validation Failed' in text or 'Traceback (most recent call last)' in text):
        print('casper_flow: the build did not complete; see the messages above', file=sys.stderr)
        return 2
    if rc == 0:
        rc = check_timing(os.path.splitext(design)[0])
    return rc


def check_timing(build_dir):
    """Quartus builds a bitstream even when timing fails: read the summary and say so.

    Returns 3 when a setup, hold, recovery or removal slack is negative, else 0. Nothing is checked
    (and 0 returned) when there is no Quartus timing summary, e.g. a Vivado build.
    """
    import glob
    summaries = glob.glob(os.path.join(build_dir, '**', '*.sta.summary'), recursive=True)
    if not summaries:
        return 0
    bad = []
    worst = {}
    typ = None
    for line in open(summaries[0]):
        if line.startswith('Type'):
            typ = line.split(':', 1)[1].strip()
        elif line.startswith('Slack') and typ:
            slack = float(line.split(':', 1)[1])
            if 'Minimum Pulse Width' not in typ:
                worst[typ] = slack
                if slack < 0:
                    bad.append((typ, slack))
    if bad:
        print('casper_flow: TIMING NOT MET (%s):' % os.path.relpath(summaries[0]), file=sys.stderr)
        for typ, slack in bad:
            print('  %8.3f ns  %s' % (slack, typ.replace('Slow 1100mV 100C Model ', '')[:100]), file=sys.stderr)
        print('casper_flow: the bitstream was built but is not reliable at this clock', file=sys.stderr)
        return 3
    print('casper_flow: timing met; tightest slack %.3f ns' % min(worst.values()))
    return 0


def cmd_set(args):
    env = startsg_env(args.python_dir)
    design = os.path.abspath(args.design)
    out = os.path.abspath(args.out) if args.out else design
    spec = {}
    for item in args.assignments:
        if '=' not in item or '.' not in item.split('=', 1)[0]:
            sys.exit('expected BLOCK.PARAM=VALUE, got %r' % item)
        key, value = item.split('=', 1)
        block, param = key.split('.', 1)
        spec.setdefault(block, {})[param] = value
    if not spec:
        sys.exit('nothing to set')
    with tempfile.NamedTemporaryFile('w', suffix='.json', delete=False) as fh:
        json.dump(spec, fh)
        spec_file = fh.name
    try:
        env['PYTHON_GUI'] = os.path.join(MLIB, 'scilab_library', 'utils', 'headless_python')
        body = """\
spec = fromJSON(%s, 'file');
scs_m = xcosDiagramToScilab(%s);
names = fieldnames(spec);
for k = 1:size(names, '*')
  nm = names(k);
  found = %%f;
  for i = 1:length(scs_m.objs)
    o = scs_m.objs(i);
    if typeof(o) == 'Block' then
      if o.gui <> 'SPLIT_f' & o.gui <> 'TEXT_f' then
        if o.graphics.exprs(1) == nm then
          setenv('CASPER_MASK_SET', toJSON(spec(nm)));
          execstr('o = ' + o.gui + '(''set'', o);');
          scs_m.objs(i) = o;
          found = %%t;
          disp('set ' + nm + ' (' + o.gui + ')');
        end
      end
    end
  end
  if ~found then
    error('no block named ' + nm + ' in the design');
  end
end
xcosDiagramToScilab(%s, scs_m);
disp('saved ' + %s);
""" % (sci_str(spec_file), sci_str(design), sci_str(out), sci_str(out))
        return run_scilab(wrap(body), env, timeout=args.timeout)
    finally:
        os.unlink(spec_file)


def cmd_make(args):
    env = startsg_env(args.python_dir)
    spec = json.load(open(args.spec))
    out = os.path.abspath(args.out) if args.out else os.path.splitext(os.path.abspath(args.spec))[0] + '.zcos'
    names = [b['name'] for b in spec['blocks']]
    if len(set(names)) != len(names):
        sys.exit('block names must be unique: %s' % sorted({n for n in names if names.count(n) > 1}))
    lines = ["exec('scilab_library/scilab_blocks/utils/casper_diagram.sci', -1);",
             "scs_m = scicos_diagram();",
             "scs_m.props.title = %s;" % sci_str(os.path.splitext(os.path.basename(out))[0])]
    for n, b in enumerate(spec['blocks']):
        col, row = b.get('at', [n % 5, n // 5])
        params = json.dumps(b['params']) if b.get('params') else ''
        lines.append("scs_m = casper_add_block(scs_m, %s, %s, %s, %d, %d);"
                     % (sci_str(b['type']), sci_str(b['name']), sci_str(params), 180 * col, -140 * row))
    for src, dst in spec.get('links', []):
        (sb, sp), (db, dp) = src.split('.', 1), dst.split('.', 1)
        lines.append("scs_m = casper_add_link(scs_m, %s, %s, %s, %s);"
                     % (sci_str(sb), sci_str(sp), sci_str(db), sci_str(dp)))
    if spec.get('layout', 'flow') != 'grid':
        lines.append("scs_m = casper_layout(scs_m);")
    lines.append("xcosDiagramToScilab(%s, scs_m);" % sci_str(out))
    lines.append("disp('wrote ' + %s);" % sci_str(out))
    env['PYTHON_GUI'] = os.path.join(MLIB, 'scilab_library', 'utils', 'headless_python')
    return run_scilab(wrap('\n'.join(lines)), env, timeout=args.timeout)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--python-dir', help='directory of the python the toolflow scripts should use')
    ap.add_argument('--timeout', type=int, default=None, help='seconds before Scilab is killed')
    sub = ap.add_subparsers(dest='cmd', required=True)
    p = sub.add_parser('run', help='run a Scilab script with the library loaded')
    p.add_argument('script')
    p.set_defaults(func=cmd_run)
    p = sub.add_parser('build', help='build a design with jasper()')
    p.add_argument('design')
    p.add_argument('--seed', type=int, help='Quartus fitter seed (placement differs per seed: a build that '
                   'misses timing by a few ps can pass with another)')
    p.set_defaults(func=cmd_build)
    p = sub.add_parser('set', help='set block parameters headless')
    p.add_argument('design')
    p.add_argument('--out', help='write here instead of changing the design in place')
    p.add_argument('assignments', nargs='+', metavar='BLOCK.PARAM=VALUE')
    p.set_defaults(func=cmd_set)
    p = sub.add_parser('make', help='create a design from a JSON description')
    p.add_argument('spec')
    p.add_argument('--out', help='output .zcos (default: next to the spec)')
    p.set_defaults(func=cmd_make)
    args = ap.parse_args()
    sys.exit(args.func(args))


if __name__ == '__main__':
    main()
