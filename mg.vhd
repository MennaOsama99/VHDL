library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
--use IEEE.STD_LOGIC_ARITH.ALL;
--use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity mg is
    generic (
        n : integer := 2;  -- Number of selection bits
        m : integer := 8   -- Number of bits per input
    );
    port (
        sel : in  STD_LOGIC_VECTOR(n-1 downto 0);  -- Select input
        x   : in  STD_LOGIC_VECTOR((2**n)*m-1 downto 0); -- Concatenated input vector
        y   : out STD_LOGIC_VECTOR(m-1 downto 0)   -- Output vector
    );
end mg;

architecture Behavioral of mg is
begin
    -- Correct multiplexing logic
    y <= x(to_integer(unsigned(sel)) * m + m - 1 downto to_integer(unsigned(sel)) * m);
end Behavioral;

