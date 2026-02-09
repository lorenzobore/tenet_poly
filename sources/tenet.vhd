library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;

use work.tenet_pkg.all;
use work.node_pkg.all;

entity tenet is
    port(
    pci_exp_txp : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    pci_exp_txn : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    pci_exp_rxp : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    pci_exp_rxn : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    sys_clk_p   : IN STD_LOGIC;
    sys_clk_n   : IN STD_LOGIC;
    sys_rst_n   : IN STD_LOGIC
    
--    user_clk : in std_logic;
--    user_resetn : in std_logic;
    
--    s_axis_c2h_tdata_0 : out std_logic_vector(AXI_DATA_WIDTH-1 downto 0) := (others=>'0');
--    s_axis_c2h_tlast_0 : out std_logic := '0';
--    s_axis_c2h_tvalid_0 : out std_logic := '0';
--    s_axis_c2h_tready_0 : in std_logic := '0';
--    s_axis_c2h_tkeep_0 : out std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0) := (others=>'0');
    
--    s_axis_tdata_1 : in std_logic_vector(AXI_DATA_WIDTH-1 downto 0);
--    s_axis_tlast_1 : in std_logic;
--    s_axis_tvalid_1 : in std_logic;
--    s_axis_tready_1 : out std_logic;
--    s_axis_tkeep_1 : in std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0)
    );
end tenet;

architecture Behavioral of tenet is

COMPONENT xdma_0
  PORT (
    sys_clk : IN STD_LOGIC;
    sys_clk_gt : IN STD_LOGIC;
    sys_rst_n : IN STD_LOGIC;
    user_lnk_up : OUT STD_LOGIC;
    pci_exp_txp : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    pci_exp_txn : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    pci_exp_rxp : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    pci_exp_rxn : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    axi_aclk : OUT STD_LOGIC;
    axi_aresetn : OUT STD_LOGIC;
    usr_irq_req : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
    usr_irq_ack : OUT STD_LOGIC_VECTOR(0 DOWNTO 0);
    msi_enable : OUT STD_LOGIC;
    msi_vector_width : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    cfg_mgmt_addr : IN STD_LOGIC_VECTOR(18 DOWNTO 0);
    cfg_mgmt_write : IN STD_LOGIC;
    cfg_mgmt_write_data : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    cfg_mgmt_byte_enable : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
    cfg_mgmt_read : IN STD_LOGIC;
    cfg_mgmt_read_data : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    cfg_mgmt_read_write_done : OUT STD_LOGIC;
    cfg_mgmt_type1_cfg_reg_access : IN STD_LOGIC;
    s_axis_c2h_tdata_0 : IN STD_LOGIC_VECTOR(255 DOWNTO 0);
    s_axis_c2h_tlast_0 : IN STD_LOGIC;
    s_axis_c2h_tvalid_0 : IN STD_LOGIC;
    s_axis_c2h_tready_0 : OUT STD_LOGIC;
    s_axis_c2h_tkeep_0 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    m_axis_h2c_tdata_0 : OUT STD_LOGIC_VECTOR(255 DOWNTO 0);
    m_axis_h2c_tlast_0 : OUT STD_LOGIC;
    m_axis_h2c_tvalid_0 : OUT STD_LOGIC;
    m_axis_h2c_tready_0 : IN STD_LOGIC;
    m_axis_h2c_tkeep_0 : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    int_qpll1lock_out : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    int_qpll1outrefclk_out : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    int_qpll1outclk_out : OUT STD_LOGIC_VECTOR(1 DOWNTO 0) 
  );
END COMPONENT;

--XDMA signals
signal sys_rst_n_c, sys_clk, sys_clk_gt : std_logic;
signal user_clk, user_resetn : std_logic;
signal user_lnk_up : std_logic;
signal usr_irq_req,usr_irq_ack : std_logic_vector(0 downto 0);
signal msi_enable : STD_LOGIC;
signal msi_vector_width : STD_LOGIC_VECTOR(2 DOWNTO 0);
signal cfg_mgmt_addr : STD_LOGIC_VECTOR(18 DOWNTO 0);
signal cfg_mgmt_write : std_logic;
signal cfg_mgmt_write_data : std_logic_vector(31 downto 0);
signal cfg_mgmt_byte_enable : STD_LOGIC_VECTOR(3 DOWNTO 0);
signal cfg_mgmt_read : STD_LOGIC;
signal cfg_mgmt_read_data : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal cfg_mgmt_read_write_done : STD_LOGIC;
signal cfg_mgmt_type1_cfg_reg_access : STD_LOGIC;
signal int_qpll1lock_out : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal int_qpll1outrefclk_out : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal int_qpll1outclk_out : STD_LOGIC_VECTOR(1 DOWNTO 0); 
     

