library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;
use ieee.math_real.all;

package node_pkg is

----------TO BE MODIFIED----------
--MULTIPLICATION QUANTIZATION PARAMETERS (shoukd be equal to fm output and weights)
constant frac_part : natural := 6;
constant int_part  : natural := 2;
constant FIELD     : natural := 8;

--FEATURE MAP QUANTIZATION 
--constant fm_input_frac      : natural := 9;
--constant fm_input_int       : natural := 3;
--constant fm_input_FIELD     : natural := 12;

--constant fm_output_frac      : natural := 10;
--constant fm_output_int       : natural := 2;
--constant fm_output_FIELD     : natural := 12;

--WEIGHT QUANTIZATION 
constant w_frac      : natural := 14;
constant w_int       : natural := 2;
constant w_FIELD     : natural := 16; --(to read from function, multiple of 4)

--TREE PARAMETERS 
constant N         : natural := 32;                      --number of input features
constant L         : natural := natural(log2(real(N)));  --number of layers
constant D0        : natural := 7;                       --input feature dimension
constant D_red     : natural := 3;                       --raw data dimension
constant X0        : natural := 10;                      --bond dimension
constant label_out : natural := 5;                       --output dimensions

--type of bond dimension scaling
type tree_type is (fixed,maximal,minimal);
constant dimensions : tree_type := minimal;

--NUMBER OF REGISTERS IN DSP
constant DSP_REG : natural := 1;

--INPUT SAMPLES PER AXI STREAM PACKET
constant packet_length : integer := 10;

--AXI_STREAM VECTOR
constant AXIS_WIDTH : natural := 256;
constant N_AXIS_WORDS : natural := 14;
constant SAMPLE_WIDTH : natural := 3584;

--AXI LITE PARAMETERS: re-generate IPs accordingly!
--constant n_reg_in_slave         : integer   := 512;
--constant C_AXI_reg_DATA_WIDTH	: integer	:= 32;
--constant C_AXI_reg_ADDR_WIDTH	: integer	:= 32;
--constant n_registers            : integer   := 1634;
--constant n_blocks               : integer   := 4;

--type blocks_type is array(0 to n_blocks-1) of integer;
--constant registers_per_block : blocks_type := (n_reg_in_slave,n_reg_in_slave,n_reg_in_slave,98);

----------TO BE MODIFIED----------

--array of bond dimensions per layer
type bond_dim_array is array(0 to L) of natural;
impure function fix_tree_params (D0,X0,label_out : natural; dimensions : tree_type) return bond_dim_array;
constant X_array : bond_dim_array := (7,10,10,10,10,5);--fix_tree_params(D0,X0,label_out,dimensions); 

--array of nodes per each layer
type nodes_array is array (0 to L) of natural;
impure function compute_nodes_per_layer (N,L : natural) return nodes_array;
constant NODES : nodes_array := compute_nodes_per_layer(N,L);

--AGGREGATES
type feature is array (D0-1 downto 0) of std_logic_vector(FIELD-1 downto 0);
type sample is array (natural range <>) of feature;

--WEIGHT FILES 
type layer_files is array(natural range <>) of string;

--VECTORS 
type generic_vector is array (natural range <>) of std_logic_vector(FIELD-1 downto 0);
type raw_feature_vector is array (D_red-1 downto 0) of std_logic_vector(FIELD-1 downto 0);
type raw_sample_vector is array (N-1 downto 0) of raw_feature_vector;
type mapped_feature_vector is array (D0-1 downto 0) of std_logic_vector(FIELD-1 downto 0);
type mapped_sample_vector is array (N-1 downto 0) of mapped_feature_vector;
type generic_weights_vector is array (natural range <>) of std_logic_vector(w_FIELD-1 downto 0);


--AXI_LITE VECTOR
--type single_slave is array(n_reg_in_slave-1 downto 0) of std_logic_vector(C_AXI_reg_DATA_WIDTH-1 downto 0);
--type axi_vector is array(n_blocks-1 downto 0) of single_slave;
--type weights_vector is array(n_registers-1 downto 0) of std_logic_vector(C_AXI_reg_DATA_WIDTH-1 downto 0);

