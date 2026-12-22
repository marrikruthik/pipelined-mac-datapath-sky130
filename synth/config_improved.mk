export DESIGN_NICKNAME    = mac_improved
export DESIGN_NAME        = mac_top
export PLATFORM           = sky130hd

export PROJ_DIR           = /home/kruthik/vlsi_new/projects/pipelined_mac_datapath
export VERILOG_FILES      = $(PROJ_DIR)/rtl/mult_16x16.v \
                            $(PROJ_DIR)/rtl/acc_40bit.v \
                            $(PROJ_DIR)/rtl/mac_top.v

export SDC_FILE           = $(PROJ_DIR)/synth/constraint_improved.sdc

export CORE_UTILIZATION   = 50
export PLACE_DENSITY      = 0.60
export SYNTH_STRATEGY     = DELAY 4
export SETUP_SLACK_MARGIN = 0.15
export TNS_END_PERCENT    = 100
export LEC_CHECK          = 0
