LIBRARY ieee ;
USE ieee.std_logic_1164.all ;
USE ieee.std_logic_signed.all ;
USE ieee.std_logic_arith.all ;


entity sync_generator is
	Port (
        slowed_CLK : in STD_LOGIC;
		  RST : in STD_LOGIC;
        CLK : in STD_LOGIC;
        V_sync : out STD_LOGIC;
        H_sync : out STD_LOGIC;
		  porch_flag : out STD_LOGIC);
end sync_generator;

architecture Behavioral of sync_generator is
    signal H_counter: integer range 0 to 800 := 0;
    signal V_counter: integer range 0 to 521 := 0;
begin
    process(CLK,RST, slowed_CLK)
    begin
        if (RST = '1') then
            V_counter <= 0;
            H_counter <= 0;
            V_sync <= '0';
            H_sync <= '0';
        elsif rising_edge(CLK) and rising_edge(slowed_clk) then
                H_counter <= H_counter + 1;
                if (H_counter = 800) then
                    H_counter <= 0;
                    V_counter <= V_counter +1;
                end if;
                if (V_counter = 521) then
                    V_counter <= 0;
                end if;
                if (H_counter < 97) then
                    H_sync <= '0';
                else
                    H_sync <= '1';
                end if;

                if (V_counter < 3) then
                    V_sync <= '0';
                else
                    V_sync <= '1';
                end if;
					 
                if (H_counter > 144 and H_counter < 784) then
                    porch_flag <= '1';
                else
                    porch_flag <= '0';
                end if;
        end if;
    end process;
end Behavioral;