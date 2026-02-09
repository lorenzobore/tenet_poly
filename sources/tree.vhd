library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;
use ieee.math_real.all;

use work.node_pkg.all;

entity tree is
    Port ( 
        clk         : in  std_logic;
        input       : in  mapped_sample_vector;         
        valid_in    : in  std_logic;
        --weights_array : in weights_vector;
        output      : out generic_vector(label_out-1 downto 0) := (others=>(others=>'0'));
        valid_out   : out std_logic := '0'
      );
end tree;

architecture Behavioral of tree is

    --DATA
    signal layer_4_input : generic_vector(N*D0-1 downto 0) := (others=>(others=>'0'));
    signal internal_4_reg : generic_vector(NODES(1)*X_array(1)-1 downto 0) := (others=>(others=>'0'));
    signal internal_reg_3 : generic_vector(NODES(1)*X_array(1)-1 downto 0) := (others=>(others=>'0'));
    signal internal_3_reg : generic_vector(NODES(2)*X_array(2)-1 downto 0) := (others=>(others=>'0'));
    signal internal_reg_2 : generic_vector(NODES(2)*X_array(2)-1 downto 0) := (others=>(others=>'0'));
    signal internal_2_reg : generic_vector(NODES(3)*X_array(3)-1 downto 0) := (others=>(others=>'0'));
    signal internal_reg_1 : generic_vector(NODES(3)*X_array(3)-1 downto 0) := (others=>(others=>'0'));
    signal internal_1_reg : generic_vector(NODES(4)*X_array(4)-1 downto 0) := (others=>(others=>'0'));
    signal internal_reg_0 : generic_vector(NODES(4)*X_array(4)-1 downto 0) := (others=>(others=>'0'));
    signal internal_0_reg : generic_vector(label_out-1 downto 0) := (others=>(others=>'0'));
    

    --VALIDATION
    --signal valid_array : std_logic_vector(L downto 0) := (others=>'0');
    signal valid_4 : std_logic := '0';
    signal valid_4_reg : std_logic := '0';
    signal valid_reg_3 : std_logic := '0';
    signal valid_3_reg : std_logic := '0';
    signal valid_reg_2 : std_logic := '0';
    signal valid_2_reg : std_logic := '0';
    signal valid_reg_1 : std_logic := '0';
    signal valid_1_reg : std_logic := '0';
    signal valid_reg_0 : std_logic := '0';
    signal valid_0_reg : std_logic := '0';
    
    
    constant project_folder : string := "/home/borella/fullTTN_registers/fullparallel_TTN/fullparallel_TTN.srcs/sources_1/imports/weights/";
    constant home_folder : string := "/home/borella/weights/";
    

    --WEIGHTS from files
    constant w_4_15 : string := home_folder & "L4.15.txt";
    constant w_4_14 : string := home_folder & "L4.14.txt";
    constant w_4_13 : string := home_folder & "L4.13.txt";
    constant w_4_12 : string := home_folder & "L4.12.txt";
    constant w_4_11 : string := home_folder & "L4.11.txt";
    constant w_4_10 : string := home_folder & "L4.10.txt";
    constant w_4_9 : string := home_folder & "L4.09.txt";
    constant w_4_8 : string := home_folder & "L4.08.txt";
    constant w_4_7 : string := home_folder & "L4.07.txt";
    constant w_4_6 : string := home_folder & "L4.06.txt";
    constant w_4_5 : string := home_folder & "L4.05.txt";
    constant w_4_4 : string := home_folder & "L4.04.txt";
    constant w_4_3 : string := home_folder & "L4.03.txt";
    constant w_4_2 : string := home_folder & "L4.02.txt";
    constant w_4_1 : string := home_folder & "L4.01.txt";
    constant w_4_0 : string := home_folder & "L4.00.txt";
    constant w_l4  : layer_files(NODES(1)-1 downto 0) := (15=>w_4_15, 14=>w_4_14, 13=>w_4_13, 12=>w_4_12, 
                                                          11=>w_4_11, 10=>w_4_10, 9=>w_4_9, 8=>w_4_8, 
                                                          7=>w_4_7, 6=>w_4_6, 5=>w_4_5, 4=>w_4_4, 
                                                          3=>w_4_3, 2=>w_4_2, 1=>w_4_1, 0=>w_4_0);
    
   
    constant w_3_7 : string := home_folder & "L3.7.txt";
    constant w_3_6 : string := home_folder & "L3.6.txt";
    constant w_3_5 : string := home_folder & "L3.5.txt";
    constant w_3_4 : string := home_folder & "L3.4.txt";
    constant w_3_3 : string := home_folder & "L3.3.txt";
    constant w_3_2 : string := home_folder & "L3.2.txt";
    constant w_3_1 : string := home_folder & "L3.1.txt";
    constant w_3_0 : string := home_folder & "L3.0.txt";
    constant w_l3  : layer_files(NODES(2)-1 downto 0) := (7=>w_3_7,6=>w_3_6,5=>w_3_5,4=>w_3_4,3=>w_3_3,2=>w_3_2,1=>w_3_1,0=>w_3_0);
    
    constant w_2_3 : string := home_folder & "L2.3.txt";
    constant w_2_2 : string := home_folder & "L2.2.txt";
    constant w_2_1 : string := home_folder & "L2.1.txt";
    constant w_2_0 : string := home_folder & "L2.0.txt";
    constant w_l2  : layer_files(NODES(3)-1 downto 0) := (3=>w_2_3,2=>w_2_2,1=>w_2_1,0=>w_2_0);
   
    constant w_1_1 : string := home_folder & "L1.1.txt";
    constant w_1_0 : string := home_folder & "L1.0.txt";
    constant w_l1  : layer_files(NODES(4)-1 downto 0) := (1=>w_1_1,0=>w_1_0);
    
    constant w_0_0 : string := home_folder & "L0.0.txt";
    constant w_l0  : layer_files(NODES(5)-1 downto 0) := (0=>w_0_0);
    
    --WEIGHTS FROM REG
    constant l4_w  : integer := NODES(1)*X_array(1)*X_array(0)**2;
    constant l3_w  : integer := NODES(2)*X_array(2)*X_array(1)**2;
    constant l2_w  : integer := NODES(3)*X_array(3)*X_array(2)**2;
    constant l1_w  : integer := NODES(4)*X_array(4)*X_array(3)**2;
    constant l0_w  : integer := NODES(5)*X_array(5)*X_array(4)**2;
    
    signal w4 : generic_vector(l4_w-1 downto 0) := (others=>(others=>'0'));
    signal w3 : generic_vector(l3_w-1 downto 0) := (others=>(others=>'0'));
    signal w2 : generic_vector(l2_w-1 downto 0) := (others=>(others=>'0'));
    signal w1 : generic_vector(l1_w-1 downto 0) := (others=>(others=>'0'));
    signal w0 : generic_vector(l0_w-1 downto 0) := (others=>(others=>'0'));
    
 
