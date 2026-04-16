LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
-------------------------------------------------------
ENTITY C_counter IS
	--GENERIC (B_LENGTH : INTEGER := 4);          --si quieres un verdadero contador de n bits
	PORT                                          --tienes que modificar el eq_comp para que
	(                                             --sea de n bits tambien
		CLK   : IN  STD_LOGIC;
		RST   : IN  STD_LOGIC;
		MAX_C : IN  STD_LOGIC_VECTOR(3 DOWNTO 0); --(B_LENGTH - 1 DOWNTO 0);
		COUNT : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)  --(B_LENGTH - 1 DOWNTO 0)
	);
END ENTITY C_counter;
-------------------------------------------------------
ARCHITECTURE functional OF C_Counter IS
SIGNAL FR_C_SIG : STD_LOGIC_VECTOR(3 DOWNTO 0); --(B_LENGTH - 1 DOWNTO 0);    
SIGNAL MAX_S    : STD_LOGIC_VECTOR(3 DOWNTO 0); --(B_LENGTH - 1 DOWNTO 0);
SIGNAL OR_RST_C : STD_LOGIC;
SIGNAL RST_C    : STD_LOGIC;
SIGNAL ENA_DFF  : STD_LOGIC;
SIGNAL ENA_CDFF : STD_LOGIC;
BEGIN
	
	COUNT    <= FR_C_SIG     ;
	ENA_CDFF <= (NOT ENA_DFF);
	OR_RST_C <= RST OR RST_C ;

	CONTROL_ENA_DFF : ENTITY WORK.eq_comp
	PORT MAP
	(
		A    => MAX_C  ,
		B    => MAX_S  ,
		COMP => ENA_DFF
	);
	
	CONTROL_RST_COUNT : ENTITY WORK.eq_comp
	PORT MAP
	(
		A    => FR_C_SIG,
		B    => MAX_S   ,
		COMP => RST_C   
	);
	
	CDFF_LOOP : FOR j IN 0 TO 3 GENERATE
		C_DFF_CALL  : ENTITY WORK.MY_DFF
		PORT MAP
		(
			CLK => CLK     ,
			RST => RST     ,
			ENA => ENA_CDFF,
			D   => MAX_C(j),
			Q   => MAX_S(j)
		);
	END GENERATE;
	------------------------------------------------------------------
	FR_C_CALL : ENTITY WORK.FR_counter
	PORT MAP
	(
		CLK => CLK     ,
		RST => OR_RST_C,
		ENA => '1'     ,
		Q   => FR_C_SIG
	);
	
END ARCHITECTURE functional;



















