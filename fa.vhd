-- Library Declaration
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entity Declaration for Full Adder
entity fa is
    Port (
        A    : in  STD_LOGIC_VECTOR(0 downto 0);  -- 1-bit input A
        B    : in  STD_LOGIC_VECTOR(0 downto 0);  -- 1-bit input B
        Cin  : in  STD_LOGIC_VECTOR(0 downto 0);  -- 1-bit Carry In
        S    : out STD_LOGIC_VECTOR(0 downto 0);  -- 1-bit Sum output
        Cout : out STD_LOGIC_VECTOR(0 downto 0)   -- 1-bit Carry Out output
    );
end fa;

-- Architecture Definition
architecture Behavioral of fa is
begin
    -- Full Adder Logic
    process(A, B, Cin)
    begin
        -- Calculate Sum (S) and Carry Out (Cout)
        S(0) <= A(0) xor B(0) xor Cin(0);  -- Sum = A XOR B XOR Cin
        Cout(0) <= (A(0) and B(0)) or (Cin(0) and (A(0) xor B(0)));  -- Cout = AB + Cin(A XOR B)
    end process;
end Behavioral;