--STREAM
signal m_axis_h2c_tdata_0, s_axis_c2h_tdata_0 : std_logic_vector(AXI_DATA_WIDTH-1 downto 0) := (others=>'0');
signal m_axis_h2c_tlast_0, m_axis_h2c_tvalid_0, m_axis_h2c_tready_0 : std_logic := '0';
signal s_axis_c2h_tlast_0, s_axis_c2h_tvalid_0, s_axis_c2h_tready_0 : std_logic := '0';
signal m_axis_h2c_tkeep_0, s_axis_c2h_tkeep_0 : std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0) := (others=>'0');   

--FSM
signal FSM_data_out : std_logic_vector(N_AXIS_WORDS*AXIS_WIDTH-1 downto 0) := (others=>'0');
signal FSM_last_out : std_logic := '0'; 
signal FSM_valid_out : std_logic := '0';

--STREAM REGISTER
signal s_axis_tvalid_0 : std_logic := '0';
signal s_axis_tready_0 : std_logic := '0';
signal s_axis_tdata_0 : STD_LOGIC_VECTOR(AXI_DATA_WIDTH-1 DOWNTO 0) := (others=>'0');
signal s_axis_tkeep_0 : STD_LOGIC_VECTOR(AXI_DATA_WIDTH/8-1 DOWNTO 0) := (others=>'0');
signal s_axis_tlast_0 : std_logic := '0';

signal s_axis_tvalid_1 : STD_LOGIC := '0';
signal s_axis_tready_1 : STD_LOGIC := '0';
signal s_axis_tdata_1  : STD_LOGIC_VECTOR(AXI_DATA_WIDTH-1 DOWNTO 0) := (others=>'0');
signal s_axis_tkeep_1  : STD_LOGIC_VECTOR(AXI_DATA_WIDTH/8-1 DOWNTO 0) := (others=>'0');
signal s_axis_tlast_1  : STD_LOGIC := '0';    

--valid register
signal valid_internal : std_logic := '0';

    
--Tree signals
--signal raw_input : raw_sample_vector := (others=>(others=>(others=>'0')));
signal tree_input : mapped_sample_vector := (others=>(others=>(others=>'0')));
signal output : generic_vector(label_out-1 downto 0) := (others=>(others=>'0'));
signal valid_delayed,ttn_valid,valid_delayed_1,valid_delayed_2 : std_logic := '0';

signal cnt_last : unsigned(15 downto 0) := (others=>'0');
signal new_sample : std_logic := '0';


begin

sys_reset_n_ibuf : IBUF
   port map (
      O => sys_rst_n_c, -- 1-bit output: Buffer output
      I => sys_rst_n  -- 1-bit input: Buffer input
   );

IBUFDS_GTE3_inst : IBUFDS_GTE3
   generic map (
      REFCLK_EN_TX_PATH => '0',   -- Refer to Transceiver User Guide.
      REFCLK_HROW_CK_SEL => "00", -- Refer to Transceiver User Guide.
      REFCLK_ICNTL_RX => "00"     -- Refer to Transceiver User Guide.
   )
   port map (
      O => sys_clk_gt,         -- 1-bit output: Refer to Transceiver User Guide.
      ODIV2 => sys_clk, -- 1-bit output: Refer to Transceiver User Guide.
      CEB => '0',     -- 1-bit input: Refer to Transceiver User Guide.
      I => sys_clk_p,         -- 1-bit input: Refer to Transceiver User Guide.
      IB => sys_clk_n        -- 1-bit input: Refer to Transceiver User Guide.
   );
  
