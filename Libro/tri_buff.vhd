library ieee;
use ieee.std_logic_1164.all;

entity tri_buff is
	port(
		a  : in std_logic;
		oe : in std_logic;
		b  : out std_logic
	);
end entity tri_buff;

architecture rtl of tri_buff is
begin
	b <= 'Z' when oe='1' else a;
end architecture rtl;
