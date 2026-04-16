LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
-------------------------------------------------------
ENTITY TB_C_counter IS
END ENTITY TB_C_counter;
-------------------------------------------------------
ARCHITECTURE testbench OF TB_C_counter IS
SIGNAL TB_CLK   : STD_LOGIC := '1'            ;
SIGNAL TB_RST   : STD_LOGIC := '1'            ;
SIGNAL TB_MAX_C : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL TB_COUNT : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
	
	DUT : ENTITY WORK.C_counter
	PORT MAP
	(
		CLK   => TB_CLK  ,
		RST   => TB_RST  ,
		MAX_C => TB_MAX_C,
		COUNT => TB_COUNT
	);
	
	TB_CLK   <= (NOT TB_CLK) AFTER 5 ns;
	TB_RST   <= '0'          AFTER 5 ns;
	TB_MAX_C <= "1111" AFTER    0 ns,
				"1110" AFTER  160 ns,
				"1101" AFTER  320 ns,
				"1100" AFTER  480 ns,
				"1011" AFTER  640 ns,
				"1010" AFTER  800 ns,
				"1001" AFTER  960 ns,
				"1000" AFTER 1120 ns,
				"0111" AFTER 1280 ns,
				"0110" AFTER 1440 ns,
				"0101" AFTER 1600 ns,
				"0100" AFTER 1760 ns,
				"0011" AFTER 1920 ns,
				"0010" AFTER 2080 ns,
				"0001" AFTER 2240 ns,
				"0000" AFTER 2400 ns;
END ARCHITECTURE testbench;
