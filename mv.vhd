library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mv is
    port (
        a : in  STD_LOGIC_VECTOR(7 downto 0); -- 8-bit input a
        b : in  STD_LOGIC_VECTOR(7 downto 0); -- 8-bit input b
        x : out STD_LOGIC_VECTOR(15 downto 0); -- 16-bit output x (a * b)
        y : out STD_LOGIC_VECTOR(7 downto 0)  -- 8-bit output y (a / 2)
    );
end mv;

architecture concurrent of mv is
begin
    -- Concurrent multiplication and division
    x <= std_logic_vector(signed(a) * signed(b)); -- Multiply inputs a and b
    y <= std_logic_vector(signed(a) / 2); -- Divide input a by 2
end concurrent;

