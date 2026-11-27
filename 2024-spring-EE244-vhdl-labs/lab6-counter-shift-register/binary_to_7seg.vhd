----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    20:50:21 04/18/2024 
-- Design Name: 
-- Module Name:    binary_to_7seg - Behavioral 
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
        use IEEE.std_logic_1164.all;
        use IEEE.numeric_std.all;
        use IEEE.std_logic_unsigned.all;
        use IEEE.math_real.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity binary_to_7seg is

PORT (count: in std_logic_vector(7 downto 0);
		dig1: out std_logic_vector(7 downto 0);
		dig0: out std_logic_vector(7 downto 0));

end binary_to_7seg;

architecture Behavioral of binary_to_7seg is

SIGNAL my_int, tens_dig, ones_dig: integer;

begin
my_int <= to_integer(unsigned(count));
tens_dig <= integer (my_int/10);
ones_dig <= integer (my_int - (tens_dig * 10));

WITH tens_dig SELECT
	dig1 <= "11000000" when 0,
		"11111001" when 1,
		"10100100" when 2,
		"10110000" when 3,
		"10011001" when 4,
		"10010010" when 5,
		"10000010" when 6,
		"11111000" when 7,
		"10000000" when 8,
		"10010000" when 9,
		"11111111" when others;

WITH ones_dig SELECT
	dig0 <= "11000000" when 0,
		"11111001" when 1,
		"10100100" when 2,
		"10110000" when 3,
		"10011001" when 4,
		"10010010" when 5,
		"10000010" when 6,
		"11111000" when 7,
		"10000000" when 8,
		"10010000" when 9,
		"11111111" when others;

end Behavioral;