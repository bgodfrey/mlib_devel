from .yellow_block import YellowBlock
from .yellow_block_typecodes import *
from memory import Register
from constraints import RawConstraint

class sw_reg(YellowBlock):
    def initialize(self):
        '''
        This function is called by YellowBlocks __init__ method.
        We could override __init__ here, but this seems a little
        bit more user friendly.
        '''
        self.typecode = TYPECODE_SWREG
        self.platform_support = 'all'
        self.requirements = ['wb_clk']
        # Quartus (Intel) builds use their own wb_register variants
        quartus = self.platform.backend_target == 'quartus'
        if not hasattr(self, 'init_val'):
            self.init_val = 0
        # The Quartus toolflow reads the register layout from the block itself
        if quartus and self.platform.mmbus_architecture[0] == 'AXI4-Lite':
            self.memory_map = [Register(name=self.unique_name, mode='rw', offset=0, default_val=self.init_val)]
        if self.blk['io_dir'] == 'To Processor':
            self.add_source('wb_register_simulink2ppc_intel' if quartus else 'wb_register_simulink2ppc')
        elif self.blk['io_dir'] == 'From Processor':
            self.add_source('wb_register_ppc2simulink_intel' if quartus else 'wb_register_ppc2simulink')

    def modify_top(self,top):
        quartus = self.platform.backend_target == 'quartus'
        # The clock-crossing module's input side is the clock the data is written in:
        # user_clk for To Processor, axil_clk for From Processor. The Quartus flow uses
        # that; the existing Vivado flow keeps its original assignment.
        to_ip_clk, to_ip_rst = ('user_clk', 'user_rst') if quartus else ('axil_clk', 'axil_rst')
        from_ip_clk, from_ip_rst = ('axil_clk', 'axil_rst') if quartus else ('user_clk', 'user_rst')
        if self.blk['io_dir'] == 'To Processor':
            if self.platform.mmbus_architecture[0] == 'AXI4-Lite':
                # Inst a module that sits on clock crossing boundary
                module = 'cdc_synchroniser'
                top.add_axi4lite_interface(regname=self.unique_name, mode='r', nbytes=4, typecode=self.typecode)
                inst = top.get_instance(entity=module, name=self.fullname)
                inst.add_parameter('G_BUS_WIDTH', value=32)
                inst.add_port('IP_CLK',       signal=to_ip_clk, parent_sig=False)
                inst.add_port('IP_RESET',     signal=to_ip_rst, parent_sig=False)
                inst.add_port('IP_BUS_VALID', signal='1\'b1', parent_sig=False)
                inst.add_port('IP_BUS',       signal='%s_user_data_in'%self.fullname, width=32, parent_sig=True)
                inst.add_port('OP_BUS',       signal='%s_%s_in' % (self.blocktype, self.unique_name), width=32, parent_sig=True)
            else:
                module = 'wb_register_simulink2ppc_intel' if quartus else 'wb_register_simulink2ppc'
                inst = top.get_instance(entity=module, name=self.fullname)
                inst.add_wb_interface(regname=self.unique_name, mode='r', nbytes=4, typecode=self.typecode)
                inst.add_port('user_clk', signal='user_clk', parent_sig=False)
                inst.add_port('user_data_in', signal='%s_user_data_in'%self.fullname, width=32)
        elif self.blk['io_dir'] == 'From Processor':
            if self.platform.mmbus_architecture[0] == 'AXI4-Lite':
                # Inst a module that sits on clock crossing boundary
                module = 'cdc_synchroniser'
                top.add_axi4lite_interface(regname=self.unique_name, mode='rw', nbytes=4, default_val=self.init_val, typecode=self.typecode)
                inst = top.get_instance(entity=module, name=self.fullname)
                inst.add_parameter('G_BUS_WIDTH', value=32)
                inst.add_parameter('G_OP_INITIAL_VAL', value="32'h%x" % self.init_val)
                inst.add_port('IP_CLK',       signal=from_ip_clk, parent_sig=False)
                inst.add_port('IP_RESET',     signal=from_ip_rst, parent_sig=False)
                inst.add_port('IP_BUS_VALID', signal='%s_%s_out_we' % (self.blocktype, self.unique_name), parent_sig=False)
                inst.add_port('OP_BUS',       signal='%s_user_data_out'%self.fullname, width=32, parent_sig=True)
                inst.add_port('IP_BUS',       signal='%s_%s_out'%(self.blocktype, self.unique_name), width=32, parent_sig=True)

            else:
                module = 'wb_register_ppc2simulink_intel' if quartus else 'wb_register_ppc2simulink'
                inst = top.get_instance(entity=module, name=self.fullname)
                inst.add_parameter('INIT_VAL', "32'h%x"%self.init_val)
                inst.add_wb_interface(regname=self.unique_name, mode='rw', nbytes=4, typecode=self.typecode)
                inst.add_port('user_clk', signal='user_clk', parent_sig=False)
                inst.add_port('user_data_out', signal='%s_user_data_out'%self.fullname, width=32)

    #def gen_constraints(self):
    #    if self.platform.mmbus_architecture[0] == 'AXI4-Lite':
    #        return []
    #    else:
    #        # Allow 2 cycles for the handshaking registers. Could TIG them altogether?
    #        return [
    #            RawConstraint('set_multicycle_path -from [get_pins %s/register_request_reg/C] -to [get_pins %s/register_requestR_reg/D] 2' % (self.fullname, self.fullname)),
    #            RawConstraint('set_multicycle_path -from [get_pins %s/register_request_reg/C] -to [get_pins %s/register_requestR_reg/D] -hold 1' % (self.fullname, self.fullname)),
    #        ]
