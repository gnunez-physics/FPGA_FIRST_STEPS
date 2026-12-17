-- Respecto a la version anterior:
-- Ahora el reloj empieza el ciclo cuando el SW está en 1 y se apaga cuando el SW está en 0
-- Cambie limite a 25 millones para que el frecuencia sea un entero
-- Añadí SW a la lista de sensibilidad de Value_1_HZ, debo buscar porque se hace esto
-- Pasa que si no lo añado, se queda pegado en 1, como que la frecuencia no recorre la lista
-- Quizá no haga falta añadir frecuencia a Value_1_HZ eso lo tengo que ver
-- Además debo revisar el código binario que le inyecto al VECT
-- Creo que debería quitar la linea de when 0 => VECT <= "1000000"; ya que no quiero mostrar frecuencia cero aaaaaah no si quiero, por ejemplo cuadno tengo 10 debo mostrar el cero, no claro que me hace falta, 
-- pero lo que si debería hacer es apagar los demás leds del display de numeros porque hasta esta versión de código creo que muestra por ejemplo un 1 cuando pongo que limite vale 50000000 pero los demás están 
-- prendidos, eso lo tengo que ver y revisar bien, ya lo veré

-- Link donde use la referencia: https://blog.uelectronics.com/tarjetas-desarrollo/fpga/controla-un-display-de-7-segmentos-con-la-cyclone-iv/

-- Problemas que veo por ahora: si yo quiero 3 Hz debo poner un periodico 8333333,33333..... y por ahora en limite solo puedo poner naturales, debo ver eso luego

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

	LED <= registro when (SW = '1') else '0';
end rtl;
