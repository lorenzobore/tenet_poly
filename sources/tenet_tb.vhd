library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;

use work.tenet_pkg.all;
use work.node_pkg.all;

entity tenet_tb is
end tenet_tb;

architecture Behavioral of tenet_tb is

    component tenet is
    port(
--    pci_exp_txp : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
--    pci_exp_txn : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
--    pci_exp_rxp : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
--    pci_exp_rxn : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
--    sys_clk_p   : IN STD_LOGIC;
--    sys_clk_n   : IN STD_LOGIC;
--    sys_rst_n   : IN STD_LOGIC;
    
    user_clk : in std_logic;
    user_resetn : in std_logic;
    
    s_axis_c2h_tdata_0 : out std_logic_vector(AXI_DATA_WIDTH-1 downto 0);
    s_axis_c2h_tlast_0 : out std_logic;
    s_axis_c2h_tvalid_0 : out std_logic;
    s_axis_c2h_tready_0 : in std_logic;
    s_axis_c2h_tkeep_0 : out std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0);
    
    s_axis_tdata_1 : in std_logic_vector(AXI_DATA_WIDTH-1 downto 0);
    s_axis_tlast_1 : in std_logic;
    s_axis_tvalid_1 : in std_logic;
    s_axis_tready_1 : out std_logic;
    s_axis_tkeep_1 : in std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0)
    );
    end component;
    
    signal user_clk : std_logic := '1';
    signal user_resetn : std_logic := '1';
    
    signal s_axis_c2h_tdata_0 : std_logic_vector(AXI_DATA_WIDTH-1 downto 0) := (others=>'0');
    signal s_axis_c2h_tlast_0 : std_logic := '0';
    signal s_axis_c2h_tvalid_0 : std_logic := '0';
    signal s_axis_c2h_tready_0 : std_logic := '1';
    signal s_axis_c2h_tkeep_0 : std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0);
    signal m_axis_h2c_tdata_0 : std_logic_vector(AXI_DATA_WIDTH-1 downto 0) := (others=>'0');
    signal m_axis_h2c_tlast_0 : std_logic := '0';
    signal m_axis_h2c_tvalid_0 : std_logic := '0';
    signal m_axis_h2c_tready_0 : std_logic := '0';
    signal m_axis_h2c_tkeep_0 : std_logic_vector(AXI_DATA_WIDTH/8-1 downto 0) := (others=>'0');
    

begin

    DUT : entity work.tenet
    port map(
        user_clk => user_clk,
        user_resetn => user_resetn,
        
        --weights_from_slaves=>weights_from_slaves,
        s_axis_c2h_tdata_0=> s_axis_c2h_tdata_0,
        s_axis_c2h_tlast_0=>s_axis_c2h_tlast_0,
        s_axis_c2h_tvalid_0=>s_axis_c2h_tvalid_0,
        s_axis_c2h_tready_0=>s_axis_c2h_tready_0,
        s_axis_c2h_tkeep_0=>s_axis_c2h_tkeep_0,
        
        s_axis_tdata_1 =>m_axis_h2c_tdata_0,
        s_axis_tlast_1=>m_axis_h2c_tlast_0,
        s_axis_tvalid_1=>m_axis_h2c_tvalid_0,
        s_axis_tready_1=>m_axis_h2c_tready_0,
        s_axis_tkeep_1=>m_axis_h2c_tkeep_0);

    user_clk <= not user_clk after 2 ns;
    
    
    stimuli : process is
    begin
    
        --wait for 496 ns;
        
        wait for 32 ns;
        
        
       
        wait for 4 ns;
        m_axis_h2c_tvalid_0 <= '1';
        
