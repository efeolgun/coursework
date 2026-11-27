--------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity CB8CE_HXILINX_colour_gen is
port (
    CEO : out STD_LOGIC;
    Q   : out STD_LOGIC_VECTOR(7 downto 0);
    TC  : out STD_LOGIC;
    C   : in STD_LOGIC;
    CE  : in STD_LOGIC;
    CLR : in STD_LOGIC
    );
end CB8CE_HXILINX_colour_gen;

architecture Behavioral of CB8CE_HXILINX_colour_gen is

  signal COUNT : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
  constant TERMINAL_COUNT : STD_LOGIC_VECTOR(7 downto 0) := (others => '1');
  
begin

process(C, CLR)
begin
  if (CLR='1') then
    COUNT <= (others => '0');
  elsif (C'event and C = '1') then
    if (CE='1') then 
      COUNT <= COUNT+1;
    end if;
  end if;
end process;

TC  <= '1' when (COUNT = TERMINAL_COUNT) else '0';
CEO <= '1' when ((COUNT = TERMINAL_COUNT) and CE='1') else '0';
Q   <= COUNT;

end Behavioral;


library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;
library UNISIM;
use UNISIM.Vcomponents.ALL;

entity colour_gen is
   port ( CLK         : in    std_logic; 
          divided_CLK : in    std_logic; 
          porch_flag  : in    std_logic; 
          RST         : in    std_logic; 
          COLOUR      : out   std_logic_vector (7 downto 0));
end colour_gen;

architecture BEHAVIORAL of colour_gen is
   attribute HU_SET     : string ;
   attribute BOX_TYPE   : string ;
   signal XLXN_1      : std_logic;
   component CB8CE_HXILINX_colour_gen
      port ( C   : in    std_logic; 
             CE  : in    std_logic; 
             CLR : in    std_logic; 
             CEO : out   std_logic; 
             Q   : out   std_logic_vector (7 downto 0); 
             TC  : out   std_logic);
   end component;
   
   component AND2
      port ( I0 : in    std_logic; 
             I1 : in    std_logic; 
             O  : out   std_logic);
   end component;
   attribute BOX_TYPE of AND2 : component is "BLACK_BOX";
   
   attribute HU_SET of XLXI_1 : label is "XLXI_1_0";
begin
   XLXI_1 : CB8CE_HXILINX_colour_gen
      port map (C=>CLK,
                CE=>XLXN_1,
                CLR=>RST,
                CEO=>open,
                Q(7 downto 0)=>COLOUR(7 downto 0),
                TC=>open);
   
   XLXI_2 : AND2
      port map (I0=>porch_flag,
                I1=>divided_CLK,
                O=>XLXN_1);
   
end BEHAVIORAL;