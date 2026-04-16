LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
----------------------------------------------------------
ENTITY MY_DFF IS
	PORT
	(
		CLK : IN  STD_LOGIC;
		RST : IN  STD_LOGIC;
		ENA : IN  STD_LOGIC;
		D   : IN  STD_LOGIC;
		Q   : OUT STD_LOGIC
	);
END ENTITY MY_DFF;
----------------------------------------------------------
ARCHITECTURE proc OF MY_DFF IS
BEGIN
	
	DFF_PROCESS : PROCESS(CLK, RST, D)
	BEGIN
		IF(RST = '1') THEN
			Q <= '0';
		ELSIF (rising_edge(CLK)) THEN
			IF(ENA = '1') THEN
				Q <= D;
			END IF;
		END IF;
	END PROCESS;
END ARCHITECTURE proc;
