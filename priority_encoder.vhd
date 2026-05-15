library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity priority_encoder is
    Port (
        clk   : in  STD_LOGIC;                 -- Clock input
        reset : in  STD_LOGIC;                 -- Asynchronous reset
        input : in  STD_LOGIC_VECTOR (6 downto 0);  -- 7-bit input
        output: out STD_LOGIC_VECTOR (2 downto 0)   -- 3-bit output
    );
end priority_encoder;

architecture Behavioral of priority_encoder is
begin
    process(clk, reset)
    begin
        if reset = '1' then
            -- Reset the output to "000"
            output <= "000";
        elsif rising_edge(clk) then
            -- Sequential logic triggered by clock
            if input(6) = '1' then
                output <= "110";  -- Priority to bit 6
            elsif input(5) = '1' then
                output <= "101";  -- Priority to bit 5
            elsif input(4) = '1' then
                output <= "100";  -- Priority to bit 4
            elsif input(3) = '1' then
                output <= "011";  -- Priority to bit 3
            elsif input(2) = '1' then
                output <= "010";  -- Priority to bit 2
            elsif input(1) = '1' then
                output <= "001";  -- Priority to bit 1
            elsif input(0) = '1' then
                output <= "000";  -- Priority to bit 0
            else
                output <= "000";  -- No input is active
            end if;
        end if;
    end process;
end Behavioral;

