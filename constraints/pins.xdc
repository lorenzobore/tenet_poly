#create_clock -period 4 -name sys_clk [get_ports user_clk]
#create_clock -name user_clk -period 5 [get_nets axi_aclk]

#false paths from weights registers: static values
#set_false_path -from [get_cells {slave_reg_generate[*].slave_reg_0/myip_v1_0_AXI_reg_inst/slv_reg*_reg*}]
#set_false_path -from [get_cells {slave_reg_generate[1].slave_reg_0/myip_v1_0_AXI_reg_inst/slv_reg*_reg*}]
#set_false_path -from [get_cells {slave_reg_generate[2].slave_reg_0/myip_v1_0_AXI_reg_inst/slv_reg*_reg*}]
#set_false_path -from [get_cells {slave_reg_generate[3].slave_reg_0/myip_v1_0_AXI_reg_inst/slv_reg*_reg*}]

set_false_path -from [get_cells xdma_i/inst/pcie3_ip_i/U0/user_reset_reg]

#force SLR for feature maps
set_property USER_SLR_ASSIGNMENT SLR0 [get_cells {sample_cosine[*].cosine_feature}]
set_property USER_SLR_ASSIGNMENT SLR0 [get_cells {sample_sine[*].sine_function}]

#cross SLRs between layer 2 and layer 1
#set_property USER_CROSSING_SLR True [get_nets ttn8/SLR_crossing/internal_data_reg*]
#set_property USER_CROSSING_SLR True [get_nets ttn8/SLR_crossing/internal_valid]

#set_property USER_SLL_REG true [get_cells ttn8/SLR_crossing/internal_valid_reg]
#set_property USER_SLL_REG true [get_cells ttn8/SLR_crossing/valid_out_reg*]

#set_property USER_SLL_REG true [get_cells ttn8/SLR_crossing/internal_data_reg*]
#set_property USER_SLL_REG true [get_cells ttn8/SLR_crossing/data_out_reg*]


#force SLR for layers
#set_property USER_SLR_ASSIGNMENT SLR0 [get_cells {ttn8/layer_3/nodes_in_layer[*].node/*}]
#set_property USER_SLR_ASSIGNMENT SLR0 [get_cells {ttn8/layer_2/nodes_in_layer[*].node/*}]
#set_property USER_SLR_ASSIGNMENT SLR1 [get_cells {ttn8/layer_1/nodes_in_layer[*].node/*}]
#set_property USER_SLR_ASSIGNMENT SLR1 [get_cells {ttn8/layer_0/nodes_in_layer[*].node/*}]

#force SLR for weights
#set_property USER_SLR_ASSIGNMENT SLR1 [get_cells slave_reg_0]
#set_property USER_SLR_ASSIGNMENT SLR1 [get_cells slave_reg_1]
#set_property USER_SLR_ASSIGNMENT SLR1 [get_cells slice_0]
#set_property USER_SLR_ASSIGNMENT SLR1 [get_cells slice_1]


#limit high fanout for clock
#set_property MAX_FANOUT 10000 [get_ports user_clk]



























