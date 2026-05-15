-- Priority Encoder using IF
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity encoder is
    Port (
        input  : in  STD_LOGIC_VECTOR(6 downto 0); -- 7 inputs
        output : out STD_LOGIC_VECTOR(2 downto 0)  -- 3-bit binary output
    );
end encoder;

architecture Behavioral of encoder is
begin
    process(input)
    begin
 
        if input = "0000000" then
            output <= "000"; -- No active inputs
        elsif input(6) = '1' then
            output <= "110"; -- Highest priority: input(6)
        elsif input(5) = '1' then
            output <= "101";
        elsif input(4) = '1' then
            output <= "100";
         elsif input(3) = '1' then
            output <= "011";
        elsif input(2) = '1' then
            output <= "010";
        elsif input(1) = '1' then
            output <= "001";
        else
            output <= "000"; -- Default case
        end if;
    end process;
end Behavioral;

