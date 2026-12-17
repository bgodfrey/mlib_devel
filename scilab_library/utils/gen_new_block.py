#!/usr/bin/env python3
"""Generate the Xcos block files of the "template exprs" pattern from a short spec.

For each block in SPECS this writes
    scilab_blocks/casper_<kind>/<name>.json          parameter template (exprs)
    scilab_blocks/casper_<kind>/<name>.sci           Xcos block definition (mask handshake)
    block_guis/casper_<kind>/<name>/mask.py          PyQt6 mask
    block_guis/casper_<kind>/<name>/<name>_ui.py     the form
    block_guis/casper_<kind>/<name>/ui/<name>.ui     structural mirror of the form
    block_guis/casper_<kind>/<name>/icon/casper_icon.png

They follow edge_detect / swreg (casper_dsp/ and the Xps blocks of this tree). The HDL side
(dsp_blocks/<name>.py or jasper_library/yellow_blocks/<name>.py) is not generated.

    python3 gen_new_block.py [--check] [name ...]

--check writes nothing and reports files that differ from what would be generated.
"""
import argparse
import json
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
LIB = os.path.dirname(HERE)  # scilab_library

DSP_STYLE = ('shape=rectangle;rounded=0;gradientColor=none;strokeWidth=1;fillColor=%s;strokeColor=black;'
             'fontColor=black;fontSize=12;align=center;verticalAlign=top;verticalLabelPosition=bottom;'
             'noLabel=0;displayedLabel=%%s;whiteSpace=wrap;html=1;spacing=4;')

