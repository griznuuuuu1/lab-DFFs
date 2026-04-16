LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
-------------------------------------------------------
ENTITY eq_comp IS
	PORT
	(
		A    : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		B    : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		COMP : OUT STD_LOGIC
	);
END ENTITY eq_comp;
-------------------------------------------------------
ARCHITECTURE gatelevel OF eq_comp IS
SIGNAL LAYER0 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL LAYER1 : STD_LOGIC_VECTOR(1 DOWNTO 0);
SIGNAL LAYER3 : STD_LOGIC                   ;
SIGNAL B_SUM  : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
	
	--CHAMBONADA_EXE : ENTITY WORK.bitn_fullAdder
	--GENERIC MAP
	--(
	--	B_LENGTH => 4
	--)
	--PORT MAP
	--(
	--	A    => B     ,
	--	B    => "0000",
	--	Cin  => '1'   ,
	--	Cout => OPEN  ,
	--	S    =>B_SUM  
	--);
	
	LAYER0_LOOP : FOR k IN 0 TO 3 GENERATE
	LAYER0(k) <= A(k) XNOR B(k); ------------------------TESTEO CHAMBONADA
	END GENERATE;
	
	LAYER1(0) <= LAYER0(0) AND LAYER0(1);
	LAYER1(1) <= LAYER0(2) AND LAYER0(3);
	
	LAYER3    <= LAYER1(0) AND LAYER1(1);
	COMP <= LAYER3;
END ARCHITECTURE gatelevel;
