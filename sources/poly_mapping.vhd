library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library UNISIM;
use UNISIM.VComponents.all;
use ieee.std_logic_unsigned.all;
use std.textio.all;
use ieee.math_real.all;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.node_pkg.all;
use work.fixed_pkg.all;

entity poly_mapping is
Port ( 
    clk : in std_logic;
    raw_input : in raw_feature_vector;
    valid_in : in std_logic;
    input : out mapped_feature_vector := (others=>(others=>'0'));
    valid_out : out std_logic
);
end poly_mapping;

architecture Behavioral of poly_mapping is

    component mult_2 is
    PORT (
        CLK : IN STD_LOGIC;
        CE : IN STD_LOGIC;
        A : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
        B : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
        P : OUT STD_LOGIC_VECTOR(2*FIELD-1 DOWNTO 0) 
      );
    end component;
    
    type mult_result is array (0 to D_red) of std_logic_vector(2*FIELD-1 downto 0);
    signal internal_input : mult_result := (others=>(others=>'0'));
    
begin

input(0) <= "0100000000000000";
input(1) <= raw_input(0);
input(2) <= raw_input(1);
input(3) <= raw_input(2);
input(4) <= internal_input(0)(frac_part+FIELD-1 downto frac_part);
input(5) <= internal_input(1)(frac_part+FIELD-1 downto frac_part);
input(6) <= internal_input(2)(frac_part+FIELD-1 downto frac_part);


squares : for i in 0 to D_red-1 generate
    multiplication : entity work.mult_2
        PORT MAP(
        CLK =>clk,
        CE => valid_in,
        A => raw_input(i),
        B => raw_input(i),
        P => internal_input(i)
      );
end generate;

valid_ff : process(clk) is
begin
if rising_edge(clk) then
    valid_out <= valid_in;
end if;
end process;


end Behavioral;
