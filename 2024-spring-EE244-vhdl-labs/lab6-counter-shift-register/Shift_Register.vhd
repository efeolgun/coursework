----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    01:05:57 04/27/2024 
-- Design Name: 
-- Module Name:    Shift_Register - Behavioral 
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

entity ShiftRegister is
    Port (
        CLK   : in  STD_LOGIC;       -- Clock input
        RESET : in  STD_LOGIC;       -- Reset input
        DIN   : in  STD_LOGIC;       -- Data input
        DOUT  : out STD_LOGIC_VECTOR(3 downto 0)  -- Data output
    );
end ShiftRegister;

architecture Behavioral of ShiftRegister is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');  -- Initialize register with zeros
begin
    process (CLK, RESET)
    begin
        if (RESET = '1') then        -- Synchronous reset
            reg <= (others => '0');  -- Reset the register to all zeros
        elsif (rising_edge(CLK)) then
            reg <= DIN & reg(3 downto 1);  -- Shift the register to the right, new data comes in from the left
        end if;
    end process;

    DOUT <= reg;  -- Output the contents of the register
end Behavioral;

