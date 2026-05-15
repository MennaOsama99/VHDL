library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_nand_gate is
end tb_nand_gate;

architecture testbench of tb_nand_gate is
    signal A : STD_LOGIC := '0';
    signal B : STD_LOGIC := '0';
    signal Y : STD_LOGIC;
    
    component nand_gate is
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               Y : out  STD_LOGIC);
    end component;
    
begin
    UUT: nand_gate Port Map ( A => A, B => B, Y => Y );
    
    stimulus: process
    begin
        -- Test case 1: A=0, B=0
        A <= '0';
        B <= '0';
        wait for 10 ns;
        
        -- Test case 2: A=0, B=1
        A <= '0';
        B <= '1';
        wait for 10 ns;
        
        -- Test case 3: A=1, B=0
        A <= '1';
        B <= '0';
        wait for 10 ns;
        
        -- Test case 4: A=1, B=1
        A <= '1';
        B <= '1';
        wait for 10 ns;
        
        wait;
    end process;
end testbench;