m_axis_h2c_tdata_0(15 downto 0) <= "0001100111100100"; --0.404541015625
m_axis_h2c_tdata_0(31 downto 16) <= "0010000011011011"; --0.51336669921875
m_axis_h2c_tdata_0(47 downto 32) <= "0010100110110001"; --0.65142822265625
m_axis_h2c_tdata_0(63 downto 48) <= "0001001101000010"; --0.3009033203125
m_axis_h2c_tdata_0(79 downto 64) <= "0000111001010011"; --0.22381591796875
m_axis_h2c_tdata_0(95 downto 80) <= "1111101001110011"; ---0.08673095703125
m_axis_h2c_tdata_0(111 downto 96) <= "0000000100110001"; --0.01861572265625
m_axis_h2c_tdata_0(127 downto 112) <= "0010001010110010"; --0.5421142578125
m_axis_h2c_tdata_0(143 downto 128) <= "0010000101011011"; --0.52117919921875
m_axis_h2c_tdata_0(159 downto 144) <= "0010000000010010"; --0.5010986328125
m_axis_h2c_tdata_0(175 downto 160) <= "0001011001101010"; --0.3502197265625
m_axis_h2c_tdata_0(191 downto 176) <= "0000111001111011"; --0.22625732421875
m_axis_h2c_tdata_0(207 downto 192) <= "1111100111011001"; ---0.09613037109375
m_axis_h2c_tdata_0(223 downto 208) <= "0000000100010111"; --0.01702880859375
m_axis_h2c_tdata_0(239 downto 224) <= "0011111010011101"; --0.97833251953125
m_axis_h2c_tdata_0(255 downto 240) <= "0000000001010001"; --0.00494384765625

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(31 downto 16) <= "1111111111111010"; ---0.0003662109375
m_axis_h2c_tdata_0(47 downto 32) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(63 downto 48) <= "1111001100000110"; ---0.2027587890625
m_axis_h2c_tdata_0(79 downto 64) <= "0000001010110000"; --0.0419921875
m_axis_h2c_tdata_0(95 downto 80) <= "0011111001001111"; --0.97357177734375
m_axis_h2c_tdata_0(111 downto 96) <= "1111101011000111"; ---0.08160400390625
m_axis_h2c_tdata_0(127 downto 112) <= "0000000001110000"; --0.0068359375
m_axis_h2c_tdata_0(143 downto 128) <= "1111010111100010"; ---0.1580810546875
m_axis_h2c_tdata_0(159 downto 144) <= "0000000110100101"; --0.02569580078125
m_axis_h2c_tdata_0(175 downto 160) <= "1111011100010111"; ---0.13922119140625
m_axis_h2c_tdata_0(191 downto 176) <= "0000000101000110"; --0.0198974609375
m_axis_h2c_tdata_0(207 downto 192) <= "0011101001111100"; --0.913818359375
m_axis_h2c_tdata_0(223 downto 208) <= "1111011010011100"; ---0.146728515625
m_axis_h2c_tdata_0(239 downto 224) <= "0000000110000010"; --0.0235595703125
m_axis_h2c_tdata_0(255 downto 240) <= "1110101000001101"; ---0.34295654296875

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "0000100000111101"; --0.12872314453125
m_axis_h2c_tdata_0(31 downto 16) <= "1111101000010101"; ---0.09246826171875
m_axis_h2c_tdata_0(47 downto 32) <= "0000000010011001"; --0.00933837890625
m_axis_h2c_tdata_0(63 downto 48) <= "0011101000000000"; --0.90625
m_axis_h2c_tdata_0(79 downto 64) <= "1111011001000101"; ---0.15203857421875
m_axis_h2c_tdata_0(95 downto 80) <= "0000000110100010"; --0.0255126953125
m_axis_h2c_tdata_0(111 downto 96) <= "1110100010101010"; ---0.3646240234375
m_axis_h2c_tdata_0(127 downto 112) <= "0000100101100100"; --0.146728515625
m_axis_h2c_tdata_0(143 downto 128) <= "0000000101010101"; --0.02081298828125
m_axis_h2c_tdata_0(159 downto 144) <= "0000000000001000"; --0.00048828125
m_axis_h2c_tdata_0(175 downto 160) <= "0011100110100101"; --0.90069580078125
m_axis_h2c_tdata_0(191 downto 176) <= "1111011000110110"; ---0.1529541015625
m_axis_h2c_tdata_0(207 downto 192) <= "0000000110101010"; --0.0260009765625
m_axis_h2c_tdata_0(223 downto 208) <= "1110100001100111"; ---0.36871337890625
m_axis_h2c_tdata_0(239 downto 224) <= "0000100110101001"; --0.15093994140625
m_axis_h2c_tdata_0(255 downto 240) <= "1111101100011010"; ---0.0765380859375

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "0000000001101011"; --0.00653076171875
m_axis_h2c_tdata_0(31 downto 16) <= "0011100010000111"; --0.88323974609375
m_axis_h2c_tdata_0(47 downto 32) <= "1111011001000000"; ---0.15234375
m_axis_h2c_tdata_0(63 downto 48) <= "0000000110101111"; --0.02630615234375
m_axis_h2c_tdata_0(79 downto 64) <= "1110100001000011"; ---0.37091064453125
m_axis_h2c_tdata_0(95 downto 80) <= "0000100111111000"; --0.15576171875
m_axis_h2c_tdata_0(111 downto 96) <= "1111010001101001"; ---0.18109130859375
m_axis_h2c_tdata_0(127 downto 112) <= "0000001001100000"; --0.037109375
m_axis_h2c_tdata_0(143 downto 128) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(159 downto 144) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(175 downto 160) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(191 downto 176) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(207 downto 192) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(223 downto 208) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(239 downto 224) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(255 downto 240) <= "0000000000000000"; --0.0

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "0010000101011011"; --0.52117919921875
m_axis_h2c_tdata_0(31 downto 16) <= "0010000000010010"; --0.5010986328125
m_axis_h2c_tdata_0(47 downto 32) <= "0001011001101010"; --0.3502197265625
m_axis_h2c_tdata_0(63 downto 48) <= "0000111001111011"; --0.22625732421875
m_axis_h2c_tdata_0(79 downto 64) <= "1111100111011001"; ---0.09613037109375
m_axis_h2c_tdata_0(95 downto 80) <= "0000000100010111"; --0.01702880859375
m_axis_h2c_tdata_0(111 downto 96) <= "0011111010011101"; --0.97833251953125
m_axis_h2c_tdata_0(127 downto 112) <= "0000000001010001"; --0.00494384765625
m_axis_h2c_tdata_0(143 downto 128) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(159 downto 144) <= "1111111111111010"; ---0.0003662109375
m_axis_h2c_tdata_0(175 downto 160) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(191 downto 176) <= "1111001100000110"; ---0.2027587890625
m_axis_h2c_tdata_0(207 downto 192) <= "0000001010110000"; --0.0419921875
m_axis_h2c_tdata_0(223 downto 208) <= "0011111001001111"; --0.97357177734375
m_axis_h2c_tdata_0(239 downto 224) <= "1111101011000111"; ---0.08160400390625
m_axis_h2c_tdata_0(255 downto 240) <= "0000000001110000"; --0.0068359375

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "1111010111100010"; ---0.1580810546875
m_axis_h2c_tdata_0(31 downto 16) <= "0000000110100101"; --0.02569580078125
m_axis_h2c_tdata_0(47 downto 32) <= "1111011100010111"; ---0.13922119140625
m_axis_h2c_tdata_0(63 downto 48) <= "0000000101000110"; --0.0198974609375
m_axis_h2c_tdata_0(79 downto 64) <= "0011101001111100"; --0.913818359375
m_axis_h2c_tdata_0(95 downto 80) <= "1111011010011100"; ---0.146728515625
m_axis_h2c_tdata_0(111 downto 96) <= "0000000110000010"; --0.0235595703125
m_axis_h2c_tdata_0(127 downto 112) <= "1110101000001101"; ---0.34295654296875
m_axis_h2c_tdata_0(143 downto 128) <= "0000100000111101"; --0.12872314453125
m_axis_h2c_tdata_0(159 downto 144) <= "1111101000010101"; ---0.09246826171875
m_axis_h2c_tdata_0(175 downto 160) <= "0000000010011001"; --0.00933837890625
m_axis_h2c_tdata_0(191 downto 176) <= "0011101000000000"; --0.90625
m_axis_h2c_tdata_0(207 downto 192) <= "1111011001000101"; ---0.15203857421875
m_axis_h2c_tdata_0(223 downto 208) <= "0000000110100010"; --0.0255126953125
m_axis_h2c_tdata_0(239 downto 224) <= "1110100010101010"; ---0.3646240234375
m_axis_h2c_tdata_0(255 downto 240) <= "0000100101100100"; --0.146728515625

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "0000000101010101"; --0.02081298828125
m_axis_h2c_tdata_0(31 downto 16) <= "0000000000001000"; --0.00048828125
m_axis_h2c_tdata_0(47 downto 32) <= "0011100110100101"; --0.90069580078125
m_axis_h2c_tdata_0(63 downto 48) <= "1111011000110110"; ---0.1529541015625
m_axis_h2c_tdata_0(79 downto 64) <= "0000000110101010"; --0.0260009765625
m_axis_h2c_tdata_0(95 downto 80) <= "1110100001100111"; ---0.36871337890625
m_axis_h2c_tdata_0(111 downto 96) <= "0000100110101001"; --0.15093994140625
m_axis_h2c_tdata_0(127 downto 112) <= "1111101100011010"; ---0.0765380859375
m_axis_h2c_tdata_0(143 downto 128) <= "0000000001101011"; --0.00653076171875
m_axis_h2c_tdata_0(159 downto 144) <= "0011100010000111"; --0.88323974609375
m_axis_h2c_tdata_0(175 downto 160) <= "1111011001000000"; ---0.15234375
m_axis_h2c_tdata_0(191 downto 176) <= "0000000110101111"; --0.02630615234375
m_axis_h2c_tdata_0(207 downto 192) <= "1110100001000011"; ---0.37091064453125
m_axis_h2c_tdata_0(223 downto 208) <= "0000100111111000"; --0.15576171875
m_axis_h2c_tdata_0(239 downto 224) <= "1111010001101001"; ---0.18109130859375
m_axis_h2c_tdata_0(255 downto 240) <= "0000001001100000"; --0.037109375