# A parameter: key, label, tip, widget ('line' | 'combo'), choices (combo), default, check
#   check = ('int', lo, hi) validates the line edit as an integer in [lo, hi]
#   check = ('pow2', ) validates a power of two
SPECS = {
    'edge_detect_new': dict(
        kind='dsp', title='Edge Detect (new)', fill='#90EE90', size=(4.8, 4.8),
        desc='Output is high for one cycle after each rising or falling edge of the input.',
        params=[
            ('edge_type', 'Edge Type', 'rising or falling', 'combo', ['rising', 'falling'], 'rising', None),
        ],
        in_labels=['in'], out_labels=['out'],
        in2='1', out2='1',
    ),
    'cos_lut': dict(
        kind='dsp', title='Cosine LUT', fill='#D3D3D3', size=(5, 4),
        desc='Coherent cosine source for FFT debugging: TONE_BIN cycles per 1024 samples, 16-bit table.',
        params=[
            ('output_width', 'Output bit width', 'Width of the (signed) output, 1 to 32.', 'line', None, 16, ('int', 1, 32)),
            ('fft_length', 'FFT length', 'FFT length the tone is coherent with (informational).', 'line', None, 1024, ('pow2',)),
            ('tone_bin', 'Tone bin', 'Cycles of cosine per 1024 output samples.', 'line', None, 1, ('int', 0, 1023)),
            ('amplitude', 'Amplitude', 'Peak amplitude in output LSBs (full scale is 2^15-1 before scaling).', 'line', None, 12000, ('int', 0, 32767)),
        ],
        in_labels=['rst', 'en'], out_labels=['out'],
        in2='[1; 1]', out2="strtod(p('output_width'))",
    ),
    'sine_lut': dict(
        kind='dsp', title='Sine LUT', fill='#D3D3D3', size=(5, 4),
        desc='Coherent sine source for FFT debugging: TONE_BIN cycles per 1024 samples, 16-bit table.',
        params=[
            ('output_width', 'Output bit width', 'Width of the (signed) output, 1 to 32.', 'line', None, 16, ('int', 1, 32)),
            ('fft_length', 'FFT length', 'FFT length the tone is coherent with (informational).', 'line', None, 1024, ('pow2',)),
            ('tone_bin', 'Tone bin', 'Cycles of sine per 1024 output samples.', 'line', None, 1, ('int', 0, 1023)),
            ('amplitude', 'Amplitude', 'Peak amplitude in output LSBs (full scale is 2^15-1 before scaling).', 'line', None, 12000, ('int', 0, 32767)),
        ],
        in_labels=['rst', 'en'], out_labels=['out'],
        in2='[1; 1]', out2="strtod(p('output_width'))",
    ),
    'simple_bram_intel': dict(
        kind='xps', title='Simple BRAM (Intel)', fill='yellow', size=(8, 5.5),
        desc=('Circular capture buffer: every cycle with wr_en high stores wr_data at an auto-incrementing '
              'address; the processor reads it over AXI4-Lite.'),
        params=[
            ('addr_width', 'Address width (depth = 2^x)', 'log2 of the number of words.', 'line', None, 10, ('int', 1, 20)),
            ('data_width', 'Data width', 'Bits per word: a multiple of 8.', 'line', None, 32, ('int', 8, 128)),
        ],
        in_labels=['wr_en', 'wr_data'], out_labels=[],
        in2="[1; strtod(p('data_width'))]", out2=None,
        in_default='[1; 32]',
    ),
    'ltc2308': dict(
        kind='xps', title='LTC2308 ADC (DE10-Nano)', fill='yellow', size=(9, 6),
        desc=('The DE10-Nano on-board 12-bit LTC2308 (header ADC_IN, 500 ksps): a sample stream with a frame '
              'sync, centred on zero. Needs rst_n and enable driven (constant 1 to run).'),
        params=[
            ('sample_rate', 'Sample rate (Hz)', 'Informational: the part converts at 500 ksps.', 'line', None, 500000, ('int', 1, 500000)),
            ('channel', 'Channel (0 to 7)', 'LTC2308 input channel.', 'line', None, 0, ('int', 0, 7)),
            ('fft_length', 'FFT frame length', 'Samples per frame: sample_sync counts frames.', 'line', None, 1024, ('pow2',)),
            ('out_width', 'Output width', 'Bits of sample_data (12 to 32).', 'line', None, 16, ('int', 12, 32)),
        ],
        in_labels=['enable', 'rst_n'], out_labels=['sample_data', 'sample_valid', 'sample_sync'],
        in2='[1; 1]', out2="[strtod(p('out_width')); 1; 8]", out2_def='[16; 1; 8]',
    ),
    'shot_ring': dict(
        kind='dsp', title='Shot ring', fill='#ADD8E6', size=(9, 7),
        desc=('Captures shots into a ring buffer that the processor drains while they are running: after a '
              'rising edge of trig, the next "length" words (set by the processor) with we high.'),
        params=[
            ('addr_width', 'Ring depth (2^x words)', 'log2 of the ring depth in 32-bit words.', 'line', None, 16, ('int', 8, 16)),
        ],
        in_labels=['din', 'we', 'trig'], out_labels=['busy'],
        in2='[32; 1; 1]', out2='1',
    ),
    'ads127': dict(
        kind='dsp', title='ADS127 receiver ADCs', fill='#FFC0CB', size=(9, 7),
        desc=('The receiver board (2 x ADS127L18 + ADS127L14) on the DE10-Nano JP1 header: 17 words per '
              'conversion (pixel 1..16, reference) with valid; first marks pixel 1; trig follows the TRIG pin.'),
        params=[
            ('status_byte', 'Status byte (0 or 1)', 'DP_STAT_EN of the converters.', 'line', None, 0, ('int', 0, 1)),
            ('crc_byte', 'CRC byte (0 or 1)', 'DP_CRC_EN of the converters (not checked).', 'line', None, 0, ('int', 0, 1)),
        ],
        in_labels=[], out_labels=['data', 'valid', 'first', 'trig'],
        in2='[]', out2='[32; 1; 1; 1]', out2_def='[32; 1; 1; 1]',
    ),
}


def j(obj):
    return json.dumps(obj, indent=4, ensure_ascii=False) + '\n'


def make_json(name, s):
    keys = ['name', 'fullpath', 'tag'] + [p[0] for p in s['params']]
    vals = [name, '', '%s:%s' % (s['kind'], name)] + [p[5] for p in s['params']]
    return j({'parameters': {'keys': keys, 'values': vals}})


