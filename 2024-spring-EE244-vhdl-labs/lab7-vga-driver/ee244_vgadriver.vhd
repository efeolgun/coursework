----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    00:19:27 05/06/2024 
-- Design Name: 
-- Module Name:    ee244_vgadriver - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ee244_vgadriver is
	port( board_clk : in std_logic;
			nreset : in std_logic := '0';
			vsync : out std_logic;
			hsync : out std_logic;
			red : out std_logic_vector (2 downto 0);
			green : out std_logic_vector (2 downto 0);
			blue : out std_logic_vector (1 downto 0));
end ee244_vgadriver;

architecture Behavioral of ee244_vgadriver is

component freq_divider is
   port ( CLK : in    std_logic; 
          RST : in    std_logic; 
          CEO : out   std_logic);
end component;

component colour_gen is
   port ( CLK         : in    std_logic; 
          divided_CLK : in    std_logic; 
          porch_flag  : in    std_logic; 
          RST         : in    std_logic; 
          COLOUR      : out   std_logic_vector (7 downto 0));
end component;

component sync_generator is
	Port (
        slowed_CLK : in STD_LOGIC;
		  RST : in STD_LOGIC;
        CLK : in STD_LOGIC;
        V_sync : out STD_LOGIC;
        H_sync : out STD_LOGIC;
		  porch_flag : out STD_LOGIC);
end component;

signal slowed_CLK : std_logic;
signal porch_flag1 : std_logic;
	

begin
	freq_divider1 : freq_divider port map( CLK => board_clk , RST => nreset , CEO => slowed_CLK );
	colour_generator : colour_gen port map ( porch_flag => porch_flag1, CLK => board_clk , divided_CLK => slowed_CLK , 
														  RST => nreset , COLOUR (7downto 5) => red, 
														  COLOUR(4 downto 2) =>green , COLOUR(1 downto 0) =>  blue);
	synchronize_generator : sync_generator port map (porch_flag => porch_flag1, slowed_CLK => slowed_CLK, RST => nreset , CLK => board_clk , V_sync => vsync ,  H_sync => hsync);
end Behavioral;

