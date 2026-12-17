-- Lo que busco hacer en este código:
-- Quiero hacer el divisor de frecuencia, primero creo que será simple osea, tipo yo tiro la frecuencia de 10 HZ y que me lo divida a 5 HZ, pasa que aún debo solucionar el "problema" de la versión 4 ya que el display
-- muestra numeros naturales entonces tengo que dividir de tal forma que muestre numeros naturales
-- Este código lo inicie en mi casa el 16 de diciembre, veré cuando lo termino

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version4 is
	port (
		CLK   : in  std_logic;
		SW    : in  std_logic;
		LED   : out std_logic;
		VECT  : out std_logic_vector(6 downto 0);
		DIGIT : out std_logic_vector(3 downto 0));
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
	end process;

	DIGIT <="1110";
	LED <= registro when (SW = '1') else '0';
end rtl;
