from .dsp_block import DSPBlock
from xps_frontend.sw_reg import sw_reg


class ads127(DSPBlock):
    # The receiver board's ADS127L18 x 2 + ADS127L14 on the DE10-Nano's JP1 header
    # (hdl_sources/ads127/). Outputs: data (32 bit, sign-extended 24-bit samples in the order pixel 1..16,
    # reference), valid, first (pixel 1), trig (TRIG pin or ctrl bit 11). Embedded yellow blocks:
    #   <name>_pins    xps:ads127_pins, the header pins and their timing constraints
    #   <name>_ctrl    sw_reg From Processor  (bit map in ads127_block.v)
    #   <name>_status  sw_reg To Processor
    #   <name>_frames  sw_reg To Processor    conversions sent

    def initialize(self):
        self.add_source('ads127/*')

    def modify_top(self, top):
        self._populate_parent_ports(top)
        f = self.fullname
        inst = top.get_instance(entity='ads127_block', name=f)
        for par, key in (('STATUS_BYTE', 'status_byte'), ('CRC_BYTE', 'crc_byte')):
            val = int(float(getattr(self, key)))
            if val not in (0, 1):
                raise ValueError('ads127 %s: %s must be 0 or 1' % (f, key))
            inst.add_parameter(par, '%d' % val)
        inst.add_port('clk', 'user_clk', dir='in')
        for port, width in (('dclk', 3), ('fsync', 3), ('dout1', 4), ('dout2', 4), ('dout3', 1),
                            ('pins_in', 5), ('ctrl', 32)):
            inst.add_port(port, '%s_%s' % (f, port), parent_port=False, width=width, dir='in')
        for port, width in (('pins_out', 8), ('status', 32), ('frames', 32), ('data', 32), ('valid', 1),
                            ('first', 1), ('trig', 1)):
            inst.add_port(port, '%s_%s' % (f, port), parent_port=False, width=width, dir='out')

    @classmethod
    def embedded_yellow_blocks(cls, blk):
        name = blk['name']

        def reg(suffix, direction, port, xps_port, way):
            return {'block': sw_reg.config(name + suffix, direction, 32, sim_port='off'),
                    'ports': [(port, xps_port, 32, way)]}

        pins = {'name': name + '_pins', 'tag': 'xps:ads127_pins'}
        return {
            'yellow_blocks': [
                {'block': pins,
                 'ports': [('dclk', 'dclk', 3, 'in'), ('fsync', 'fsync', 3, 'in'), ('dout1', 'dout1', 4, 'in'),
                           ('dout2', 'dout2', 4, 'in'), ('dout3', 'dout3', 1, 'in'),
                           ('pins_in', 'pins_in', 5, 'in'), ('pins_out', 'pins_out', 8, 'out')]},
                reg('_ctrl', 'From Processor', 'ctrl', 'user_data_out', 'in'),
                reg('_status', 'To Processor', 'status', 'user_data_in', 'out'),
                reg('_frames', 'To Processor', 'frames', 'user_data_in', 'out'),
            ],
            'design_info': [],
        }
