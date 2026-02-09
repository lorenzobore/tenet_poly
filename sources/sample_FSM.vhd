library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;

use work.tenet_pkg.all;
use work.node_pkg.all;

entity sample_FSM is
Port (
    user_clk : in std_logic;
 
    s_axis_c2h_tdata_0 : in std_logic_vector(AXI_DATA_WIDTH-1 downto 0);
    s_axis_c2h_tlast_0 : in std_logic := '0';
    s_axis_c2h_tvalid_0 : in std_logic := '0';
    
    data_out : out std_logic_vector(N_AXIS_WORDS*AXIS_WIDTH-1 downto 0) := (others=>'0');
    last_out : out std_logic := '0'; 
    valid_out : out std_logic := '0'
 );
end sample_FSM;

architecture Behavioral of sample_FSM is

    type state_t is (WORD0,WORD1,WORD2,WORD3,WORD4,WORD5,WORD6,WORD7,WORD8,WORD9,WORD10,WORD11,WORD12,WORD13);
    signal state : state_t := (WORD0);
    
    signal internal_data : std_logic_vector(N_AXIS_WORDS*AXIS_WIDTH-1 downto 0) := (others=>'0');
    

begin

    state_change : process(user_clk) is
    begin
    if rising_edge(user_clk) then
    case state is
        when WORD0 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(AXIS_WIDTH-1 downto 0) <= s_axis_c2h_tdata_0;
                state <= WORD1;
            end if;
            valid_out <= '0';
        
        when WORD1 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(2*AXIS_WIDTH-1 downto AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD2;
            end if;
            
        when WORD2 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(3*AXIS_WIDTH-1 downto 2*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD3;
            end if;
            
        when WORD3 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(4*AXIS_WIDTH-1 downto 3*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD4;
            end if;
            valid_out <= '1';
            
        when WORD4 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(5*AXIS_WIDTH-1 downto 4*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD5;
            end if;
            
        when WORD5 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(6*AXIS_WIDTH-1 downto 5*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD6;
            end if;
            
        when WORD6 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(7*AXIS_WIDTH-1 downto 6*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD7;
            end if;
            
        when WORD7 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(8*AXIS_WIDTH-1 downto 7*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD8;
            end if;
            
        when WORD8 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(9*AXIS_WIDTH-1 downto 8*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD9;
            end if;
            
        when WORD9 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(10*AXIS_WIDTH-1 downto 9*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD10;
            end if;
            
        when WORD10 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(11*AXIS_WIDTH-1 downto 10*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD11;
            end if;
            
        when WORD11 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(12*AXIS_WIDTH-1 downto 11*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD12;
            end if;
            
        when WORD12 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(13*AXIS_WIDTH-1 downto 12*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD13;
            end if;
            
        when WORD13 =>
            if s_axis_c2h_tvalid_0='1' then
                internal_data(14*AXIS_WIDTH-1 downto 13*AXIS_WIDTH) <= s_axis_c2h_tdata_0;
                state <= WORD0;
            end if;
            valid_out <= '1';
            
        when others =>
            state <= WORD0;
    end case;
    end if;
    end process;
    
    last_out <= s_axis_c2h_tlast_0;
    data_out <= internal_data;
   

end Behavioral;
