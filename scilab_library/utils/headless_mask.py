#!/usr/bin/env python3
"""
Headless stand-in for a block's PyQt mask, so Scilab scripts can set block parameters
without a GUI.

run_mask.sci runs   $PYTHON_GUI <block_guis/.../mask.py> --template T --target X --log D
and the mask GUI reads X (the block's current parameters, written by export_exprs),
lets the user edit them, and writes X back on OK. This program does the same without
a window: it reads X, applies the overrides in $CASPER_MASK_SET (a JSON object of
parameter name -> value) and writes X back. Use it through headless_python (it drops
the mask.py argument):

    setenv('PYTHON_GUI', '<this dir>/headless_python');
    setenv('CASPER_MASK_SET', '{"n_bits": "32"}');
    blk = counter('set', blk);

Values are written as strings, as the masks do. Unknown parameter names are an error,
so a typo cannot silently do nothing.
"""
import argparse
import json
import os
import sys


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--template', required=True)
    ap.add_argument('--target', required=True)
    ap.add_argument('--log', default='.')
    ap.add_argument('--debug', action='store_true')
    args = ap.parse_args()

    try:
        with open(args.target, encoding='utf-8') as f:
            config = json.load(f)
    except (OSError, ValueError):
        with open(args.template, encoding='utf-8') as f:
            tpl = json.load(f)['parameters']
        config = {'parameters': dict(zip(tpl['keys'], tpl['values']))}

    params = config['parameters']
    overrides = json.loads(os.environ.get('CASPER_MASK_SET', '{}') or '{}')
    unknown = [k for k in overrides if k not in params]
    if unknown:
        sys.exit('headless_mask: unknown parameter(s) %s; known: %s' % (unknown, sorted(params)))
    for k, v in overrides.items():
        params[k] = str(v)

    with open(args.target, 'w', encoding='utf-8') as f:
        json.dump(config, f, indent=2)
    print('headless_mask: wrote %s (%s)' % (args.target, ', '.join('%s=%s' % kv for kv in overrides.items()) or 'no changes'))


if __name__ == '__main__':
    main()
