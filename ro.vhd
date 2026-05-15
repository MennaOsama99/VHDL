library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;               -- Needed for shifts
entity ro is
end ro;
 
architecture behave of ro is
  signal r_Shift     : std_logic_vector(3 downto 0) := "1100";
 signal A_BUS, B_BUS, Z_BUS : bit_vector (3 downto 0) :="1100";

begin
 
  process is
  begin

 
Z_BUS <= A_BUS sll 1; -- At the end, the first value of the type is used for filling up
wait for 100 ps;
Z_BUS <= B_BUS sra 1;
wait for 100 ps;
Z_BUS <= A_BUS ror 1;
wait for 100 ps;
Z_BUS <= B_BUS rol 1;

 wait for 100 ns;
  end process;
end architecture behave;