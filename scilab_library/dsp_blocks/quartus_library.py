"""The Verilog-2005 copy of casper_dsp that Quartus Lite builds from.

Quartus Prime Lite only parses SystemVerilog-2005, so for the Quartus backend the DSP
blocks use scilab_library/hdl_sources/casper_dsp_v2005/casper_dsp_v2005.v, generated
from the casper_dsp submodule by scilab_library/utils/make_quartus_lib.py. This module
checks that the copy exists and matches the current casper_dsp sources, so a build
never uses a stale one.
"""
import importlib.util
import os

_HERE = os.path.dirname(os.path.abspath(__file__))
_MAKER = os.path.join(_HERE, '..', 'utils', 'make_quartus_lib.py')


def _maker():
    spec = importlib.util.spec_from_file_location('make_quartus_lib', os.path.abspath(_MAKER))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def quartus_library(hdl_root):
    """Return the converted library's path relative to hdl_root, after checking it is current."""
    mk = _maker()
    lib = os.path.join(hdl_root, 'casper_dsp')
    rel = os.path.join('casper_dsp_v2005', 'casper_dsp_v2005.v')
    out = os.path.join(hdl_root, rel)
    files = mk.rtl_files(lib)
    if not files:
        raise RuntimeError('casper_dsp sources not found under %s (is the submodule checked out?)' % lib)
    have = mk.read_header_hash(out)
    if have is None:
        raise RuntimeError('%s is missing. Generate it with: python3 %s' % (out, os.path.abspath(mk.__file__)))
    if have != mk.source_hash(lib, files):
        raise RuntimeError('%s is out of date with casper_dsp or make_quartus_lib.py. '
                           'Regenerate it with: python3 %s' % (out, os.path.abspath(mk.__file__)))
    return rel
