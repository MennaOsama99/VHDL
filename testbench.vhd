LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY LogicGate_tb IS
END LogicGate_tb;

ARCHITECTURE behavior OF LogicGate_tb IS 

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT LogicGate
    PORT(
         A : IN  std_logic;
         B : IN  std_logic;
         C : IN  std_logic;
         Z : OUT std_logic
        );
    END COMPONENT;
   
   -- Signals to connect to the UUT
   SIGNAL A : std_logic := '0';
   SIGNAL B : std_logic := '0';
   SIGNAL C : std_logic := '0';
   SIGNAL Z : std_logic;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
   uut: LogicGate PORT MAP (
          A => A,
          B => B,
          C => C,
          Z => Z
        );

   -- Test stimulus process
   stim_proc: PROCESS
   BEGIN		
      -- Test case 1: A = 0, B = 0, C = 0
      A <= '0';
      B <= '0';
      C <= '0';
      WAIT FOR 10 ns;
      
      -- Test case 2: A = 0, B = 0, C = 1
      A <= '0';
      B <= '0';
      C <= '1';
      WAIT FOR 10 ns;
      
      -- Test case 3: A = 0, B = 1, C = 0
      A <= '0';
      B <= '1';
      C <= '0';
      WAIT FOR 10 ns;
      
      -- Test case 4: A = 0, B = 1, C = 1
      A <= '0';
      B <= '1';
      C <= '1';
      WAIT FOR 10 ns;
      
      -- Test case 5: A = 1, B = 0, C = 0
      A <= '1';
      B <= '0';
      C <= '0';
      WAIT FOR 10 ns;
      
      -- Test case 6: A = 1, B = 0, C = 1
      A <= '1';
      B <= '0';
      C <= '1';
      WAIT FOR 10 ns;
      
      -- Test case 7: A = 1, B = 1, C = 0
      A <= '1';
      B <= '1';
      C <= '0';
      WAIT FOR 10 ns;
      
      -- Test case 8: A = 1, B = 1, C = 1
      A <= '1';
      B <= '1';
      C <= '1';
      WAIT FOR 10 ns;
      
      -- Stop simulation
      WAIT;
   END PROCESS;

END;
       --wait for 10 ns;
        
   -- z=((A and B) or (not c)) nand  a;
       