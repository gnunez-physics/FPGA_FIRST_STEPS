-- Lo que hice en este código: 
-- En este código solucioné el problema de activar a la vez el switch que suma frecuencia y el que resta frecuencia en una unidad, ahora no debería pasar nada, creo que se debería quedar congelado el valor, eso lo tengo que comprobar
-- Me di cuenta que si seguía la misma idea que el 9 iba a quedar un código demasiado demasiado largo, así que ahora si usé la misma tecnica que usa 
-- https://github.com/Brandonhc2002/UAR/blob/master/UART_test.srcs/sources_1/new/four_digit_7_segment.v para poder encontrar los números para cada display 


-- Importante: !DEBO OPTIMIZAR ESTE CÓDIGO, NO ES EL FINAL, SON MUCHISIMAS LÍNEAS, DEBO AGREGAR FUNCIONES Y DEJAR LAS ENTRADAS DE SWITCHES, KEYS Y LED EN VECTOR¡

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version10 is
	port (
		CLK    : in  std_logic;
		SW0    : in  std_logic;
		SW1    : in  std_logic;
		SW2    : in  std_logic;
		SW3    : in  std_logic; -- Estos comentarios son simplemente para recordar que en esta versión añadi estas entradas/salidas, luego lo borraré en la versión final
		SW4    : in  std_logic; --
		SW5    : in  std_logic; --
		SW6    : in  std_logic; --
		SW7    : in  std_logic; --
		SW8    : in  std_logic; --
		KEY0   : in  std_logic;
		KEY1   : in  std_logic; --
		KEY2   : in  std_logic; --
		KEY3   : in  std_logic; --
		LEDG0  : out std_logic;
		LEDG1  : out std_logic;
		LEDR0  : out std_logic;
		LEDR1  : out std_logic;
		LEDR2  : out std_logic;
		LEDR3  : out std_logic; --
		LEDR4  : out std_logic; --
		LEDR5  : out std_logic; --		
		LEDR6  : out std_logic; --		
		LEDR7  : out std_logic; --		
		LEDR8  : out std_logic; --		

		VECT0  : out std_logic_vector(6 downto 0);
		VECT1  : out std_logic_vector(6 downto 0);
		VECT2  : out std_logic_vector(6 downto 0);
		VECT3  : out std_logic_vector(6 downto 0));
end version10;

architecture rtl of version10 is

	constant limite : natural := 25000000;  

	signal barrido  : natural range 0 to limite; 

	signal registro : std_logic := '1';  

	signal frecuencia : natural range 0 to 9999 := 1; -- aumenté el límite de la frecuencia de 100 a 9999  
	
	-- signal ecuacion : integer := (50000000) / (2 * frecuencia);  
	
	signal golpes : natural := 25000000;

	signal KEY_estado : std_logic := '1'; 

	signal KEY_estado1 : std_logic := '1'; 
	signal KEY_estado2 : std_logic := '1'; 
	signal KEY_estado3 : std_logic := '1'; 
	signal KEY_estado4 : std_logic := '1'; 

	signal unidad : natural range 0 to 9; 

	signal decena : natural range 0 to 9;

	signal centena : natural range 0 to 9;

	signal mil : natural range 0 to 9;