begin

input_flat_N : for i in 0 to N-1 generate
    input_flat_D : for j in 0 to D0-1 generate
        layer_4_input(D0*i+j)(FIELD-1 downto 0) <= input(i)(j);
    end generate;
end generate;


layer_4 : entity work.layer
    generic map(
        n_nodes => NODES(1),
        X_in => X_array(0),
        X_out => X_array(1),
        w_depth => l4_w,
        layer_w => w_l4
    )
    port map(
        --quantization=>quantization,
        clk => clk,
        --rst => rst,
        valid_in => valid_in,
        input => layer_4_input,
        --w => w3,
        valid_out => valid_4_reg,
        output => internal_4_reg);
        
FF_4_to_3 : process(clk) is
begin
    if rising_edge(clk)then
        valid_reg_3 <=valid_4_reg;
        internal_reg_3 <= internal_4_reg;
    end if;
end process;

layer_3 : entity work.layer
    generic map(
        n_nodes => NODES(2),
        X_in => X_array(1),
        X_out => X_array(2),
        w_depth => l3_w,
        layer_w => w_l3
    )
    port map(
        --quantization=>quantization,
        clk => clk,
        --rst => rst,
        valid_in => valid_reg_3,
        input => internal_reg_3,
        --w => w3,
        valid_out => valid_3_reg,
        output => internal_3_reg);
        
