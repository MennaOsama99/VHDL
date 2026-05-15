entity task2_tb is

end entity;

architecture sim of task2_tb is 
 begin

 process is
  begin
	report "start from here";

---- this is a loop statement in the process --
		loop
			report "hello Eng.Menna";
			exit;
			---wait for 10 ns;
		end loop;

	report "the end";
	wait;

 end process;
end architecture;
