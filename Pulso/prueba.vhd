library ieee;
use ieee.std_logic_1164.all;

entity prueba is
	port(
		luz : out std_logic_vector(6 downto 0));
end prueba;

architecture rtl of prueba is
begin
	luz <= not "0000001";
end rtl;
