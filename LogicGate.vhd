library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LogicGate is
    Port ( A : in  STD_LOGIC;
           B : in  STD_LOGIC;
	   C : in  STD_LOGIC;
           Z : out  STD_LOGIC);
end LogicGate;

architecture Behavioral of LogicGate is
begin
    --Y <= not (A and B);
	--y <= a xnor b;
 Z <= A nand (A and B) or (not C);
end Behavioral;