wait for 4 ns;
m_axis_h2c_tdata_0(15 downto 0) <= "0010111001110000"; --0.7255859375
m_axis_h2c_tdata_0(31 downto 16) <= "0001110101110110"; --0.4603271484375
m_axis_h2c_tdata_0(47 downto 32) <= "0001001010110001"; --0.29205322265625
m_axis_h2c_tdata_0(63 downto 48) <= "0001011110101101"; --0.36993408203125
m_axis_h2c_tdata_0(79 downto 64) <= "0000110000010010"; --0.1885986328125
m_axis_h2c_tdata_0(95 downto 80) <= "0000001111110110"; --0.0618896484375
m_axis_h2c_tdata_0(111 downto 96) <= "0000000001010110"; --0.0052490234375
m_axis_h2c_tdata_0(127 downto 112) <= "0011110010000100"; --0.945556640625
m_axis_h2c_tdata_0(143 downto 128) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(159 downto 144) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(175 downto 160) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(191 downto 176) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(207 downto 192) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(223 downto 208) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(239 downto 224) <= "0000000000000000"; --0.0
m_axis_h2c_tdata_0(255 downto 240) <= "0000000000000000"; --0.0


        m_axis_h2c_tlast_0 <= '1';
        wait for 4 ns;
        
        m_axis_h2c_tvalid_0 <= '0';
        m_axis_h2c_tkeep_0 <= (others=>'0');
        wait for 4 ns;
       
        wait;
        
    
    end process;

end Behavioral;
