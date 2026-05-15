library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4x1_tb is
end mux4x1_tb;

architecture testbench of mux4x1_tb is
    signal A : STD_LOGIC_VECTOR(3 downto 0);
    signal S : STD_LOGIC_VECTOR(1 downto 0);
    signal Y : STD_LOGIC;

    component mux4 is
        Port ( A : in  STD_LOGIC_VECTOR(3 downto 0);
               S : in  STD_LOGIC_VECTOR(1 downto 0);
               Y : out  STD_LOGIC);
    end component;

begin
    UUT: mux4 Port Map ( A => A, S => S, Y => Y );

    stimulus: process
    begin
        -- Test case 1: S = 00
        A <= "0101";
        S <= "00";
        wait for 10 ns;

        -- Test case 2: S = 01
	--A <= "0010";
        S <= "01";
        wait for 10 ns;

        -- Test case 3: S = 10
	---A <= "0011";
        S <= "10";
        wait for 10 ns;

        -- Test case 4: S = 11
	--A <= "1111";
        S <= "11";
        wait for 10 ns;

        wait;
    end process;
end testbench;