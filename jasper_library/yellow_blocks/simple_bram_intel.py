import os

from .yellow_block import YellowBlock
from .yellow_block_typecodes import *
from memory import Register

class simple_bram_intel(YellowBlock):
	def initialize(self):
		self.typecode = TYPECODE_BRAM
		if not hasattr(self, 'hdl_root_scilab') or not self.hdl_root_scilab:
			raise RuntimeError('HDL_ROOT_SCILAB is not set; cannot locate simple_bram_intel HDL sources')
		self.add_source(os.path.join(self.hdl_root_scilab, 'simple_bram_intel/simple_bram_intel.v'))

		self.data_width = int(self.data_width)
		self.addr_width = int(self.addr_width)

		if self.data_width % 8 != 0:
			raise RuntimeError("simple_bram_intel data_width must be a multiple of 8")

		self.depth = 1 << self.addr_width
		self.nbytes = self.depth * (self.data_width // 8)

		# the interconnect names a RAM's ports <block>_<block>_*, so the default register (named
		# after the block) is used, as bram.py does
	
	def modify_top(self, top):
		if not top.does_signal_exist('user_clk'):
			top.add_signal('user_clk', width=0)
			top.assign_signal('user_clk', 'axil_clk')

		#if not top.does_signal_exist('user_rst'):
		#	top.add_signal('user_rst', width=0)
		#	top.assign_signal('user_rst', '~axil_rst_n')

		top.add_axi4lite_interface(
			self.unique_name,
			mode='rw',
			nbytes=self.nbytes,
			typecode=self.typecode,
			data_width=self.data_width
		)

		inst = top.get_instance('simple_bram_intel', self.fullname)
		inst.add_parameter('DATA_WIDTH', self.data_width)
		inst.add_parameter('ADDR_WIDTH', self.addr_width)

		inst.add_port('wr_clk',  'user_clk')
		#inst.add_port('wr_rst',  'user_rst')
		inst.add_port('wr_rst',  '~axil_rst_n', parent_sig=False)
		inst.add_port('wr_en',   f'{self.fullname}_wr_en',   width=1, dir='in')
		inst.add_port('wr_data', f'{self.fullname}_wr_data', width=self.data_width, dir='in')

		# the RAM is inside the AXI4-Lite slave; this block drives the slave's user port
		# (<block>_<block>_addr / _data_in / _we), exactly as bram.py does
		inst.add_port('ram_addr', f'{self.unique_name}_{self.unique_name}_addr',    width=self.addr_width, dir='out')
		inst.add_port('ram_data', f'{self.unique_name}_{self.unique_name}_data_in', width=self.data_width, dir='out')
		inst.add_port('ram_we',   f'{self.unique_name}_{self.unique_name}_we',      width=1, dir='out')
