library ieee;
use ieee.std.logic_1164.all;

entity logic_gates is
	port(
		a : in std_logic;
		b : in std_logic;
		f_not : out std_logic;
		f_and : out std_logic;
		f_or  : out std_logic
	);
end entity logic_gates;

architecture rtl of logic_gates is
begin
	f_not <=   not a;
	f_and <= a and b;
	f_or  <= a or  b;
end architecture rtl;
