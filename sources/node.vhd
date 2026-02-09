library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;
use ieee.math_real.all;

use work.node_pkg.all;


entity node is
    generic (
        X_in        : natural;
        X_out       : natural;
        node_depth  : natural;
        w_file_name : string
        );
    port ( 
        --quantization : in std_logic_vector(32-1 downto 0);
        clk         : in  std_logic;
        --rst         : in  std_logic;
        a           : in  generic_vector(X_in-1 downto 0);
        b           : in  generic_vector(X_in-1 downto 0);
        --V_array     : in  generic_vector(node_depth-1 downto 0);
        valid_in    : in  std_logic;
        c           : out generic_vector(X_out-1 downto 0):=(others=>(others=>'0'));
        valid_out   : out std_logic := '0');
end node;

architecture Behavioral of node is

--DIRECT DSP INSTANTIATION
COMPONENT mult_1
  PORT (
    CLK : IN STD_LOGIC;
    CE : IN STD_LOGIC;
    A : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
    B : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
    P : OUT STD_LOGIC_VECTOR(2*FIELD-1 DOWNTO 0) 
  );
END COMPONENT;

component mult_2 is
PORT (
    CLK : IN STD_LOGIC;
    CE : IN STD_LOGIC;
    A : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
    B : IN STD_LOGIC_VECTOR(FIELD-1 DOWNTO 0);
    P : OUT STD_LOGIC_VECTOR(2*FIELD-1 DOWNTO 0) 
  );
end component;


--FIRST MULTIPLICATION
type ab_t is array (X_in*X_in-1 downto 0) of std_logic_vector(2*FIELD-1 downto 0);
signal ab : ab_t := (others=>(others=>'0')); 

--reduced
--type a_t_red is array (a'range) of std_logic_vector(FIELD-1 downto 0);
type ab_t_red is array (X_in*X_in-1 downto 0) of std_logic_vector(FIELD-1 downto 0);
signal ab_red : ab_t_red := (others=>(others=>'0'));

--WEIGHTS
constant w_init : generic_weights_vector(X_in*X_in*X_out-1 downto 0) := init_ram_hex(X_in,X_out,w_file_name);
--type wa_t is array (a'range) of std_logic_vector(FIELD-1 downto 0);
type wab_t is array (X_in*X_in-1 downto 0) of std_logic_vector(FIELD-1 downto 0);
type wabc_t is array (X_out-1 downto 0) of wab_t;
signal w : wabc_t := (others=>(others=>(others=>'0')));

--SECOND MULTIPLICATION
type v_t is array (X_out-1 downto 0) of ab_t;
signal v : v_t := (others=>(others=>(others=>'0')));

--reduced 
type sum_v_c_t is array (X_out-1 downto 0) of generic_vector(X_in*X_in-1 downto 0);
signal sum_v : sum_v_c_t := (others=>(others=>(others=>'0')));

--ADDER TREE 
type adder_out_t is array (c'range) of std_logic_vector(FIELD-1 downto 0);
signal adder_out : adder_out_t := (others=>(others=>'0'));


--LATENCY COUNTER
constant LATENCY_M : natural := DSP_REG+DSP_REG;
signal reg : std_logic_vector(LATENCY_M + natural(log2(real(X_in*X_in)))-1 downto 0) := (others=>'0');


begin         


--RESHAPE WEIGHTS: FLAT -> 3D TENSOR
w_c_gen : for i in 0 to X_in*X_in-1 generate
    w_ab_gen : for j in 0 to X_out-1 generate     
        w(j)(i) <= w_init(X_out*i+j)(w_FIELD-1 downto w_FIELD-FIELD);   --uncomment fr weights from file
        --w(j)(i) <= V_array(X_out*i+j); --uncomment for weights from MM
    end generate;
end generate;        

--FIRST MULTIPLICATION
mult_1_a_gen : for i in a'range generate 
    mult_1_b_gen : for j in b'range generate 
--        mult_a_b : mult_1
--          PORT MAP (
--            CLK => clk,
--            CE => valid_in,
--            A => a(i),
--            B => b(j),
--            P => ab(X_in*i+j)
--          );
        mult_a_b : entity work.mult_2
        PORT MAP(
        CLK =>clk,
        CE => valid_in,
        A => a(i),
        B => b(j),
        P => ab(X_in*i+j)
      );
       
    end generate;
end generate;

--BIT REDUCTION
ab_red_gen : for i in 0 to X_in*X_in-1 generate 
    ab_red(i) <= ab(i)(frac_part+FIELD-1 downto frac_part);
end generate;

----SECOND MULTIPLICATION 
mult_2_a_gen : for k in 0 to X_out-1 generate
    mult_2_b_gen : for i in 0 to X_in*X_in-1 generate
--        mult_v_ab : mult_1
--              PORT MAP (
--                CLK => clk,
--                CE => valid_in,
--                A => w(k)(i),
--                B => ab_red(i),
--                P => v(k)(i)
--              );
        mult_v_ab : entity work.mult_2
            PORT MAP(
            CLK =>clk,
            CE =>reg(DSP_REG-1),
            A => w(k)(i),
            B => ab_red(i),
            P => v(k)(i)
      );
    end generate;
end generate;


--BIT REDUCTION
v_red_gen : for k in 0 to X_out-1 generate
    v_red : for i in 0 to X_in*X_in-1 generate 
        sum_v(k)(i) <= v(k)(i)(frac_part+FIELD-1 downto frac_part);
    end generate;
end generate;
      

--ADDER TREE
c_gen: for k in c'range generate
    adder_tree_i: entity work.adder_tree
        generic map(
            base => natural(X_in*X_in))
        port map (
            clk    => clk,
            a      => sum_v(k)(X_in*X_in-1 downto 0),
            res    => adder_out(k)
        );
    c(k) <= adder_out(k);
end generate;             

valid_out_p : process(clk)
begin
    if rising_edge(clk) then
        reg(0) <= valid_in;
    for i in 1 to reg'left loop
      reg(i) <= reg(i-1) ;
    end loop;
  end if;
end process;

valid_out <= reg(reg'left);

end Behavioral;
