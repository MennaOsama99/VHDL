library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity encod is
    port (
        input  : in  STD_LOGIC_VECTOR(6 downto 0); -- 7-bit input
        output : out STD_LOGIC_VECTOR(2 downto 0)  -- 3-bit output
    );
end encod;

architecture using_operators_only of encod is
begin
    process(input)
    begin
        output <= (others => '0'); -- Default to "000"
        
        -- Using OR operators to determine output based on priority
        output(2) <= input(4) or input(5) or input(6); -- MSB
        output(1) <= input(2) or input(3) or input(6) or input(5); -- Mid bit
        output(0) <= input(1) or input(3) or input(5) or input(7); -- LSB
    end process;
end using_operators_only;

