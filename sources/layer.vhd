library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;
use ieee.math_real.all;

use work.node_pkg.all;

entity layer is
generic(
    n_nodes   : natural;
    X_in      : natural;
    X_out     : natural;
    w_depth   : natural;
    layer_w   : layer_files
    );
port(
    --quantization : in std_logic_vector(32-1 downto 0);
    clk       : in std_logic;
    --rst       : in std_logic;
    valid_in  : in std_logic;
    input     : in generic_vector(2*n_nodes*X_in-1 downto 0);
    --w         : in generic_vector(w_depth-1 downto 0);
    valid_out : out std_logic := '0';
    output    : out generic_vector(n_nodes*X_out-1 downto 0):=(others=>(others=>'0')));
end layer;

architecture Behavioral of layer is

    signal valid_out_internal : std_logic_vector(n_nodes-1 downto 0) := (others=>'0');
    signal a_int,b_int : generic_vector(X_in-1 downto 0) := (others=>(others=>'0'));
    
    type layer_input_type is array(2*n_nodes-1 downto 0) of generic_vector(X_in-1 downto 0);
    signal layer_input : layer_input_type := (others=>(others=>(others=>'0')));
    
    constant node_depth : integer := X_out*X_in**2;
    type layer_weight_type is array(n_nodes-1 downto 0) of generic_vector(node_depth-1 downto 0);
    signal w_nodes : layer_weight_type := (others=>(others=>(others=>'0')));
    
    type layer_output_type is array(n_nodes-1 downto 0) of generic_vector(X_out-1 downto 0);
    signal layer_output : layer_output_type := (others=>(others=>(others=>'0')));
   
  
begin

input_split_layer : for i in 0 to 2*n_nodes-1 generate
    input_split_node : for j in 0 to X_in-1 generate
        layer_input(i)(j) <= input(X_in*i+j);
    end generate;
end generate;

--WEIGHT FROM REGISTERS
--weights_splitting : for i in 0 to n_nodes-1 generate
--    w_nodes(i) <= w(i*node_depth+node_depth-1 downto i*node_depth);
--end generate;


nodes_in_layer : for i in 0 to n_nodes-1 generate
    node : entity work.node
    generic map(
        X_in => X_in,
        X_out => X_out,
        node_depth => node_depth,
        w_file_name => layer_w(i)
        )
    port map(
        --quantization=>quantization,
        clk => clk,
        --rst => rst,
        a => layer_input(2*i),
        b => layer_input(2*i+1),
        --V_array => w_nodes(i), 
        valid_in => valid_in,
        c => layer_output(i),
        valid_out => valid_out_internal(i));
end generate;

output_paste_layer : for i in 0 to n_nodes-1 generate
    output_paste_node : for j in 0 to X_out-1 generate
        output(X_out*i+j) <= layer_output(i)(j);
    end generate;
end generate;

valid_out <= '1' when valid_out_internal=std_logic_vector(to_unsigned(2**n_nodes-1,n_nodes)) else '0';

end Behavioral;
