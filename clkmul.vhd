library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clkmul is
    Port (
        clk_in   : in  std_logic;  -- Input clock signal
        reset    : in  std_logic;  -- Asynchronous reset
        clk_out  : out std_logic   -- Output clock signal (multiplied frequency)
    );
end clkmul;

architecture Behavioral of clkmul is
    signal counter  : integer range 0 to 1 := 0; -- Counter for clock multiplier (n=2)
    signal clk_tmp  : std_logic := '0';         -- Internal clock signal
begin

    process(clk_in, reset)
    begin
        if reset = '1' then
            counter <= 0;
            clk_tmp <= '0';
        elsif rising_edge(clk_in) then
            -- Increment the counter on every rising edge of clk_in
            counter <= counter + 1;

            -- Toggle the clock output when counter reaches 1
            if counter = 1 then
                     clk_tmp <= not clk_tmp;
                counter <= 0; -- Reset the counter
            end if;
        end if;
    end process;

    -- Assign the internal clock signal to the output
    clk_out <= clk_tmp;

end Behavioral;

