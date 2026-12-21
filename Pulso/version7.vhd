-- Lo que hace este código:
-- Si tu aprietas el botón KEY0 aumenta la frecuencia en una unidad hasta llegar a 9, si aprieto el botón KEY1 baja la frecuencia en una unidad
-- Hasta llegar al 1 y se devuelve al 9
-- Además añadí when (SW0 = '1') else '0' para que LEDR1, LEDR2, LEDG0 y LEDG1 se prendan solo cuando SW0 esté prendido

-- Lo que debería hacer en el otro código:
-- Añadir que esto de aumentar o disminuir la frecuencia se active solo cuando pongo un switch en específico, por ejemplo prender el pulsador con 
-- SW0 pero cuando prendo SW1 sea para aumentar la frecuencia y SW2 para disminuir la frecuencia 

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version7 is
	port (
		CLK    : in  std_logic;
		SW0    : in  std_logic;
		SW1    : in  std_logic;
		SW2    : in  std_logic;
		KEY0   : in  std_logic;
		KEY1   : in  std_logic;
		LEDG0  : out std_logic;
		LEDG1  : out std_logic;
		LEDR0  : out std_logic;
		LEDR1  : out std_logic;
		LEDR2  : out std_logic;
		VECT0  : out std_logic_vector(6 downto 0);
		VECT1  : out std_logic_vector(6 downto 0);
		VECT2  : out std_logic_vector(6 downto 0);
		VECT3  : out std_logic_vector(6 downto 0));
end version7;

architecture rtl of version7 is

	constant limite : natural := 25000000; -- constante como límite, con esto le digo a mi código: "debes contar hasta 25 millones de golpes 
					       -- para cambiar el estado del reloj"

	signal barrido  : natural range 0 to limite; -- es la variable que hace el barrido de las cuentas

	signal registro : std_logic := '1'; -- es el valor inicial que toma el estado al empezar la simulación  

	signal ecuacion : integer := (50000000) / (2 * limite); -- ecuación para calcular la frecuencia, para que aparezca en los display de 
								  -- números
	
	signal golpes : natural := 25000000;

	signal frecuencia : natural range 0 to 9 := 1;

	signal KEY_estado : std_logic := '1'; -- para guardar el estado del key cuando se sume

	signal KEY_estado1 : std_logic := '1'; -- para guardar el estado del key cuando se reste
 
begin
	
	golpes <= (50000000) / (2 * frecuencia) when frecuencia > 0 else 25000000;
	
	P_1_HZ : process (CLK) is
	begin
		if rising_edge(CLK) then
			if SW0 = '1' then 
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

		
		
		if SW1 = '1' then
			KEY_estado <= KEY0;
				if KEY_estado = '1' and KEY0 = '0' then 
					if frecuencia < 9 then
						frecuencia <= frecuencia + 1; 
					else
						frecuencia <= 1;
					end if;
				end if;
		end if;



		if SW2 = '1' then
			KEY_estado1 <= KEY1;
				if KEY_estado1 = '1' and KEY1 = '0' then
					if frecuencia > 1 then
						frecuencia <= frecuencia - 1;
					else 
						frecuencia <= 9;
					end if;
				end if;
			end if;
		end if;

	end process P_1_HZ;

	Value_1_HZ : process (frecuencia, SW0) is
	begin
		if SW0 = '1' then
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

	LEDR0 <= registro when (SW0 = '1') else '0';
	LEDG0 <= not KEY_estado when (SW0 = '1') else '0';
	LEDG1 <= not KEY_estado1 when (SW0 = '1') else '0';
	LEDR1 <= SW1 when (SW0 = '1') else '0';
	LEDR2 <= SW2 when (SW0 = '1') else '0';

end rtl;
