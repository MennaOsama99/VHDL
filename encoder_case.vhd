library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity encoder_case is
    Port (
        input  : in  STD_LOGIC_VECTOR(6 downto 0); -- 7 inputs
        output : out STD_LOGIC_VECTOR(2 downto 0)  -- 3-bit binary output
    );
end encoder_case;

architecture Behavioral of encoder_case is
begin
    process(input)
    begin
        case input is
            when "0000000" => output <= "000"; -- No active inputs
            when "1XXXXXX" => output <= "110"; -- Highest priority: input(6)
            when "01XXXXX" => output <= "101";
            when "001XXXX" => output <= "100";
            when "0001XXX" => output <= "011";
            when "00001XX" => output <= "010";
            when "000001X" => output <= "001";
            when others    => output <= "000"; -- Default case
        end case;
    end process;
end Behavioral;

