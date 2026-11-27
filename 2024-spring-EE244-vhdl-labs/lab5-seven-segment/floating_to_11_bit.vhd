----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    19:26:51 04/18/2024 
-- Design Name: 
-- Module Name:    floating_to_11_bit - Behavioral 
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
--use IEEE.std_logic_textio.all;
--use IEEE.std_logic_arith.all;
use IEEE.numeric_std.all;
use IEEE.std_logic_unsigned.all;
--use IEEE.math_real.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity floating_to_11_bit is

PORT ( FP: in std_logic_vector(6 downto 0);
			fp_BIN: out std_logic_vector (11 downto 0));
end floating_to_11_bit;

architecture Behavioral of floating_to_11_bit is

SIGNAL E: std_logic_vector(2 downto 0);
SIGNAL M: std_logic_vector(3 downto 0);
SIGNAL exp: std_logic_vector (7 downto 0);

begin

E <= FP(6 downto 4);
M <= FP(3 downto 0);

WITH E SELECT
exp <=  "00000001" AFTER 2 NS WHEN "000",
		"00000010" AFTER 2 NS WHEN "00Z" | "001",
		"00000100" AFTER 2 NS WHEN "0Z0" | "010",
		"00001000" AFTER 2 NS WHEN "0ZZ" | "0Z1" | "01Z" | "011",
		"00010000" AFTER 2 NS WHEN "100" | "Z00",
		"00100000" AFTER 2 NS WHEN "Z0Z" | "Z01" | "10Z" | "101",
		"01000000" AFTER 2 NS WHEN "ZZ0" | "Z10" | "1Z0" | "110",
		"10000000" AFTER 2 NS WHEN "ZZZ" | "ZZ1" | "Z1Z" | "Z11" |
		"1ZZ" | "1Z1" | "11Z" | "111",
		"XXXXXXXX" WHEN OTHERS;
		
fp_BIN <= M * exp;

end Behavioral;

