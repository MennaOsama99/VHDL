
-- Library Declaration
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entity Declaration
entity AND_GATE is
    Port (
        A : in  STD_LOGIC;  -- Input A
        B : in  STD_LOGIC;  -- Input B
        Y : out STD_LOGIC   -- Output Y
    );
end AND_GATE;

-- Architecture Definition
architecture Behavioral of AND_GATE is
begin
    -- AND gate logic
    Y <= A and B;
end Behavioral;