def make_sci(name, s):
    def lbl(v):
        return "[" + ", ".join("'%s'" % x for x in v) + "]" if v else "[]"
    w, h = s['size']
    nin, nout = len(s['in_labels']), len(s['out_labels'])
    # port ids 1..n, one per row (casper convention: snapshot has in = [1; 2; 3])
    ins = '[' + '; '.join(str(i + 1) for i in range(nin)) + ']' if nin else '[]'
    outs = '[' + '; '.join(str(i + 1) for i in range(nout)) + ']' if nout else '[]'
    in2_def = s.get('in_default', s['in2'] if not s['in2'] or 'strtod' not in s['in2'] else None)
    if in2_def is None:
        in2_def = '[' + '; '.join(['1'] * nin) + ']'
    if s['out2'] is None:
        out2_def = out2_upd = '[]'
    elif s['out2'].startswith('['):
        # a full column vector; out2_def gives its value at 'define' time
        out2_upd = s['out2']
        out2_def = s['out2_def']
    elif 'strtod' in s['out2']:
        out2_def = "[%s]" % s['out2'].replace("strtod(p('output_width'))", '16')
        out2_upd = '[%s]' % s['out2']
    else:
        out2_def = out2_upd = '[%s]' % s['out2']
    in2_upd = s['in2'] if nin else '[]'
    # the update function sets the port vectors; multi-port in2 expressions are already vectors
    if in2_upd.startswith('['):
        pass
    else:
        in2_upd = '[%s]' % in2_upd
    style = DSP_STYLE % s['fill']
    return f"""// {name}: Xcos block definition, PyQt6-mask pattern.
// Generated by scilab_library/utils/gen_new_block.py -- edit the spec there, not this file.
function [x, y, typ] = {name}(job, arg1, arg2)
    x=[];y=[];typ=[];
    select job
    case 'set' then
        x = arg1;
        export_exprs_to_tmpdir(x);
        bconfig = run_mask(x);
        x = update_exprs_from_tmpdir(x);
        x = {name}_update_ports(x, bconfig);
    case 'define' then
        tag = '{name}';
        model = scicos_model();
        model.sim = list(tag, 4);
        model.blocktype = 'c';
        model.rpar = [];
        exprs = [];
        gr_i = [];
        model.in = {ins};
        model.in2 = {in2_def};
        model.out = {outs};
        model.out2 = {out2_def};
        // model.label doubles as the on-diagram display text (Scicos aliases it with
        // graphics.id); category is derived separately by get_block_type.sci via file-probe.
        model.label = tag;
        x=standard_define([{w} {h}],model,exprs,gr_i)
        x.graphics.in_label = {lbl(s['in_labels'])};
        x.graphics.out_label = {lbl(s['out_labels'])};
        // exprs come from {name}.json (exprs(1) is the block name)
        x = init_exprs(x);
        x.graphics.style = {name}_build_style(x.graphics.exprs(1));
        debug_info('{name} block loaded...')
    end
endfunction

function [style] = {name}_build_style(name)
    // displayedLabel=%s follows exprs(1), the block name; name is unused, kept for the callers.
    style = '{style}';
endfunction

function [x] = {name}_update_ports(obj, bconfigfn)
    // fixed port count: only widths change, no set_io() needed
    x = obj;
    bconfig = fromJSON(bconfigfn, 'file');
    p = bconfig('parameters');
    graphics = x.graphics;
    model = x.model;
    model.in = {ins};
    model.in2 = {in2_upd};
    model.out = {outs};
    model.out2 = {out2_upd};
    graphics.in_label = {lbl(s['in_labels'])};
    graphics.out_label = {lbl(s['out_labels'])};
    graphics.style = {name}_build_style(p('name'));
    x.graphics = graphics;
    x.model = model;
endfunction
"""


def camel(name):
    return ''.join(w.capitalize() for w in name.split('_'))


