library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ClkMultiplier is
    Port ( clk_in : in  STD_LOGIC;
           reset  : in  STD_LOGIC;
           clk_out : out  STD_LOGIC);
end ClkMultiplier;

architecture Behavioral of ClkMultiplier is
    signal counter : INTEGER := 0;
    signal clk_temp : STD_LOGIC := '0';
    constant N : INTEGER := 2; -- Multiplier value
begin
    process(clk_in, reset)
    begin
        if reset = '1' then
            counter <= 0;
            clk_temp <= '0';
        elsif rising_edge(clk_in) then
            if counter = (N/2) then
                clk_temp <= not clk_temp;
                counter <= 0;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
    clk_out <= clk_temp;
end Behavioral;
