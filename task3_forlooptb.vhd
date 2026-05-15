entity task3_forlooptb is

end entity;

architecture sim of task3_forlooptb is 
 begin

 process is
  begin

---- this is for loop statement --
	for i in 0 to 10 loop
			
	report "i=" & integer'image(i);

	end loop;
	
	wait;

 end process;
end architecture;