def make_mask(name, s):
    params = [('name', 'Block name', 'line')] + [(p[0], p[1], p[3]) for p in s['params']]
    cfg = ''.join("    '%s':\n    {\n        'get': 'get_%s',\n        'set': 'set_%s'\n    },\n" % (k, k, k)
                  for k, _, _ in params)
    acc = ''
    for k, _, w in params:
        widget = 'text()' if w == 'line' else 'currentText()'
        setter = 'setText' if w == 'line' else 'setCurrentText'
        acc += f"""    def get_{k}(self):
        val = self.ui.{k}.{widget}
        self.logger.debug(f'{k} is {{val}}')
        return val

    def set_{k}(self, val):
        self.logger.debug(f'Set {k} to {{val}}')
        self.ui.{k}.{setter}(str(val))

"""
    checks = ''
    for p in s['params']:
        k, label, chk = p[0], p[1], p[6]
        if not chk:
            continue
        if chk[0] == 'int':
            checks += f"""        try:
            v = int(self.get_{k}().strip())
            if not {chk[1]} <= v <= {chk[2]}:
                errors.append('{label} must be between {chk[1]} and {chk[2]}.')
        except ValueError:
            errors.append('{label} must be an integer.')
"""
        elif chk[0] == 'pow2':
            checks += f"""        try:
            v = int(self.get_{k}().strip())
            if v < 1 or v & (v - 1):
                errors.append('{label} must be a power of two.')
        except ValueError:
            errors.append('{label} must be an integer.')
"""
    C = camel(name)
    U = name.upper() + '_CONFIG'
    return f'''import sys
import logging
import json
from argparse import ArgumentParser
from PyQt6.QtWidgets import QApplication, QMainWindow, QMessageBox
from PyQt6.QtGui import QIcon
import os
from {name}_ui import Ui_MainWindow

sys.path.append(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
from utils.utils import make_rich_logger, gen_bconfig

# Generated by scilab_library/utils/gen_new_block.py.
# The keys must match scilab_blocks/casper_{s['kind']}/{name}.json: the Scilab side only reads back
# the keys listed in that template.
{U} = {{
{cfg}}}


class MainWindow(QMainWindow):
    def __init__(self):
        super().__init__()
        self.ui = Ui_MainWindow()
        self.ui.setupUi(self)


class {C}Operations(object):
    def __init__(self, winobj, template_config='{name}.json', target_config='{name}.json', logdir='.', debug=False):
        level = logging.DEBUG if debug else logging.ERROR
        self.logger = make_rich_logger('{name}.log', level, mode='a', logdir=logdir)
        self.logger.info('{s['title']} mask started.')
        self.logger.info(f'Source config file is {{template_config}}.')
        self.logger.info(f'Dest config file is {{target_config}}.')
        self.template_config = template_config
        self.target_config = target_config
        self.winobj = winobj
        self.ui = winobj.ui
        self.load_config()
        self.setup_signal_functions()

{acc}    def validate_config(self):
        """Return a list of error messages; empty when the config is valid."""
        errors = []
{checks}        return errors

    def ButtonOK_Clicked(self):
        if self.collect_config():
            self.winobj.close()

    def ButtonCancel_Clicked(self):
        self.winobj.close()

    def ButtonApply_Clicked(self):
        self.collect_config()

    def setup_signal_functions(self):
        self.ui.button_ok.clicked.connect(self.ButtonOK_Clicked)
        self.ui.button_cancel.clicked.connect(self.ButtonCancel_Clicked)
        self.ui.button_apply.clicked.connect(self.ButtonApply_Clicked)

    def load_config(self):
        self.logger.info(f'Loading config from {{self.target_config}}...')
        with open(self.target_config, 'r', encoding='utf-8') as f:
            config = json.load(f)
        for k, v in config['parameters'].items():
            if k in {U}:
                getattr(self, {U}[k]['set'])(v)

    def collect_config(self):
        """Write the config to the target file; False (nothing written) when it is invalid."""
        errors = self.validate_config()
        if errors:
            for e in errors:
                self.logger.error(e)
            QMessageBox.critical(self.winobj, 'Invalid {s['title']} parameters', chr(10).join(errors))
            return False
        self.logger.info(f'Writing config data to {{self.target_config}}...')
        try:
            with open(self.target_config, 'r', encoding='utf-8') as f:
                config = json.load(f)
        except Exception:
            config = {{'parameters': {{'name': '', 'fullpath': '', 'tag': '{s['kind']}:{name}'}}}}
        for k, v in {U}.items():
            config['parameters'][k] = str(getattr(self, v['get'])())
        with open(self.target_config, 'w', encoding='utf-8') as f:
            json.dump(config, f, ensure_ascii=False, indent=4)
        return True


if __name__ == "__main__":
    parser = ArgumentParser(description="Usage for {s['title']} Mask.")
    parser.add_argument('--template', type=str, dest='template', default=None, help='template config file.')
    parser.add_argument('--target', type=str, dest='target', default='{name}.json', help='target config file.')
    parser.add_argument('-l', '--log', type=str, dest='log', default='.', help='The directory for log files.')
    parser.add_argument('-v', '--verbose', dest='debug', action='store_true', default=False, help='Turn on verbose.')
    opts = parser.parse_args()
    gen_bconfig(opts.template, opts.target)

    app = QApplication(sys.argv)
    curdir = os.path.dirname(os.path.realpath(__file__))
    app.setWindowIcon(QIcon(f"{{curdir}}/icon/casper_icon.png"))
    win = MainWindow()
    op = {C}Operations(win, opts.template, opts.target, opts.log, opts.debug)
    win.show()
    sys.exit(app.exec())
'''


