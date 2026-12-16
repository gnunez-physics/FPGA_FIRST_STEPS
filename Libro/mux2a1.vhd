library ieee;
use ieee.std_logic_1164.all;

entity mux2a1 is
	por(
		a0 : in std_logic;
		a1 : in std_logic;
		s  : in std_logic;
		b  : out std_logic
	);
end entity mux2a1;

architecture rtl of mux2a1 is
begin
	b <= a0 when a='0' else a1;
end architecture rtl;
