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
        --use IEEE.std_logic_unsigned.all;
        use IEEE.math_real.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
entity conditional_three_adder is

PORT ( number_check : in std_logic_vector (3 downto 0);
		number_result : out std_logic_vector (3 downto 0));
		
end conditional_three_adder;

architecture dataflow of conditional_three_adder is

begin

WITH number_check SELECT
number_result <= number_check AFTER 2 NS WHEN "0000" | "0001" | "000Z" | "0010" | "00Z0" |
 "0011" | "001Z" | "00Z1" | "00ZZ" | "0100" | "0Z00", 
					 number_check + "0011" AFTER 2 NS WHEN OTHERS;
					 
end dataflow;


        library IEEE;
        use IEEE.std_logic_1164.all;
        use IEEE.numeric_std.all;
        --use IEEE.std_logic_unsigned.all;
        use IEEE.math_real.all;

entity binary_to_7seg is

PORT (fp_BIN: in std_logic_vector(11 downto 0);
		dig3: out std_logic_vector(7 downto 0);
		dig2: out std_logic_vector(7 downto 0);
		dig1: out std_logic_vector(7 downto 0);
		dig0: out std_logic_vector(7 downto 0));

end binary_to_7seg;

architecture Behavioral of binary_to_7seg is

COMPONENT dd PORT ( number_check : in std_logic_vector (3 downto 0);
		number_result : out std_logic_vector (3 downto 0));
END COMPONENT;

FOR ALL dd USE ENTITY conditional_three_adder(dataflow);
		
SIGNAL a, b, c, d, e, f, g, h, i, j, k, l: std_logic_vector (3 downto 0);
SIGNAL bcd: std_logic_vector (15 downto 0);

begin

bcd(0) <= fp_BIN(0)

dd_1: dd PORT MAP (fp_BIN(11 downto 8), a);
dd_2: dd PORT MAP (a(2)&a(1)&a(0)&fp_BIN(7), b);




end Behavioral;
--SIGNAL my_int, thousands_dig, hundreds_dig, tens_dig, ones_dig: integer;
--
--begin
--my_int <= 0;
--my_int <= to_integer(unsigned(fp_BIN));
--thousands_dig <= my_int/1000;
--hundreds_dig <= (my_int rem 1000)/100;
--tens_dig <= (my_int rem 100)/10;
--ones_dig <= my_int rem 10;
--
--WITH thousands_dig SELECT
--	dig3 <= "11000000" when 0,
--"11111001" when 1,
--"10100100" when 2,
--"10110000" when 3,
--"10011001" when 4,
--"10010010" when 5,
--"10000010" when 6,
--"11111000" when 7,
--"10000000" when 8,
--"10010000" when 9,
--"11111111" when others;
--
--WITH hundreds_dig SELECT
--	dig2 <= "11000000" when 0,
--"11111001" when 1,
--"10100100" when 2,
--"10110000" when 3,
--"10011001" when 4,
--"10010010" when 5,
--"10000010" when 6,
--"11111000" when 7,
--"10000000" when 8,
--"10010000" when 9,
--"11111111" when others;
--
--WITH tens_dig SELECT
--	dig1 <= "11000000" when 0,
--"11111001" when 1,
--"10100100" when 2,
--"10110000" when 3,
--"10011001" when 4,
--"10010010" when 5,
--"10000010" when 6,
--"11111000" when 7,
--"10000000" when 8,
--"10010000" when 9,
--"11111111" when others;
--
--WITH ones_dig SELECT
--	dig0 <= "11000000" when 0,
--"11111001" when 1,
--"10100100" when 2,
--"10110000" when 3,
--"10011001" when 4,
--"10010010" when 5,
--"10000010" when 6,
--"11111000" when 7,
--"10000000" when 8,
--"10010000" when 9,
--"11111111" when others;

--end Behavioral;