def make_ui_py(name, s):
    rows = [('name', 'Block name', 'line', None,
             "A name you choose for this block instance, e.g. to note what it's used for in this design. "
             "Shown below the block on the diagram.")]
    rows += [(p[0], p[1], p[3], p[4], p[2]) for p in s['params']]
    body = ''
    tr = ''
    for i, (k, label, w, choices, tip) in enumerate(rows):
        body += f"""        self.label_{k} = QtWidgets.QLabel(parent=self.scrollAreaWidgetContents)
        self.label_{k}.setObjectName("label_{k}")
        self.label_{k}.setWordWrap(True)
        self.label_{k}.setFixedWidth(200)
        self.gridLayout.addWidget(self.label_{k}, {i}, 0, 1, 1)
"""
        if w == 'line':
            body += f"""        self.{k} = QtWidgets.QLineEdit(parent=self.scrollAreaWidgetContents)
        self.{k}.setObjectName("{k}")
"""
        else:
            body += f"""        self.{k} = QtWidgets.QComboBox(parent=self.scrollAreaWidgetContents)
        self.{k}.setObjectName("{k}")
""" + '        self.%s.addItem("")\n' % k * len(choices)
        body += f"        self.gridLayout.addWidget(self.{k}, {i}, 1, 1, 2)\n"
        tr += f'        self.label_{k}.setText(_translate("MainWindow", {label!r}))\n'
        tr += f'        self.{k}.setToolTip(_translate("MainWindow", {tip!r}))\n'
        if choices:
            for ci, c in enumerate(choices):
                tr += f'        self.{k}.setItemText({ci}, _translate("MainWindow", {c!r}))\n'
    return f'''# Form implementation for the {s['title']} mask dialog.
# Generated by scilab_library/utils/gen_new_block.py (same layout as the edge_detect mask).

from PyQt6 import QtCore, QtGui, QtWidgets


class Ui_MainWindow(object):
    def setupUi(self, MainWindow):
        MainWindow.setObjectName("MainWindow")
        MainWindow.resize(560, {200 + 40 * len(rows)})
        self.centralwidget = QtWidgets.QWidget(parent=MainWindow)
        self.centralwidget.setObjectName("centralwidget")
        self.verticalLayout = QtWidgets.QVBoxLayout(self.centralwidget)
        self.verticalLayout.setObjectName("verticalLayout")

        self.title_label = QtWidgets.QLabel(parent=self.centralwidget)
        self.title_label.setObjectName("title_label")
        self.verticalLayout.addWidget(self.title_label)

        self.desc_label = QtWidgets.QLabel(parent=self.centralwidget)
        self.desc_label.setWordWrap(True)
        self.desc_label.setObjectName("desc_label")
        self.verticalLayout.addWidget(self.desc_label)

        self.scrollArea = QtWidgets.QScrollArea(parent=self.centralwidget)
        self.scrollArea.setWidgetResizable(True)
        self.scrollArea.setObjectName("scrollArea")
        self.scrollAreaWidgetContents = QtWidgets.QWidget()
        self.scrollAreaWidgetContents.setObjectName("scrollAreaWidgetContents")
        self.gridLayout = QtWidgets.QGridLayout(self.scrollAreaWidgetContents)
        self.gridLayout.setObjectName("gridLayout")
        self.gridLayout.setColumnStretch(1, 1)
{body}        self.scrollArea.setWidget(self.scrollAreaWidgetContents)
        self.verticalLayout.addWidget(self.scrollArea)

        self.buttonLayout = QtWidgets.QHBoxLayout()
        self.buttonLayout.setObjectName("buttonLayout")
        self.button_apply = QtWidgets.QPushButton(parent=self.centralwidget)
        self.button_apply.setObjectName("button_apply")
        self.buttonLayout.addWidget(self.button_apply)
        self.button_ok = QtWidgets.QPushButton(parent=self.centralwidget)
        self.button_ok.setObjectName("button_ok")
        self.buttonLayout.addWidget(self.button_ok)
        self.button_cancel = QtWidgets.QPushButton(parent=self.centralwidget)
        self.button_cancel.setObjectName("button_cancel")
        self.buttonLayout.addWidget(self.button_cancel)
        self.verticalLayout.addLayout(self.buttonLayout)

        MainWindow.setCentralWidget(self.centralwidget)
        self.retranslateUi(MainWindow)
        QtCore.QMetaObject.connectSlotsByName(MainWindow)

    def retranslateUi(self, MainWindow):
        _translate = QtCore.QCoreApplication.translate
        MainWindow.setWindowTitle(_translate("MainWindow", {s['title']!r}))
        self.title_label.setText(_translate("MainWindow", {s['title']!r}))
        self.desc_label.setText(_translate("MainWindow", {s['desc']!r}))
{tr}        self.button_apply.setText(_translate("MainWindow", "Apply"))
        self.button_ok.setText(_translate("MainWindow", "OK"))
        self.button_cancel.setText(_translate("MainWindow", "Cancel"))
'''