--AXI SLICE TYPES
--type slice_addr is array(n_blocks-1 downto 0) of std_logic_vector(C_AXI_reg_ADDR_WIDTH-1 downto 0);
--type slice_prot is array(n_blocks-1 downto 0) of std_logic_vector(2 downto 0);
--type slice_valid_ready is array(n_blocks-1 downto 0) of std_logic;
--type slice_data is array(n_blocks-1 downto 0) of std_logic_vector(C_AXI_reg_DATA_WIDTH-1 downto 0);
--type slice_strobe is array(n_blocks-1 downto 0) of std_logic_vector(3 downto 0);
--type slice_resp is array(n_blocks-1 downto 0) of std_logic_vector(1 downto 0);


impure function init_ram_hex (X_in,X_out : natural; file_name : string) return generic_weights_vector;

end node_pkg;

package body node_pkg is

--FUNCTION To FIX TREE PARAMETERS
impure function fix_tree_params (D0,X0,label_out : natural; dimensions : tree_type) return bond_dim_array is
    variable bond_dimensions : bond_dim_array;
begin 

    bond_dimensions(0) := D0;
    case dimensions is
    
        when fixed => 
            for i in 1 to L-1 loop
                bond_dimensions(i) := X0;
            end loop;
          
        when maximal => 
            for i in 1 to L-1 loop 
                bond_dimensions(i) := D0**(2**i);
            end loop;
                
        when minimal =>
            for i in 1 to L-1 loop 
                bond_dimensions(i) := minimum(D0**(2**i),X0);
            end loop;
        
        when others =>
            for i in 1 to L-1 loop 
                bond_dimensions(i) := 0;
            end loop;
    end case;
    bond_dimensions(L) := label_out;
 return bond_dimensions;
 end function;
 
 --FUNCTION TO COMPUTE NUMBER OF NODES PER LAYER
 impure function compute_nodes_per_layer (N,L : natural) return nodes_array is 
    variable temp : natural := N;
    variable nodes : nodes_array;
 begin
    nodes(0) := N;
    for i in 1 to L loop
        temp := natural(temp/2);
        nodes(i) := temp;
    end loop;
    return nodes;
 end function;           
             
--IT ONLY READS VALUES that have a multiple of 4 b
impure function init_ram_hex(X_in,X_out : natural; file_name : string) return generic_weights_vector is

  file text_file : text open read_mode is file_name;
  variable text_line : line;
  variable depth : natural := natural(X_in*X_in*X_out);
  variable ram_content : generic_weights_vector(depth-1 downto 0);
  variable c : character;
  variable offset : integer;
  variable hex_val : std_logic_vector(3 downto 0);
  
begin
  for i in 0 to depth - 1 loop
    readline(text_file, text_line);
  
    offset := 0;
  
    while offset < ram_content(i)'high loop
      read(text_line, c);
  
      case c is
        when '0' => hex_val := "0000";
        when '1' => hex_val := "0001";
        when '2' => hex_val := "0010";
        when '3' => hex_val := "0011";
        when '4' => hex_val := "0100";
        when '5' => hex_val := "0101";
        when '6' => hex_val := "0110";
        when '7' => hex_val := "0111";
        when '8' => hex_val := "1000";
        when '9' => hex_val := "1001";
        when 'A' | 'a' => hex_val := "1010";
        when 'B' | 'b' => hex_val := "1011";
        when 'C' | 'c' => hex_val := "1100";
        when 'D' | 'd' => hex_val := "1101";
        when 'E' | 'e' => hex_val := "1110";
        when 'F' | 'f' => hex_val := "1111";
  
        when others =>
          hex_val := "XXXX";
          assert false report "Found non-hex character '" & c & "'";
      end case;
  
      ram_content(i)(ram_content(i)'high - offset downto ram_content(i)'high - offset - 3) := hex_val;
      offset := offset + 4;
  
    end loop;
  end loop;
  
  return ram_content;
end function;

end package body node_pkg;