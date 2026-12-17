"""The receiver board's converter signals on the DE10-Nano's JP1 header (GPIO_0).

Pin map from the receiver design (docs/Receiver-Design.md, "FPGA link"). Placed by the ads127 DSP block,
not drawn by hand. 3.3 V LVTTL; the inputs have weak pull-ups so an absent board gives no activity.
"""
from .yellow_block import YellowBlock
from constraints import ClockConstraint, ClockGroupConstraint, RawConstraint


class ads127_pins(YellowBlock):
    INPUTS = {
        'dclk': ['PIN_AD5', 'PIN_D12', 'PIN_Y19'],                         # A1, A2, A3
        'fsync': ['PIN_AF4', 'PIN_AD20', 'PIN_AB23'],
        'dout1': ['PIN_AH3', 'PIN_AG14', 'PIN_AE6', 'PIN_AE24'],
        'dout2': ['PIN_C12', 'PIN_AD17', 'PIN_AC23', 'PIN_AC22'],
        'dout3': ['PIN_AA19'],
        'pins_in': ['PIN_AH14', 'PIN_AF7', 'PIN_V12', 'PIN_AE23', 'PIN_AD23'],  # SDO ERROR TRIG CLK_N START_SYNC
    }
    # SCLK SDI CS1 CS2 CS3 START RESET SYNC_OUT
    OUTPUTS = ['PIN_W11', 'PIN_AA18', 'PIN_W14', 'PIN_AB25', 'PIN_AB26', 'PIN_Y18', 'PIN_Y17', 'PIN_Y11']
    DCLK_PERIOD_NS = 40.0   # 25 MHz: the board's ADC clock with DCLK divider 1

    def initialize(self):
        self.platform_support = 'all'

    @staticmethod
    def _port(group, i):
        return 'JP1_%s_%d' % (group.upper(), i)

    def modify_top(self, top):
        for group, pins in self.INPUTS.items():
            names = [self._port(group, i) for i in range(len(pins))]
            for n in names:
                top.add_port(n, n, dir='in')
            sig = '%s_%s' % (self.fullname, group)
            if not top.does_signal_exist(sig):
                top.add_signal(sig, width=len(pins))
            top.assign_signal(sig, '{%s}' % ', '.join(reversed(names)))
        sig = '%s_pins_out' % self.fullname
        if not top.does_signal_exist(sig):
            top.add_signal(sig, width=len(self.OUTPUTS))
        for i in range(len(self.OUTPUTS)):
            n = self._port('out', i)
            top.add_port(n, n, dir='out')
            top.assign_signal(n, '%s[%d]' % (sig, i))

    def gen_constraints(self):
        cons = []
        io = 'set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to %s\n'
        for group, pins in self.INPUTS.items():
            for i, pin in enumerate(pins):
                n = self._port(group, i)
                cons.append(RawConstraint('set_location_assignment %s -to %s\n' % (pin, n)))
                cons.append(RawConstraint(io % n))
                cons.append(RawConstraint('set_instance_assignment -name WEAK_PULL_UP_RESISTOR ON -to %s\n' % n))
        for i, pin in enumerate(self.OUTPUTS):
            n = self._port('out', i)
            cons.append(RawConstraint('set_location_assignment %s -to %s\n' % (pin, n)))
            cons.append(RawConstraint(io % n))
        # each DCLK is its own clock, unrelated to the fabric clock (the logic crosses with a toggle)
        for i in range(3):
            clk = 'adc%d_dclk' % (i + 1)
            cons.append(ClockConstraint(self._port('dclk', i), clk, period=self.DCLK_PERIOD_NS))
            cons.append(ClockGroupConstraint(clk, None, 'asynchronous'))
        return cons
