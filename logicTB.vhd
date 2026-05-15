LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY LogicTB IS
END LogicTB;

ARCHITECTURE behavior OF LogicTB IS 

    -- Component Declaration for the Unit Under Test (UUT)
    COMPONENT LogicGate
    PORT(
         A : IN  std_logic;
         B : IN  std_logic;
         Y : OUT std_logic
        );
    END COMPONENT;
   
   -- Signals to connect to the UUT
   SIGNAL A : std_logic := '0';
   SIGNAL B : std_logic := '0';
   SIGNAL Y : std_logic;

BEGIN

    -- Instantiate the Unit Under Test (UUT)
   uut: LogicGate PORT MAP (
          A => A,
          B => B,
          Y => Y
        );

   -- Test stimulus process
   stim_proc: PROCESS
   BEGIN		
      -- Test case 1: A = 0, B = 0
      A <= '0';
      B <= '0';
      WAIT FOR 10 ns;
      
      -- Test case 2: A = 0, B = 1
      A <= '0';
      B <= '1';
      WAIT FOR 10 ns;
      
      -- Test case 3: A = 1, B = 0
      A <= '1';
      B <= '0';
      WAIT FOR 10 ns;
      
      -- Test case 4: A = 1, B = 1
      A <= '1';
      B <= '1';
      WAIT FOR 10 ns;
      
      -- Stop simulation
      WAIT;
   END PROCESS;

END;

