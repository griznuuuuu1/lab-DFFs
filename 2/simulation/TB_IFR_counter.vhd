LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
----------------------------------------------------
ENTITY TB_IFR_counter IS
END ENTITY TB_IFR_counter;
----------------------------------------------------
ARCHITECTURE testbench OF TB_IFR_counter IS
SIGNAL TB_CLK : STD_LOGIC := '1'            ;
SIGNAL TB_RST : STD_LOGIC := '1'            ;
SIGNAL TB_ENA : STD_LOGIC := '1'            ;
SIGNAL TB_Q   : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
	
	DUT : ENTITY WORK.IFR_counter
	PORT MAP
	(
		CLK => TB_CLK,
		RST => TB_RST,
		ENA => TB_ENA,
		Q   => TB_Q  
	);
	
	TB_RST <= '0'          AFTER 10 ns;
	TB_CLK <= (NOT TB_CLK) AFTER 10 ns;
	
END ARCHITECTURE testbench;
