library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binary_to_gray is
    generic (n : integer := 4);  -- Generic n-bit width
    port (
        binary_in : in  STD_LOGIC_VECTOR(n-1 downto 0); -- Binary input
        gray_out  : out STD_LOGIC_VECTOR(n-1 downto 0)  -- Gray code output
    );
end binary_to_gray;

architecture xor_based of binary_to_gray is
begin
    -- MSB of Gray code is the same as the MSB of binary input
    gray_out(n-1) <= binary_in(n-1);

    -- Generate each subsequent Gray code bit using XOR
    gen_gray: for i in 0 to n-2 generate
        gray_out(i) <= binary_in(i+1) xor binary_in(i);
    end generate;
end xor_based;
-- b n-1 = g n-1 for msb  others g = b1  xor b1+1
