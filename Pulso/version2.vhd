-- Respecto a la version anterior:
-- arregle los nombres para poder entender que hace las señales/variables

-- Problemas de este código:
-- Necesito un botón de reinicio de tal forma que el LED empiece a parpadear cuando el SW esté en 1
-- ya que por ahora el process funciona siempre, prenda o no el SW

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version1 is
	port (
		CLK  : in  std_logic;
		SW   : in  std_logic;
		LED  : out std_logic);
end version1;

architecture rtl of version1 is

	constant limite : natural := 50000000;

	signal barrido  : natural range 0 to limite;

	signal registro : std_logic := '0';

begin
	P_1_HZ : process (CLK) is
	begin
		if rising_edge(CLK) then
			if barrido = limite - 1 then
				registro <= not registro;
				barrido  <= 0;
			else
				barrido <= barrido + 1;
			end if; 
		end if;
	end process P_1_HZ;

	LED <= registro when (SW = '1') else '0';
end rtl;