def make_ui_xml(name, s):
    rows = [('name', 'Block name', None)] + [(p[0], p[1], p[4]) for p in s['params']]
    w = ''
    for k, label, choices in rows:
        w += f'    <widget class="QLabel" name="label_{k}"><property name="text"><string>{label}</string></property></widget>\n'
        if choices:
            items = ''.join('<item><property name="text"><string>%s</string></property></item>' % c for c in choices)
            w += f'    <widget class="QComboBox" name="{k}">{items}</widget>\n'
        else:
            w += f'    <widget class="QLineEdit" name="{k}"/>\n'
    return f'''<?xml version="1.0" encoding="UTF-8"?>
<ui version="4.0">
 <class>MainWindow</class>
 <widget class="QMainWindow" name="MainWindow">
  <property name="windowTitle"><string>{s['title']}</string></property>
  <widget class="QWidget" name="centralwidget">
   <!-- Structural mirror of {name}_ui.py (see gen_new_block.py), not a full Designer file. -->
{w}  </widget>
 </widget>
 <resources/>
 <connections/>
</ui>
'''


def outputs(name, s):
    k = s['kind']
    sb = os.path.join(LIB, 'scilab_blocks', 'casper_' + k)
    bg = os.path.join(LIB, 'block_guis', 'casper_' + k, name)
    return {
        os.path.join(sb, name + '.json'): make_json(name, s),
        os.path.join(sb, name + '.sci'): make_sci(name, s),
        os.path.join(bg, 'mask.py'): make_mask(name, s),
        os.path.join(bg, name + '_ui.py'): make_ui_py(name, s),
        os.path.join(bg, 'ui', name + '.ui'): make_ui_xml(name, s),
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    ap.add_argument('names', nargs='*')
    a = ap.parse_args()
    names = a.names or sorted(SPECS)
    bad = 0
    icon_src = os.path.join(LIB, 'block_guis', 'casper_dsp', 'edge_detect', 'icon', 'casper_icon.png')
    for n in names:
        s = SPECS[n]
        for path, text in outputs(n, s).items():
            old = open(path).read() if os.path.exists(path) else None
            if old == text:
                continue
            if a.check:
                print('differs:', os.path.relpath(path, LIB))
                bad += 1
                continue
            os.makedirs(os.path.dirname(path), exist_ok=True)
            with open(path, 'w') as f:
                f.write(text)
            print('wrote', os.path.relpath(path, LIB))
        icon = os.path.join(LIB, 'block_guis', 'casper_' + s['kind'], n, 'icon', 'casper_icon.png')
        if not os.path.exists(icon) and not a.check:
            os.makedirs(os.path.dirname(icon), exist_ok=True)
            shutil.copy(icon_src, icon)
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
