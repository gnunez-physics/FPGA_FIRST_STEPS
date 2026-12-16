library ieee;
use ieee.std_logic_1164.all;

entity mux4a1 is 
	port(
		a0 : in std_logic;
		a1 : in std_logic;
		a2 : in std_logic;
		a3 : in std_logic;
		s  : in std_logic_vector(1 downto 0);
		b  : out std_logic
	);
end entity mux4a1;

architecture rtl mux4a1 is
begin
	with s select
		b <= a0 when "00",
		     a1 when "01",
		     a2 when "10",
		     a3 when others;
end architecture rtl;
