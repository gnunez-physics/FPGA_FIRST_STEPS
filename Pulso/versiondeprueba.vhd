-- Respecto a la version anterior:
-- En esta version probare lo siguiente: quiero que el display de botones vaya cambiando con el tiempo de 0 a 1, de momento el primer display

-- Link donde use la referencia:


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version4 is
	port (
		CLK   : in  std_logic;
		SW    : in  std_logic;
		LED   : out std_logic;
		VECT  : out std_logic_vector(6 downto 0));
end version4;

architecture rtl of version4 is

	constant limite : natural := 25000000;

	signal barrido  : natural range 0 to limite;

	signal registro : std_logic := '1';

	signal frecuencia : integer := (50000000) / (2 *limite);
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
				barrido  <= 0;   
				registro <= '1'; 
			end if; 
		end if;
	end process P_1_HZ;

	Value_1_HZ : process (frecuencia, SW) is
	begin
		if SW = '1' then
			case frecuencia is
				when 0 => VECT <= "1000000";
				when 1 => VECT <= "1111001";
				when 2 => VECT <= "0010001";
				when 3 => VECT <= "0011000";
				when 4 => VECT <= "0001101";
				when 5 => VECT <= "0001010";
				when 6 => VECT <= "0000010";
				when 7 => VECT <= "1111000";
				when 8 => VECT <= "0000000";
				when 9 => VECT <= "0011000";
				when others => VECT <= "1111111";
			end case;
		else
			VECT <= "0000000";
		end if;
	end process;

	VECT <= registro when (SW = '1') else '0';
	LED  <= SW; 
end rtl;
