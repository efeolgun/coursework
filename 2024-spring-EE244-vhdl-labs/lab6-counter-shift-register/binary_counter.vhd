----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    18:05:03 04/28/2024 
-- Design Name: 
-- Module Name:    binary_counter - Behavioral 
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
USE ieee.std_logic_1164.all;
USE ieee.std_logic_arith.all;
USE ieee.std_logic_unsigned.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity binary_counter is
		port( switches : in std_logic_vector (7 downto 0);
				binary_out : out std_logic_vector (7 downto 0);
				enable_parallel_load : in std_logic;
				enable_up_count : in std_logic;
				enable_down_count : in std_logic;
				Clk : in std_logic);
end binary_counter;

architecture Behavioral of binary_counter is
signal count : std_logic_vector (7 downto 0) := "00000000";
signal previous_up : std_logic := '0';
signal previous_down: std_logic := '0';

begin
    updowncounter : process(Clk)
    begin
        if rising_edge(Clk) then
            if enable_parallel_load = '1' then
                count <= switches;
				end if;
            if enable_up_count = '1' and previous_up = '0' then
                count <= count + 1;
					 previous_up <= '1';
				end if;
            if enable_up_count = '0' then
					 previous_up <= '0';
				end if;
            if enable_down_count = '1' and previous_down = '0' then
                count <= count - 1;	
					 previous_down <= '1';
				end if;
				if enable_down_count = '0' then
					previous_down <= '0';
            end if;
        end if;
    end process;
    
    binary_out <= count;
end Behavioral;
