library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.node_pkg.all;

entity myip_v1_0 is
	generic (
		-- Users to add parameters here
		-- User parameters ends
		-- Do not modify the parameters beyond this line


		-- Parameters of Axi Slave Bus Interface AXI_reg
		C_AXI_reg_DATA_WIDTH	: integer	:= 32;
		C_AXI_reg_ADDR_WIDTH	: integer	:= 32
		
	);
	port (
		-- Users to add ports here
		weights_array : out single_slave;
		
		-- User ports ends
		-- Do not modify the ports beyond this line


		-- Ports of Axi Slave Bus Interface AXI_reg
		axi_reg_aclk	: in std_logic;
		axi_reg_aresetn	: in std_logic;
		axi_reg_awaddr	: in std_logic_vector(C_AXI_reg_ADDR_WIDTH-1 downto 0);
		axi_reg_awprot	: in std_logic_vector(2 downto 0);
		axi_reg_awvalid	: in std_logic;
		axi_reg_awready	: out std_logic;
		axi_reg_wdata	: in std_logic_vector(C_AXI_reg_DATA_WIDTH-1 downto 0);
		axi_reg_wstrb	: in std_logic_vector((C_AXI_reg_DATA_WIDTH/8)-1 downto 0);
		axi_reg_wvalid	: in std_logic;
		axi_reg_wready	: out std_logic;
		axi_reg_bresp	: out std_logic_vector(1 downto 0);
		axi_reg_bvalid	: out std_logic;
		axi_reg_bready	: in std_logic;
		axi_reg_araddr	: in std_logic_vector(C_AXI_reg_ADDR_WIDTH-1 downto 0);
		axi_reg_arprot	: in std_logic_vector(2 downto 0);
		axi_reg_arvalid	: in std_logic;
		axi_reg_arready	: out std_logic;
		axi_reg_rdata	: out std_logic_vector(C_AXI_reg_DATA_WIDTH-1 downto 0);
		axi_reg_rresp	: out std_logic_vector(1 downto 0);
		axi_reg_rvalid	: out std_logic;
		axi_reg_rready	: in std_logic
	);
end myip_v1_0;

architecture arch_imp of myip_v1_0 is

	-- component declaration
	component myip_v1_0_AXI_reg is
		generic (
		C_S_AXI_DATA_WIDTH	: integer	:= 32;
		C_S_AXI_ADDR_WIDTH	: integer	:= 32
		);
		port (
		weights_array : out single_slave;
		S_AXI_ACLK	: in std_logic;
		S_AXI_ARESETN	: in std_logic;
		S_AXI_AWADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_AWPROT	: in std_logic_vector(2 downto 0);
		S_AXI_AWVALID	: in std_logic;
		S_AXI_AWREADY	: out std_logic;
		S_AXI_WDATA	: in std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_WSTRB	: in std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
		S_AXI_WVALID	: in std_logic;
		S_AXI_WREADY	: out std_logic;
		S_AXI_BRESP	: out std_logic_vector(1 downto 0);
		S_AXI_BVALID	: out std_logic;
		S_AXI_BREADY	: in std_logic;
		S_AXI_ARADDR	: in std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
		S_AXI_ARPROT	: in std_logic_vector(2 downto 0);
		S_AXI_ARVALID	: in std_logic;
		S_AXI_ARREADY	: out std_logic;
		S_AXI_RDATA	: out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
		S_AXI_RRESP	: out std_logic_vector(1 downto 0);
		S_AXI_RVALID	: out std_logic;
		S_AXI_RREADY	: in std_logic
		
		);
	end component myip_v1_0_AXI_reg;

begin

-- Instantiation of Axi Bus Interface AXI_reg
myip_v1_0_AXI_reg_inst : myip_v1_0_AXI_reg
	generic map (
		C_S_AXI_DATA_WIDTH	=> C_AXI_reg_DATA_WIDTH,
		C_S_AXI_ADDR_WIDTH	=> C_AXI_reg_ADDR_WIDTH
	)
	port map (
       weights_array=>weights_array,
		S_AXI_ACLK	=> axi_reg_aclk,
		S_AXI_ARESETN	=> axi_reg_aresetn,
		S_AXI_AWADDR	=> axi_reg_awaddr,
		S_AXI_AWPROT	=> axi_reg_awprot,
		S_AXI_AWVALID	=> axi_reg_awvalid,
		S_AXI_AWREADY	=> axi_reg_awready,
		S_AXI_WDATA	=> axi_reg_wdata,
		S_AXI_WSTRB	=> axi_reg_wstrb,
		S_AXI_WVALID	=> axi_reg_wvalid,
		S_AXI_WREADY	=> axi_reg_wready,
		S_AXI_BRESP	=> axi_reg_bresp,
		S_AXI_BVALID	=> axi_reg_bvalid,
		S_AXI_BREADY	=> axi_reg_bready,
		S_AXI_ARADDR	=> axi_reg_araddr,
		S_AXI_ARPROT	=> axi_reg_arprot,
		S_AXI_ARVALID	=> axi_reg_arvalid,
		S_AXI_ARREADY	=> axi_reg_arready,
		S_AXI_RDATA	=> axi_reg_rdata,
		S_AXI_RRESP	=> axi_reg_rresp,
		S_AXI_RVALID	=> axi_reg_rvalid,
		S_AXI_RREADY	=> axi_reg_rready
	);

	-- Add user logic here

	-- User logic ends

end arch_imp;
