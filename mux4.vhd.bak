library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4 is
    Port ( A : in  STD_LOGIC_VECTOR(3 downto 0);
           S : in  STD_LOGIC_VECTOR(1 downto 0);
           Y : out  STD_LOGIC);
end mux4;

architecture Behavioral of mux4 is
begin
    process(A, S)
    begin
        case S is
            when "00" => Y <= A(0);
            when "01" => Y <= A(1);
            when "10" => Y <= A(2);
            when "11" => Y <= A(3);
            when others => Y <= 'X';
        end case;
    end process;
end Behavioral;