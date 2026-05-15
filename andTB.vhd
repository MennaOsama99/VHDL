-- Testbench for AND Gate
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AND_GATE_TB is
end AND_GATE_TB;

architecture Behavioral of AND_GATE_TB is
    -- Signal declarations
    signal A, B : STD_LOGIC;
    signal Y : STD_LOGIC;
begin
    -- Instantiate the AND Gate
    uut: entity work.AND_GATE
    port map (
        A => A,
        B => B,
        Y => Y
    );

    -- Stimulus Process
    stimulus: process
    begin
        -- Test Case 1: A = '0', B = '0'
        A <= '0'; B <= '0';
        wait for 100 ps;

        -- Test Case 2: A = '0', B = '1'
        A <= '0'; B <= '1';
        wait for 100 ps;

        -- Test Case 3: A = '1', B = '0'
        A <= '1'; B <= '0';
        wait for 100 ps;

        -- Test Case 4: A = '1', B = '1'
        A <= '1'; B <= '1';
        wait for 100 ps;

        -- End simulation
        wait;
    end process;
end Behavioral;