begin
	
	golpes <= (50000000) / (2 * frecuencia) when frecuencia > 0 else 25000000;
	
	unidad <= frecuencia mod 10;  

	decena <= (frecuencia / 10)  mod 10;

	centena <= (frecuencia / 100) mod 10;

	mil <= (frecuencia / 1000) mod 10;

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

		if SW1 = '1' and SW2 = '0' then
			KEY_estado <= KEY0;
				if KEY_estado = '1' and KEY0 = '0' then 
					if frecuencia < 9999 then       
						frecuencia <= frecuencia + 1; 
					else
						frecuencia <= 1;
					end if;
				end if;
		end if;		
	
		if SW2 = '1' and SW1 = '0' then
			KEY_estado1 <= KEY0;
				if KEY_estado1 = '1' and KEY0 = '0' then
					if frecuencia > 1 then
						frecuencia <= frecuencia - 1;
					else 
						frecuencia <= 9999;
					end if;
				end if;
			end if;
		end if;

		if SW3 = '1' and SW4 = '0' then
                        KEY_estado <= KEY1;
                                if KEY_estado = '1' and KEY1 = '0' then
                                        if frecuencia < 9999 then
                                                frecuencia <= frecuencia + 10;
                                        else
                                                frecuencia <= 1;
                                        end if;
                                end if;
                end if;


		if SW4 = '1' and SW3 = '0' then
                        KEY_estado2 <= KEY1;
                                if KEY_estado2 = '1' and KEY1 = '0' then
                                        if frecuencia > 1 then
                                                frecuencia <= frecuencia - 10;
                                        else
                                                frecuencia <= 9999;
                                        end if;
                                end if;
                        end if;
                end if;
		

		if SW5 = '1' and SW6 = '0' then
                        KEY_estado <= KEY2;
                                if KEY_estado = '1' and KEY2 = '0' then
                                        if frecuencia < 9999 then
                                                frecuencia <= frecuencia + 100;
                                        else
                                                frecuencia <= 1;
                                        end if;
                                end if;
                end if;


                if SW6 = '1' and SW5 = '0' then
                        KEY_estado3 <= KEY2;
                                if KEY_estado3 = '1' and KEY2 = '0' then
                                        if frecuencia > 1 then
                                                frecuencia <= frecuencia - 100;
                                        else
                                                frecuencia <= 9999;
                                        end if;
                                end if;
                        end if;
                end if;

		if SW7 = '1' and SW8 = '0' then
                        KEY_estado <= KEY3;
                                if KEY_estado = '1' and KEY3 = '0' then
                                        if frecuencia < 9999 then
                                                frecuencia <= frecuencia + 1000;
                                        else
                                                frecuencia <= 1;
                                        end if;
                                end if;
                end if;


                if SW8 = '1' and SW7 = '0' then
                        KEY_estado4 <= KEY3;
                                if KEY_estado4 = '1' and KEY3 = '0' then
                                        if frecuencia > 1 then
                                                frecuencia <= frecuencia - 1000;
                                        else
                                                frecuencia <= 9999;
                                        end if;
                                end if;
                        end if;
                end if;



		if SW1 = '1' and SW2 = '1' then --Tengo que ver si al quitar este if sigue funcionando exactamente igual si está o no estas lineas de código, COMPROBAR!!
			registro <= registro;
			barrido <= barrido;		

		end if;
		
		if SW3 = '1' and SW4 = '1' then --Tengo que ver si al quitar este if sigue funcionando exactamente igual si está o no estas lineas de código, COMPROBAR!!
                        registro <= registro;
                        barrido <= barrido;

                end if;

		if SW5 = '1' and SW6 = '1' then --Tengo que ver si al quitar este if sigue funcionando exactamente igual si está o no estas lineas de código, COMPROBAR!!
                        registro <= registro;
                        barrido <= barrido;

                end if;

		if SW7 = '1' and SW8 = '1' then --Tengo que ver si al quitar este if sigue funcionando exactamente igual si está o no estas lineas de código, COMPROBAR!!
                        registro <= registro;
                        barrido <= barrido;

                end if;

	end process P_1_HZ;




	Value_1_HZ : process (frecuencia, SW0, unidad, decena, centena, mil) is -- agregué a la lista de sensibilidad lo de decena....mil  
	begin
		if SW0 = '1' then

			case unidad  is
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

			case decena is
                                when 0      => VECT1 <= "1000000";
                                when 1      => VECT1 <= "1111001";
                                when 2      => VECT1 <= "0100100";
                                when 3      => VECT1 <= "0110000";
                                when 4      => VECT1 <= "0011001";
                                when 5      => VECT1 <= "0010010";
                                when 6      => VECT1 <= "0000010";
                                when 7      => VECT1 <= "1111000";
                                when 8      => VECT1 <= "0000000";
                                when 9      => VECT1 <= "0011000";
                                when others => VECT1 <= "1111111";
                        end case;

			case centena is
                                when 0      => VECT2 <= "1000000";
                                when 1      => VECT2 <= "1111001";
                                when 2      => VECT2 <= "0100100";
                                when 3      => VECT2 <= "0110000";
                                when 4      => VECT2 <= "0011001";
                                when 5      => VECT2 <= "0010010";
                                when 6      => VECT2 <= "0000010";
                                when 7      => VECT2 <= "1111000";
                                when 8      => VECT2 <= "0000000";
                                when 9      => VECT2 <= "0011000";
                                when others => VECT2 <= "1111111";
                        end case;	
	
			case mil  is     
				when 0      => VECT3 <= "1000000";
				when 1      => VECT3 <= "1111001";
				when 2      => VECT3 <= "0100100";
				when 3      => VECT3 <= "0110000";
				when 4      => VECT3 <= "0011001";
				when 5      => VECT3 <= "0010010";
				when 6      => VECT3 <= "0000010";
				when 7      => VECT3 <= "1111000";
				when 8      => VECT3 <= "0000000";
				when 9      => VECT3 <= "0011000";
				when others => VECT3 <= "1111111";
			end case;
			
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
	LEDG2 <= not KEY_estado  when (SW0 = '1') else '0';
	LEDG3 <= not KEY_estado2 when (SW0 = '1') else '0';
	LEDG4 <= not KEY_estado  when (SW0 = '1') else '0';
	LEDG5 <= not KEY_estado3 when (SW0 = '1') else '0';
	LEDG6 <= not KEY_estado  when (SW0 = '1') else '0';
	LEDG7 <= not KEY_estado4 when (SW0 = '1') else '0';
	LEDR1 <= SW1 when (SW0 = '1') else '0';
	LEDR2 <= SW2 when (SW0 = '1') else '0';
	LEDR3 <= SW3 when (SW0 = '1') else '0';
	LEDR4 <= SW4 when (SW0 = '1') else '0';
	LEDR5 <= SW5 when (SW0 = '1') else '0';
	LEDR6 <= SW6 when (SW0 = '1') else '0';
	LEDR7 <= SW7 when (SW0 = '1') else '0';
	LEDR8 <= SW8 when (SW0 = '1') else '0';

end rtl;