xdma_i : xdma_0
  PORT MAP (
    sys_clk => sys_clk,
    sys_clk_gt => sys_clk_gt,
    sys_rst_n => sys_rst_n,
    user_lnk_up => user_lnk_up,
    pci_exp_txp => pci_exp_txp,
    pci_exp_txn => pci_exp_txn,
    pci_exp_rxp => pci_exp_rxp,
    pci_exp_rxn => pci_exp_rxn,
    axi_aclk => user_clk,
    axi_aresetn => user_resetn,
    usr_irq_req => "0",
    usr_irq_ack => open,
    msi_enable => open,
    msi_vector_width => open,
    
    cfg_mgmt_addr => "0000000000000000000",
    cfg_mgmt_write => '0',
    cfg_mgmt_write_data => x"00000000",
    cfg_mgmt_byte_enable => x"0",
    cfg_mgmt_read => '0',
    cfg_mgmt_read_data => open,
    cfg_mgmt_read_write_done => open,
    cfg_mgmt_type1_cfg_reg_access => '0',
    
    s_axis_c2h_tdata_0 => s_axis_c2h_tdata_0,
    s_axis_c2h_tlast_0 => s_axis_c2h_tlast_0,
    s_axis_c2h_tvalid_0 => s_axis_c2h_tvalid_0,
    s_axis_c2h_tready_0 => s_axis_c2h_tready_0,
    s_axis_c2h_tkeep_0 => s_axis_c2h_tkeep_0,
    
    m_axis_h2c_tdata_0 => s_axis_tdata_1,
    m_axis_h2c_tlast_0 => s_axis_tlast_1,
    m_axis_h2c_tvalid_0 => s_axis_tvalid_1,
    m_axis_h2c_tready_0 => s_axis_tready_1,
    m_axis_h2c_tkeep_0 => s_axis_tkeep_1,
    
    int_qpll1lock_out => open,
    int_qpll1outrefclk_out => open,
    int_qpll1outclk_out => open);
    
s_axis_tready_1 <= '1';

FSM : entity work.sample_FSM
    Port map( 
        user_clk => user_clk,
        s_axis_c2h_tdata_0 => s_axis_tdata_1,
        s_axis_c2h_tlast_0 => s_axis_tlast_1,
        s_axis_c2h_tvalid_0 => s_axis_tvalid_1,
        
        data_out => FSM_data_out,
        last_out => FSM_last_out,
        valid_out => FSM_valid_out);

--data reshape
input_data_reshape : for i in 0 to N-1 generate
    input_data_reshape_feature : for j in 0 to D0-1 generate
        tree_input(i)(j) <= FSM_data_out((D0*i+j)*FIELD + FIELD -1 downto (D0*i+j)*FIELD); 
    end generate;
end generate;

--INPUT FEATURE MAPPING
--input_feature_mapping : for i in 0 to N-1 generate
--    mapping : entity work.poly_mapping 
--    Port map ( 
--        clk => user_clk,
--        raw_input => raw_input(i),
--        valid_in => FSM_valid_out,
--        input => tree_input(i),
--        valid_out => valid_internal
--    );
--end generate;
 
 --valid delay
-- valid_reg : process(user_clk) is
-- begin
-- if rising_edge(user_clk) then
--    valid_delayed <= s_axis_tvalid_1;
--    valid_delayed_1 <= valid_delayed;
--    valid_delayed_2 <= valid_delayed_1;

-- end if;
-- end process;
 
-- input_reg : process(user_clk)is
-- begin
-- if rising_edge(user_clk) then
--    tree_input <= input;
-- end if;
-- end process;

ttn8 : entity work.tree
    Port map( 
        clk => user_clk,
        input => tree_input,
        --weights_array => weights,
        valid_in => FSM_valid_out,
        output => output,
        valid_out => ttn_valid
      );
      
--data reshape
output_reshape : for i in 0 to label_out-1 generate
    s_axis_c2h_tdata_0((i+1)*FIELD-1 downto i*FIELD) <= output(i);
end generate;

--output_data_reshape : for i in label_out to AXI_DATA_WIDTH/FIELD-1 generate
--    s_axis_c2h_tdata_0(i*FIELD + FIELD -1 downto i*FIELD) <= (others=>'0');
--end generate;

s_axis_c2h_tkeep_0 <= (others=>'1') when  ttn_valid = '1' else (others=>'0');     
s_axis_c2h_tvalid_0 <= ttn_valid;                       

new_sample <= ttn_valid and s_axis_c2h_tready_0;        

s_axis_c2h_tlast_0 <= '1' when cnt_last = to_unsigned(packet_length,FIELD)-1 else '0';   

tlast_p : process(user_clk, user_resetn, s_axis_c2h_tlast_0, new_sample, cnt_last)
begin
    if rising_edge(user_clk) then              
        if (user_resetn = '0') or ((s_axis_c2h_tlast_0 and new_sample) = '1') then
            cnt_last <= (others=>'0');
        else
            if new_sample = '1' then
                cnt_last <= cnt_last + 1;
            end if;
        end if;            
    end if;
end process; 

end Behavioral;