FF_3_to_2 : process(clk) is
begin
    if rising_edge(clk)then
        valid_reg_2 <=valid_3_reg;
        internal_reg_2 <= internal_3_reg;
    end if;
end process;


layer_2 : entity work.layer
    generic map(
        n_nodes => NODES(3),
        X_in => X_array(2),
        X_out => X_array(3),
        w_depth => l2_w,
        layer_w => w_l2
    )
    port map(
        --quantization=>quantization,
        clk => clk,
        --rst => rst,
        valid_in => valid_reg_2,
        input => internal_reg_2,
        --w => w3,
        valid_out => valid_2_reg,
        output => internal_2_reg);
        
FF_2_to_1 : process(clk) is
begin
    if rising_edge(clk)then
        valid_reg_1 <=valid_2_reg;
        internal_reg_1 <= internal_2_reg;
    end if;
end process;
        
layer_1 : entity work.layer
    generic map(
        n_nodes => NODES(4),
        X_in => X_array(3),
        X_out => X_array(4),
        w_depth => l1_w,
        layer_w => w_l1
        )
    port map(
        --quantization=>quantization,
        clk => clk,
        --rst => rst,
        valid_in => valid_reg_1,
        input => internal_reg_1,
        --w => w2,
        valid_out => valid_1_reg,
        output => internal_1_reg);
        
FF_1_to_0 : process(clk) is
begin
    if rising_edge(clk)then
        valid_reg_0 <=valid_1_reg;
        internal_reg_0 <= internal_1_reg;
    end if;
end process;
        

        
layer_0 : entity work.layer
    generic map(
        n_nodes => NODES(5),
        X_in => X_array(4),
        X_out => X_array(5),
        w_depth => l0_w,
        layer_w => w_l0
        )
    port map(
        --quantization=>quantization,
        clk => clk,
        --rst => rst,
        valid_in => valid_reg_0,
        input => internal_reg_0,
        --w => w1,
        valid_out => valid_0_reg,
        output => internal_0_reg);
        
        
FF_0_to_out : process(clk) is
begin
    if rising_edge(clk)then
        valid_out <=valid_0_reg;
        output <= internal_0_reg;
    end if;
end process;    
        
        
--layer_0 : entity work.layer
--generic map(
--    n_nodes => NODES(4),
--    X_in => X_array(3),
--    X_out => X_array(4),
--    w_depth => l0_w,
--    layer_w => w_l0
--    )
--port map(
--    --quantization=>quantization,
--    clk => clk,
--    --rst => rst,
--    valid_in => valid_reg_0,
--    input => internal_reg_0,
--    --w => w0,
--    valid_out => valid_0_reg,
--    output => internal_0_reg);

--FF_0_to_out : process(clk) is
--begin
--    if rising_edge(clk)then
--        valid_out <=valid_0_reg;
--        output <= internal_0_reg;
--    end if;
--end process;   

--layer_0 : entity work.layer
--generic map(
--    n_nodes => NODES(5),
--    X_in => X_array(4),
--    X_out => X_array(5),
--    w_depth => l0_w,
--    layer_w => w_l0
--    )
--port map(
--    --quantization=>quantization,
--    clk => clk,
--    --rst => rst,
--    valid_in => valid_reg_0,
--    input => internal_reg_0,
--    --w => w0,
--    valid_out => valid_0_reg,
--    output => internal_0_reg);
    
--FF_0_to_out : process(clk) is
--begin
--    if rising_edge(clk)then
--        valid_out <=valid_0_reg;
--        output <= internal_0_reg;
--    end if;
--end process; 

end Behavioral;

