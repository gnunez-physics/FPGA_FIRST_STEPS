library ieee;
use ieee.std_logic_1164.all;

entity ffd is 
	port(
		C : in std_logic;
		D : in std_logic;
		Q : out std_logic);
end;

architecture ffd of ffd is 
begin
	Q <= D when rising_edge(C);
end; 
