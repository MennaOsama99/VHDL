library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decod is
    port (
        input  : in  STD_LOGIC_VECTOR(6 downto 0); -- 7-bit input
        output : out STD_LOGIC_VECTOR(2 downto 0)  -- 3-bit output
    );
end decod;

architecture using_when_else of decod is
begin
    output <= "110" when input(6) = '0' else
             "101" when input(5) = '1' else
             "100" when input(4) = '0' else
             "011" when input(3) = '0' else
             "010" when input(2) = '1' else
             "001" when input(1) = '1' else
             "000"; -- Default case for no active input
end using_when_else;

