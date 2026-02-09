library IEEE;
use ieee.std_logic_unsigned.all;
use std.textio.all;
use ieee.math_real.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

--for simulation!
--library ieee_proposed;
--use ieee_proposed.fixed_pkg.all;

--library ieee_proposed;
--use ieee_proposed.fixed_float_types.all; -- ieee_proposed for VHDL-93 version
--use ieee_proposed.fixed_pkg.all; -- ieee_proposed for compatibility version

use work.node_pkg.all;
use work.fixed_pkg.all;

entity mult_2 is
PORT (
    CLK : IN STD_LOGIC;
    CE : IN STD_LOGIC;
    A : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
    B : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
    P : OUT STD_LOGIC_VECTOR(2*FIELD-1 DOWNTO 0) 
  );
end mult_2;

architecture Behavioral of mult_2 is

    signal s_a, s_b : sfixed (int_part-1 downto -frac_part);

    type register_type is array(0 to DSP_REG-1) of sfixed(2*int_part-1 downto -2*frac_part);
    signal result_register : register_type := (others=>(others=>'0'));
begin

    s_a <= to_sfixed(A,int_part-1,-frac_part);
    s_b <= to_sfixed(B,int_part-1,-frac_part);
    
    multiply : process (CLK) is
    begin
    if rising_edge(CLK) then
        if CE='1' then
            result_register(0) <= s_a*s_b;
        end if;
        
        for i in 1 to DSP_REG-1 loop
            result_register(i) <= result_register(i-1);
        end loop;
        
    end if;
    end process;
    
    P <= std_logic_vector(result_register(DSP_REG-1));
    
end Behavioral;
