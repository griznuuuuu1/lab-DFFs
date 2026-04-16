LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
------------------------------------------------
ENTITY IFR_counter IS
	PORT
	(
		CLK : IN  STD_LOGIC                   ;
		RST : IN  STD_LOGIC                   ;
		ENA : IN  STD_LOGIC                   ;
		Q   : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END ENTITY IFR_counter;
------------------------------------------------
ARCHITECTURE gatelevel OF IFR_counter IS
SIGNAL Ds   : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Qs   : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL ENA0 : STD_LOGIC                   ;
SIGNAL ENA1 : STD_LOGIC                   ;
SIGNAL ENA2 : STD_LOGIC                   ;
SIGNAL ENA3 : STD_LOGIC                   ;
BEGIN
	
	ENA0 <= ENA;
	ENA1 <= NOT Qs(0);
	ENA2 <= (NOT Qs(1)) AND (NOT Qs(0));
	ENA3 <= (NOT Qs(2)) AND (NOT Qs(1)) AND (NOT Qs(0));
	
	Q <= Qs;
	
	CALL_LOOP : FOR i IN 0 TO (3) GENERATE
		
		Ds(i) <= NOT Qs(i);
		
	END GENERATE;
	
	BIT0 : ENTITY WORK.MY_DFF
	PORT MAP
	(
		CLK => CLK  ,
		RST => RST  ,
		ENA => ENA0 ,
		D   => Ds(0),
		Q   => Qs(0)
	);
	BIT1 : ENTITY WORK.MY_DFF
	PORT MAP
	(
		CLK => CLK  ,
		RST => RST  ,
		ENA => ENA1 ,
		D   => Ds(1),
		Q   => Qs(1)
	);
	BIT2 : ENTITY WORK.MY_DFF
	PORT MAP
	(
		CLK => CLK  ,
		RST => RST  ,
		ENA => ENA2 ,
		D   => Ds(2),
		Q   => Qs(2)
	);
	BIT3 : ENTITY WORK.MY_DFF
	PORT MAP
	(
		CLK => CLK  ,
		RST => RST  ,
		ENA => ENA3 ,
		D   => Ds(3),
		Q   => Qs(3)
	);
	
END ARCHITECTURE gatelevel;
