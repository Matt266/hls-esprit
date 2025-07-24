import numpy as np
import bitstring as bs
import sys
from pynq import DefaultIP

from functools import partial

class ESPRIT(DefaultIP):
    '''
    Driver for the ESPRIT IP for DoA estimation.

    Attributes
    ----------

    ctrl: int
        Control signals
        Bit fields:
            0=AP_START 1=AP_DONE 2=AP_IDLE 3=AP_READY 7=AUTO_RESTART 8=SW_RESET 9=INTERRUPT:
        Accessable as:
            ctrl_ap_start: bool
            ctrl_ap_done: bool
            ctrl_ap_idle: bool
            ctrl_ap_ready: bool
            ctrl_auto_restart: bool
            ctrl_sw_reset: bool
            ctrl_interrupt: bool

    gier: int 
        Global Interrupt Enable Register
        Bit fields: 
            0=Enable
        Accessable as:
        gier_enable: bool

    ip_ier: int
        IP Interrupt Enable Register
        Bit fields: 
            0=CHAN0_INT_EN 1=CHAN1_INT_EN
        Accessable as: 
            ip_ier_chan0_int_en: bool
            ip_ier_chan1_int_en: bool

    ip_isr: int
        IP Interrupt Status Register
        Bit fields:
            0=CHAN0_INT_ST 1=CHAN1_INT_ST
        Accessable as:
            ip_isr_chan0_int_st: bool
            ip_isr_chan1_int_st: bool

    auto_restart_counter: int
        Register for auto restart counter 0
        Bit fields: 0:32=auto_restart_counter_0

    delta: float
        Distance between the subarrays

    frequency: float
        Signals center frequency

    c: float
        Propagation speed of the signal

    num_snapshots: int
        Number of snapshots to accumulate for the covariance matrix

    vec_iters: int
        Iterations for QR Iteration EVD of the correlation matrix.
        To balance throughoutput throughout the IP set this to 
        about 1/10 of num_snapshots. 

    val_iters: int
        Iterations for QR Iteration EVD of the Psi-Matrix. 
        To balance throughoutput throughout the IP set this to
        about 1/5 of num_snapshots. 

    axis_packet_size: int
        Number of estimations that are combined to one axi stream packet
        (tlast will be asserted on the last word of a package).
        Each estimation consists of four 32bit numbers:
            | Number Sources | DoA1 | DoA2 | DoA2 |
        If there are less then 3 sources, the corresponding DoA is set to 0. 

    invert_channel: int
        Register with bitflags to invert single input/output axi stream channels. 
            E.g., the RFSoC4x2 has an inverse connection to ADCD, which can be corrected
            for MTS with this feature. 
        Bit fields: 
            0=INVERT_IN1_REAL, 1=INVERT_IN1_IMAG, 2=INVERT_IN2_REAL, 3=INVERT_IN2_IMAG,
            4=INVERT_IN3_REAL, 5=INVERT_IN3_IMAG, 6=INVERT_IN4_REAL, 7=INVERT_IN4_IMAG,
        Accessable as: 
            invert_in1_real: bool
            invert_in1_imag: bool
            invert_in2_real: bool
            invert_in2_imag: bool
            invert_in3_real: bool
            invert_in3_imag: bool
            invert_in4_real: bool
            invert_in4_imag: bool
            invert_out_real: bool
            invert_out_imag: bool
    '''
    
    def __init__(self, description):
        super().__init__(description=description)
        
    bindto = ['othr:hls:esprit:1.0']

    __CTRL_OFFSET = 0x00
    __CTRL_LEN = 32
    __CTRL_DTYPE = 'uint32'
    __CTRL_AP_START = (1<<0)
    __CTRL_AP_DONE = (1<<1)
    __CTRL_AP_IDLE = (1<<2)
    __CTRL_AP_READY = (1<<3)
    __CTRL_AUTO_RESTART = (1<<7)
    __CTRL_SW_RESET = (1<<8)
    __CTRL_INTERRUPT = (1<<9)

    __GIER_OFFSET = 0x04
    __GIER_LEN = 32
    __GIER_DTYPE = 'uint32'
    __GIER_ENABLE = (1<<0)

    __IP_IER_OFFSET = 0x08
    __IP_IER_LEN = 32
    __IP_IER_DTYPE = 'uint32'
    __IP_IER_CHAN0_INT_EN = (1<<0)
    __IP_IER_CHAN1_INT_EN = (1<<1)

    __IP_ISR_OFFSET = 0x0c
    __IP_ISR_LEN = 32
    __IP_ISR_DTYPE = 'uint32'
    __IP_ISR_CHAN0_INT_ST = (1<<0)
    __IP_ISR_CHAN1_INT_ST = (1<<1)

    __AUTO_RESTART_COUNTER_0_OFFSET = 0x10
    __AUTO_RESTART_COUNTER_0_LEN = 32
    __AUTO_RESTART_COUNTER_0_DTYPE = 'uint32'

    __DELTA_OFFSET = 0x14

    __FREQUENCY_OFFSET = 0x1c

    __C_OFFSET = 0x24

    __NUM_SNAPSHOTS_OFFSET = 0x2c
    __NUM_SNAPSHOTS_LEN = 32
    __NUM_SNAPSHOTS_DTYPE = 'int32'

    __VEC_ITERS_OFFSET = 0x34
    __VEC_ITERS_LEN = 32
    __VEC_ITERS_DTYPE = 'int32'

    __VAL_ITERS_OFFSET = 0x3c
    __VAL_ITERS_LEN = 32
    __VAL_ITERS_DTYPE = 'int32'

    __AXIS_PACKET_SIZE_OFFSET = 0x44
    __AXIS_PACKET_SIZE_LEN = 32
    __AXIS_PACKET_SIZE_DTYPE = 'int32'

    __INVERT_CHANNEL_OFFSET = 0x4c
    __INVERT_CHANNEL_LEN = 8
    __INVERT_CHANNEL_DTYPE = 'uint8'
    __INVERT_CHANNEL_INVERT_IN1_REAL = (1<<0)
    __INVERT_CHANNEL_INVERT_IN1_IMAG = (1<<1)
    __INVERT_CHANNEL_INVERT_IN2_REAL = (1<<2)
    __INVERT_CHANNEL_INVERT_IN2_IMAG = (1<<3)
    __INVERT_CHANNEL_INVERT_IN3_REAL = (1<<4)
    __INVERT_CHANNEL_INVERT_IN3_IMAG = (1<<5)
    __INVERT_CHANNEL_INVERT_IN4_REAL = (1<<6)
    __INVERT_CHANNEL_INVERT_IN4_IMAG = (1<<7)

    def __get_register_int(self, offset, len):
        _value = self.read(offset)
        _value = bs.Bits(int=_value, length=len).unpack(f"int{len}")[0]
        return _value
    
    def __set_register_int(self, value: int, offset, len):
        _value = bs.Bits(int=value, length=len).unpack(f"int{len}")[0]
        self.write(offset, _value)

    def __get_register_uint(self, offset, len):
        _value = self.read(offset)
        _value = bs.Bits(uint=_value, length=len).unpack(f"uint{len}")[0]
        return _value
    
    def __set_register_uint(self, value: int, offset, len):
        _value = bs.Bits(uint=value, length=len).unpack(f"uint{len}")[0]
        self.write(offset, _value)

    def __get_register_float32(self, offset):
        _value = self.read(offset)
        _value = _value.to_bytes(4, byteorder=sys.byteorder)
        return np.frombuffer(_value, dtype=np.float32).item()
    
    def __set_register_float32(self, value: float, offset):
        _value = np.array(value, dtype=np.float32).view(dtype=np.uint32).item()
        self.write(offset, _value)

    def __get_flag(self, register, flag):
        return bool(register.fget(self) & flag)
    
    def __set_flag(self, value: bool, register, flag):
        if value:
            register.fset(self, register.fget(self) | flag)
        else: 
            register.fset(self, register.fget(self) & (~flag))

    def __reg_property_int(offset, len, get_func = __get_register_int, set_func = __set_register_int):
        return property(partial(get_func, offset = offset, len = len), partial(set_func, offset = offset, len = len))
    
    def __reg_property_uint(offset, len, get_func = __get_register_uint, set_func = __set_register_uint):
        return property(partial(get_func, offset = offset, len = len), partial(set_func, offset = offset, len = len))
    
    def __reg_property_float32(offset, get_func = __get_register_float32, set_func = __set_register_float32):
        return property(partial(get_func, offset = offset), partial(set_func, offset = offset))
    
    def __flag_property(register, flag, get_func = __get_flag, set_func = __set_flag):
        return property(partial(get_func, register = register, flag = flag), partial(set_func, register = register, flag = flag))

    ctrl = __reg_property_uint(__CTRL_OFFSET, __CTRL_LEN)
    ctrl_ap_start = __flag_property(ctrl, __CTRL_AP_START)
    ctrl_ap_done = __flag_property(ctrl, __CTRL_AP_DONE)
    ctrl_ap_idle = __flag_property(ctrl, __CTRL_AP_IDLE)
    ctrl_ap_ready = __flag_property(ctrl, __CTRL_AP_READY)
    ctrl_ap_restart = __flag_property(ctrl, __CTRL_AUTO_RESTART)
    ctrl_sw_reset = __flag_property(ctrl, __CTRL_SW_RESET)
    ctrl_interrupt = __flag_property(ctrl, __CTRL_INTERRUPT)

    gier = __reg_property_uint(__GIER_OFFSET, __GIER_LEN)
    gier_enable = __flag_property(gier, __GIER_ENABLE)
         
    ip_ier = __reg_property_uint(__IP_IER_OFFSET, __IP_IER_LEN)
    ip_ier_chan0_int_en = __flag_property(ip_ier, __IP_IER_CHAN0_INT_EN)
    ip_ier_chan1_int_en = __flag_property(ip_ier, __IP_IER_CHAN1_INT_EN)

    ip_isr = __reg_property_uint(__IP_ISR_OFFSET, __IP_ISR_LEN)
    ip_isr_chan0_int_st = __flag_property(ip_isr, __IP_ISR_CHAN0_INT_ST)
    ip_isr_chan1_int_st = __flag_property(ip_isr, __IP_ISR_CHAN1_INT_ST)

    auto_restart_counter = __reg_property_uint(__AUTO_RESTART_COUNTER_0_OFFSET, __AUTO_RESTART_COUNTER_0_LEN)

    delta = __reg_property_float32(__DELTA_OFFSET)
    frequency = __reg_property_float32(__FREQUENCY_OFFSET)
    c = __reg_property_float32(__C_OFFSET)
    num_snapshots = __reg_property_int(__NUM_SNAPSHOTS_OFFSET, __NUM_SNAPSHOTS_LEN)
    vec_iters = __reg_property_int(__VEC_ITERS_OFFSET, __VEC_ITERS_LEN, __VEC_ITERS_DTYPE)
    val_iters = __reg_property_int(__VAL_ITERS_OFFSET, __VAL_ITERS_LEN, __VAL_ITERS_DTYPE)
    axis_packet_size = __reg_property_int(__AXIS_PACKET_SIZE_OFFSET, __AXIS_PACKET_SIZE_LEN)

    invert_channel = __reg_property_uint(__INVERT_CHANNEL_OFFSET, __INVERT_CHANNEL_LEN)
    invert_in1_real = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN1_REAL)
    invert_in1_imag = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN1_IMAG)
    invert_in2_real = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN2_REAL)
    invert_in2_imag = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN2_IMAG)
    invert_in3_real = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN3_REAL)
    invert_in3_imag = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN3_IMAG)
    invert_in4_real = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN4_REAL)
    invert_in4_imag = __flag_property(invert_channel, __INVERT_CHANNEL_INVERT_IN4_IMAG)