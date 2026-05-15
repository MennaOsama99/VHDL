
-- Library Declaration
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entity Declaration
entity muxtop is
    Port (
        a   : in  STD_LOGIC;   -- Input A
        b   : in  STD_LOGIC;   -- Input B
        sel : in  STD_LOGIC_VECTOR(1 downto 0);  -- 2-bit Select input
        c   : out STD_LOGIC    -- Output C
    );
end muxtop;

-- Architecture Definition
architecture Behavioral of muxtop is
begin
    process(a, b, sel)
    begin
        case sel is
            when "00" =>
                c <= '0';  -- Output 0 when sel = "00"
            when "01" =>
                c <= a;    -- Output A when sel = "01"
            when "10" =>
                c <= b;    -- Output B when sel = "10"
            when "11" =>
                c <= 'Z';  -- High impedance when sel = "11"
            when others =>
                c <= '0';  -- Default case (if needed)
        end case;
    end process;
end Behavioral;
