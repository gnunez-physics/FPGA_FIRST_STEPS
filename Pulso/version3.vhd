-- Respecto a la version anterior:
-- Ahora el reloj emieza el ciclo cuando el SW está en 1 y se apaga cuando el SW está en 0

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version3 is
	port (
		CLK  : in  std_logic;
		SW   : in  std_logic;
		LED  : out std_logic);
end version3;

architecture rtl of version3 is

	constant limite : natural := 50000000;

	signal barrido  : natural range 0 to limite;

	signal registro : std_logic := '1';

begin
	P_1_HZ : process (CLK) is
	begin
		if rising_edge(CLK) then
			if SW = '1' then
				if barrido = limite - 1 then
					registro <= not registro;
					barrido  <= 0;
				else
					barrido <= barrido + 1;
				end if;
			else
				barrido  <= 0;   -- Barrido va con el cero sin comillas porque en architecture ya defino barrido como natural
				registro <= '1'; -- En cambio registro es un bit lógico, osea tiene valores como '1', '0' o 'Z'
			end if; 
		end if;
	end process P_1_HZ;

	LED <= registro when (SW = '1') else '0';
end rtl;

-- Mientras SW no está en '1', barrido se mantiene en 0 y registro se fuerza a '1'
-- (no conserva el último estado previo; al activar SW = '1' parte en '1').
