-- Lo que añadí a este código respecto a las versiones anteriores:
-- con este código, si yo aprieto el KEY aumenta el número en el display en una unidad, pero estaria bueno tener que activar un switch
-- para activar que se vaya aumentando de 1 en 1 la frecuencia y otro switch para ir restando la frecuencia

-- Observación de este código: 
-- cuando yo aprieto el key en algun instante determinado a veces la luz que parpadea se apaga un instante para luego aumentar la frecuencia, no 
-- sé si me explique bien, pero: parece ser que depende de en que momento en que el flip flop esté justo cambiando de estado o no para ver que 
-- la transición de frecuencia del LED sea "suave" o tenga que "pensar" para actuar

-- Referencia de donde saque la idea: https://nandland.com/project-3-the-flip-flop-aka-register/

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version5 is
	port (
		CLK   : in  std_logic;
		SW    : in  std_logic;
		KEY   : in  std_logic;
		LEDG  : out  std_logic;
		LED   : out std_logic;
		VECT0  : out std_logic_vector(6 downto 0);
		VECT1  : out std_logic_vector(6 downto 0);
		VECT2  : out std_logic_vector(6 downto 0);
		VECT3  : out std_logic_vector(6 downto 0));
end version5;

architecture rtl of version5 is

	constant limite : natural := 25000000; -- constante como límite, con esto le digo a mi código: "debes contar hasta 25 millones de golpes 
					       -- para cambiar el estado del reloj"

	signal barrido  : natural range 0 to limite; -- es la variable que hace el barrido de las cuentas

	signal registro : std_logic := '1'; -- es el valor inicial que toma el estado al empezar la simulación  

	signal ecuacion : integer := (50000000) / (2 * limite); -- ecuación para calcular la frecuencia, para que aparezca en los display de 
								  -- números
	
	signal golpes : natural := 25000000;

	signal frecuencia : natural range 0 to 9 := 1;

	signal KEY_estado : std_logic := '1'; -- para guardar el estado del key

begin
	
	golpes <= (50000000) / (2 * frecuencia) when frecuencia > 0 else 25000000;
	
	P_1_HZ : process (CLK) is
	begin
		if rising_edge(CLK) then
			if SW = '1' then 
				if barrido = golpes - 1 then
					registro <= not registro;
					barrido  <= 0;
				else
					barrido <= barrido + 1;
				end if;
			else
				barrido  <= 0;
				registro <= '1'; 
			end if; 

		-- para cambiar la frecuencia del boton

		KEY_estado <= KEY;
			if KEY_estado = '1' and KEY = '0' then 
				if frecuencia < 9 then
					frecuencia <= frecuencia + 1; 
				else
					frecuencia <= 1;
				end if;
			end if;
		end if;
		

	end process P_1_HZ;

	Value_1_HZ : process (frecuencia, SW) is
	begin
		if SW = '1' then
			case frecuencia is
				when 0      => VECT0 <= "1000000";
				when 1      => VECT0 <= "1111001";
				when 2      => VECT0 <= "0100100";
				when 3      => VECT0 <= "0110000";
				when 4      => VECT0 <= "0011001";
				when 5      => VECT0 <= "0010010";
				when 6      => VECT0 <= "0000010";
				when 7      => VECT0 <= "1111000";
				when 8      => VECT0 <= "0000000";
				when 9      => VECT0 <= "0011000";
				when others => VECT0 <= "1111111";
			end case;
			VECT1 <= "1111111";
			VECT2 <= "1111111";
			VECT3 <= "1111111";
		else
			VECT0 <= "1111111";
			VECT1 <= "1111111";
			VECT2 <= "1111111";
			VECT3 <= "1111111";
		end if;
	end process;

	LED <= registro when (SW = '1') else '0';
	LEDG <= not KEY_estado;
	
end rtl;
