library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity clkm is
    Port (
        clk_in  : in  STD_LOGIC;      -- Input clock
        reset   : in  STD_LOGIC;      -- Reset signal
        clk_out : out STD_LOGIC       -- Output clock (multiplied by n)
    );
end clkm;

architecture Behavioral of clkm is
    signal counter : integer := 0;
    signal clk_internal : STD_LOGIC := '0';
    constant n : integer := 4;  -- Multiplier factor
begin
    process(clk_in, reset)
    begin
        if reset = '1' then
            counter <= 0;
            clk_internal <= '0';
        elsif rising_edge(clk_in) then
            if counter = (n/2 - 1) then
                clk_internal <= not clk_internal;
                counter <= 0;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

    clk_out <= clk_internal;
end Behavioral;

