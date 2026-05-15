library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity s7 is
    Port (
        clk     : in  STD_LOGIC;              -- Clock signal
        reset   : in  STD_LOGIC;              -- Asynchronous reset
        ssd1    : out STD_LOGIC_VECTOR(6 downto 0); -- SSD output for tens
        ssd0    : out STD_LOGIC_VECTOR(6 downto 0)  -- SSD output for units
    );
end s7;

architecture behavioral of s7 is
    signal count_tens : STD_LOGIC_VECTOR(3 downto 0) := "0000"; -- Tens digit (BCD)
    signal count_units : STD_LOGIC_VECTOR(3 downto 0) := "0000"; -- Units digit (BCD)

begin
    process(clk, reset)
    begin
        if reset = '1' then
            count_tens <= "0000";
            count_units <= "0000";
        elsif rising_edge(clk) then
            if count_units = "1001" then  -- If units digit is 9
                count_units <= "0000";
                if count_tens = "1001" then  -- If tens digit is also 9
                    count_tens <= "0000";    -- Reset to 00
                else
                    count_tens <= count_tens + 1;
                end if;
            else
                count_units <= count_units + 1;
            end if;
        end if;
    end process;

    -- SSD output using CASE statement for tens
    process(count_tens)
    begin
        case count_tens is
            when "0000" => ssd1 <= "1000000"; -- 0
            when "0001" => ssd1 <= "1111001"; -- 1
            when "0010" => ssd1 <= "0100100"; -- 2
            when "0011" => ssd1 <= "0110000"; -- 3
            when "0100" => ssd1 <= "0011001"; -- 4
            when "0101" => ssd1 <= "0010010"; -- 5
            when "0110" => ssd1 <= "0000010"; -- 6
            when "0111" => ssd1 <= "1111000"; -- 7
            when "1000" => ssd1 <= "0000000"; -- 8
            when "1001" => ssd1 <= "0010000"; -- 9
            when others => ssd1 <= "1111111"; -- Default (off)
        end case;
    end process;

    -- SSD output using CASE statement for units
    process(count_units)
    begin
        case count_units is
            when "0000" => ssd0 <= "1000000"; -- 0
            when "0001" => ssd0 <= "1111001"; -- 1
            when "0010" => ssd0 <= "0100100"; -- 2
            when "0011" => ssd0 <= "0110000"; -- 3
            when "0100" => ssd0 <= "0011001"; -- 4
            when "0101" => ssd0 <= "0010010"; -- 5
            when "0110" => ssd0 <= "0000010"; -- 6
            when "0111" => ssd0 <= "1111000"; -- 7
            when "1000" => ssd0 <= "0000000"; -- 8
            when "1001" => ssd0 <= "0010000"; -- 9
            when others => ssd0 <= "1111111"; -- Default (off)
        end case;
    end process;

end behavioral;

