----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    00:58:29 04/28/2024 
-- Design Name: 
-- Module Name:    debouncer - Structural 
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

entity debouncer is
	port( Clk : in std_logic;
			BTNL : in std_logic;
			BTNU : in std_logic;
			BTND : in std_logic;
			BTNLout : out std_logic;
			BTNUout : out std_logic;
			BTNDout : out std_logic);
end debouncer;

architecture Structural of debouncer is
	component debouncer_1input port
		(Clk : std_logic;
		 BTN : in std_logic;
  		 debounced_out : out std_logic);
	end component;
begin

		db1: debouncer_1input port map( BTN => BTNL,
												  Clk => Clk,
												  debounced_out => BTNLout);
		db2: debouncer_1input port map( BTN => BTNU,
												  Clk => Clk,
												  debounced_out => BTNUout);
		db3: debouncer_1input port map( BTN => BTND,
												  Clk => Clk,
												  debounced_out => BTNDout);												  

end Structural;

