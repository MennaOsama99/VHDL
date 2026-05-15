entity task4_Whilelooptb is
end entity;

architecture sim of task4_Whilelooptb is 
 begin

 process is
--- declare variables here between process and its begin --

 variable i : integer := 0;
  begin

---- this is while loop statement --
	while i<10 loop
			
	report "i=" & integer'image(i);
	i:=i+2; 
	end loop;
	
	wait;

 end process;
end architecture;
