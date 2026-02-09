library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.math_real.all;

use work.node_pkg.all;

 
entity adder_tree is
    generic(
        base : natural);
    port ( 
        clk   : in  std_logic;
        a     : in  generic_vector(0 to base-1);
        res   : out std_logic_vector(FIELD-1 downto 0) := (others=>'0')
    );
end adder_tree;
             
architecture Behavioral of adder_tree is  

--number of layers in adder_tree
constant sum_l : natural := natural(log2(real(base)));  

type res_i_t is array (0 to base-1) of std_logic_vector(FIELD-1 downto 0); 
type res_t is array (0 to sum_l) of res_i_t;
signal res_i : res_t :=(others=>(others=>(others=>'0')));

--type a_in_t is array (0 to D-1) of sfixed(1 downto -14);
--signal a_in : a_in_t;

begin  

--assign input layer values
a_in_gen: for i in 0 to base-1 generate
    res_i(0)(i) <= a(i);
end generate;    
 
--compute values of interanl layers 
add_p_g: for k in 1 to sum_l generate
    add_p: process(clk)
    begin
        if rising_edge(clk) then     
            for i in 0 to (base/(2*k))-1 loop
                 res_i(k)(i) <= res_i(k-1)(i*2) + res_i(k-1)(i*2+1);
            end loop;      
        end if;
    end process;       
end generate;    

res <= res_i(sum_l)(0); 

end Behavioral;