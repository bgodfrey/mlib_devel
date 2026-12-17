from .dsp_block import DSPBlock
from xps_frontend.sw_reg import sw_reg
from xps_frontend.bram import bram


class shot_ring(DSPBlock):
    # Shot capture into a ring the processor drains during the shot (hdl_sources/shot_ring/shot_ring.v).
    # Ports: din (32 bit), we, trig -> busy. Like snapshot, its registers and RAM are embedded yellow
    # blocks, not drawn in Xcos:
    #   <name>_ctrl    sw_reg From Processor   bit 0 enables; low clears
    #   <name>_len     sw_reg From Processor   words per shot
    #   <name>_count   sw_reg To Processor     words written since enable
    #   <name>_status  sw_reg To Processor     bit 31 shot running, bits 30:0 missed triggers
    #   <name>_bram    shared BRAM, 2^addr_width words of 32 bits
    DEPTH_BITS = (8, 16)    # 2^16 words = 256 M10K, 46 % of the DE10-Nano's

    def initialize(self):
        self.add_source('shot_ring/*')

    @classmethod
    def _addr_width(cls, p, name):
        aw = int(float(p['addr_width']))
        if not cls.DEPTH_BITS[0] <= aw <= cls.DEPTH_BITS[1]:
            raise ValueError('shot_ring %s: addr_width must be %d to %d' % ((name,) + cls.DEPTH_BITS))
        return aw

    def modify_top(self, top):
        self._populate_parent_ports(top)
        aw = self._addr_width(self.blk, self.fullname)
        f = self.fullname
        inst = top.get_instance(entity='shot_ring', name=f)
        inst.add_parameter('ADDR_WIDTH', '%d' % aw)
        inst.add_port('clk', 'user_clk', dir='in')
        for port, width in (('din', 32), ('we', 1), ('trig', 1), ('ctrl', 32), ('length', 32)):
            inst.add_port(port, '%s_%s' % (f, port), parent_port=False, width=width, dir='in')
        for port, width in (('busy', 1), ('count', 32), ('status', 32), ('bram_addr', aw),
                            ('bram_data_in', 32), ('bram_we', 1)):
            inst.add_port(port, '%s_%s' % (f, port), parent_port=False, width=width, dir='out')

    @classmethod
    def embedded_yellow_blocks(cls, blk):
        name = blk['name']
        aw = cls._addr_width(blk, name)

        def reg(suffix, direction, port, xps_port, way):
            return {'block': sw_reg.config(name + suffix, direction, 32, sim_port='off'),
                    'ports': [(port, xps_port, 32, way)]}

        return {
            'yellow_blocks': [
                reg('_ctrl', 'From Processor', 'ctrl', 'user_data_out', 'in'),
                reg('_len', 'From Processor', 'length', 'user_data_out', 'in'),
                reg('_count', 'To Processor', 'count', 'user_data_in', 'out'),
                reg('_status', 'To Processor', 'status', 'user_data_in', 'out'),
                {'block': bram.config(name + '_bram', aw, 32),
                 'ports': [('bram_addr', 'addr', aw, 'out'), ('bram_data_in', 'data_in', 32, 'out'),
                           ('bram_we', 'we', 1, 'out')]},
            ],
            'design_info': [],
        }
