-- Lo que hace este código:
-- Con este codigo controlo con un solo boton que si suba o baje la frecuencia del LED cuando yo activo el SW1 o el SW2 respectivamente


-- Esta ya es la version 9 directamente, solo que la estoy escribieno directamente en Queartus 2 ya que así la puedo probar directamente en la placa
-- para hacer las pruebas de a ver si me funciona tal como yo quiero
-- meti frecuencia dentro de eucaicon y los resutlados son los mismo, la idea es 
-- poder hacer que parpadee el led a mas de 9 HZ
-- Ya se puede hacer parpadear la frecuencia del LED de 1 a 100, pero aun la frecuencia no deja de parpadear, apagado, cuando la frecuencia es cero, revisar eso


-- Referencia sobre la división de números para obtener los dígitos: https://github.com/Brandonhc2002/UAR/blob/master/UART_test.srcs/sources_1/new/four_digit_7_segment.v
-- El código anterior me dió la idea para poder obtener los digitos, poder desarmar en número de la frecuencia en dígitos para poder tirarlas al display

-- Referencia sobre las funciones: https://nandland.com/function-3/#google_vignette

-- Problemas que debería solucionar para las futuras versiones: cuando mantengo prendido el SW1 y el SW2 y aprieto KEY 0 aun no se si me sube o baja, debo hacer un tipo XOR que solo funcione
-- unicamente cuando uno de los dos esté en activo, y la frecuencia se quede ahí pegada


-- Este video también contiene una manipulación de dos display para mostra números con decenas, pero no lo usé, quizá sea útil: https://www.youtube.com/watch?v=vntwNDviN3o


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version9 is
	port (
		CLK    : in  std_logic;
		SW0    : in  std_logic;
		SW1    : in  std_logic;
		SW2    : in  std_logic;
		KEY0   : in  std_logic;
		LEDG0  : out std_logic;
		LEDG1  : out std_logic;
		LEDR0  : out std_logic;
		LEDR1  : out std_logic;
		LEDR2  : out std_logic;
		VECT0  : out std_logic_vector(6 downto 0);
		VECT1  : out std_logic_vector(6 downto 0);
		VECT2  : out std_logic_vector(6 downto 0);
		VECT3  : out std_logic_vector(6 downto 0));
end version9;

architecture rtl of version9 is

	constant limite : natural := 25000000; -- constante como límite, con esto le digo a mi código: "debes contar hasta 25 millones de golpes 
					       -- para cambiar el estado del reloj"

	signal barrido  : natural range 0 to limite; -- es la variable que hace el barrido de las cuentas

	signal registro : std_logic := '1'; -- es el valor inicial que toma el estado al empezar la simulación  

	signal frecuencia : natural range 0 to 100 := 1;  -- respecto a la versión anterior cambié la frecuencia de 0 a 9 a de 0 a 100
	
	-- signal ecuacion : integer := (50000000) / (2 * frecuencia); -- ecuación para calcular la frecuencia, para que aparezca en los display de 
								       -- números
								       -- De momento comento ecuacion, ya que lo remplacé por frecuencia
	
	-- Aquí si yo cambio limite por frecuencia obtengo los mismos resultados que he estado obteniendo al menos hasta la 
	-- version 8 del pulsador, eso si debí mover la signal frecuencia hacia arriba de la declaracion de 
        -- ecuacion, entonces moví frecuencia hacia arriba de ecuacion, asi no estaba en la version 8 y meti la variable
        -- frecuencia dentro de ecuacion	
	
	signal golpes : natural := 25000000;

	signal KEY_estado : std_logic := '1'; -- para guardar el estado del key cuando se sume

	signal KEY_estado1 : std_logic := '1'; -- para guardar el estado del key cuando se reste

	signal unidad : natural range 0 to 9; -- Se introduce esta variable para la unidad de los display, que irá de cero a 9

begin
	
	golpes <= (50000000) / (2 * frecuencia) when frecuencia > 0 else 25000000;
	

	unidad <= frecuencia mod 10;  -- Revisar por que se declara aquí la ecuación y no antes de begin, entre architecture y begin, ¿Por qué se debe declarar aquí?
				      -- según yo es porque aquí se declara las funciones o cosas como variable, que irán cambiando en el código, revisar eso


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

		-- para aumentar la frecuencia del parpadeo del LED
		
		if SW1 = '1' then
			KEY_estado <= KEY0;
				if KEY_estado = '1' and KEY0 = '0' then 
					if frecuencia < 100 then               -- Cambie el límite de la frecuencia de 9 a 100
						frecuencia <= frecuencia + 1; 
					else
						frecuencia <= 1;
					end if;
				end if;
		end if;
	
		-- para disminuir la frecuencia del parpadeo del LED

		if SW2 = '1' then
			KEY_estado1 <= KEY0;
				if KEY_estado1 = '1' and KEY0 = '0' then
					if frecuencia > 1 then
						frecuencia <= frecuencia - 1;
					else 
						frecuencia <= 100;
					end if;
				end if;
			end if;
		end if;

	end process P_1_HZ;

	Value_1_HZ : process (frecuencia, SW0, unidad) is  -- tuve que añadir unidad en la lista de sensibilidad, revisar la teoría de esto
	begin
		if SW0 = '1' then

			if frecuencia / 10 = 1 then
				VECT1 <= "1111001";
			elsif frecuencia / 10 = 2 then
				VECT1 <= "0100100";
			elsif frecuencia / 10 = 3 then
				VECT1 <= "0110000";
			elsif frecuencia / 10 = 4 then
				VECT1 <= "0011001";
			elsif frecuencia / 10 = 5 then
				VECT1 <= "0010010";
			elsif frecuencia / 10 = 6 then
				VECT1 <= "0000010";
			elsif frecuencia / 10 = 7 then
				VECT1 <= "1111000";
			elsif frecuencia / 10 = 8 then
				VECT1 <= "0000000";
			elsif frecuencia / 10 = 9 then
				VECT1 <= "0011000";
			else
				VECT1 <= "1111111";
			end if;


			case unidad  is        -- cambie euacion, creo, por frecuencia, ecuacion ya no lo uso pero de momento lo comentaré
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
