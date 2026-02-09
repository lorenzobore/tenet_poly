library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity test_multiplication is
generic(
    width : natural := 11
);
port(
    clk : in std_logic;
    a : in std_logic_vector(width-1 downto 0);
    b : in std_logic_vector(width-1 downto 0);
    c : out std_logic_vector(2*width-1 downto 0)
);
end test_multiplication;

architecture Behavioral of test_multiplication is

    signal temp : signed(2*width-1 downto 0) := (others=>'0');
    attribute USE_DSP : string;
    attribute USE_DSP of temp : signal is "no";
    

begin


c <= std_logic_vector(temp);


process(clk) is
begin
if rising_edge(clk) then
    temp <= signed(a)*signed(b);
end if;
end process;

end Behavioral;
