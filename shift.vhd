library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;               -- Needed for shifts
entity shift is
end shift;
 
architecture behave of shift is
  signal r_Shift1     : std_logic_vector(3 downto 0) := "1101";
  signal LOGIC_Unsigned_L : unsigned(3 downto 0)         := "1101";
  signal LOGIC_Unsigned_R : unsigned(3 downto 0)         := "1101";
  signal Ar_Signed_L   : signed(3 downto 0)           := "1101";
  signal Ar_Signed_R   : signed(3 downto 0)           := "1101";
   
begin
 
  process is
  begin
    -- Left Shift
    LOGIC_Unsigned_L <= shift_left(unsigned(r_Shift1), 1);
    Ar_Signed_L   <= shift_left(signed(r_Shift1), 1);
     
    -- Right Shift
   LOGIC_Unsigned_R <= shift_right(unsigned(r_Shift1), 1);
    Ar_Signed_R   <= shift_right(signed(r_Shift1), 1);
 
    wait for 100 ns;
  end process;
end architecture behave;
