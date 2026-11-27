----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    01:30:20 04/28/2024 
-- Design Name: 
-- Module Name:    debouncer_1input - Structural 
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

entity debouncer_1input is

	port( Clk : std_logic;
			BTN : in std_logic;
			debounced_out : out std_logic);
			
end debouncer_1input;

architecture Structural of debouncer_1input is

	component flip_flop port(
			D : in std_logic;
			Clk : in std_logic;
			Q : out std_logic);
	end component;
	component and4 port(
			input0, input1, input2,input3 : in std_logic;
			output : out std_logic);
	end component;
	signal first2second : std_logic;
	signal second2third : std_logic;
	signal third2fourth : std_logic;
	signal fourth2and : std_logic;
begin
	DFF1 : flip_flop port map (D => BTN,
										Clk => Clk,
										Q => first2second);
	DFF2 : flip_flop port map (D => first2second,
										Clk => Clk,
										Q => second2third);
	DFF3 : flip_flop port map (D => second2third,
										Clk => Clk,
										Q => third2fourth);	
	DFF4 : flip_flop port map (D => third2fourth,
										Clk => Clk,
										Q => fourth2and);	
	my_and : and4 port map ( input0 => first2second,
									 input1 => second2third,
									 input2 => third2fourth,
									 input3 => fourth2and,
									 output => debounced_out);

end Structural;

