-- Con este código ya debería es

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version11 is
	port (
		CLK    : in  std_logic;
		SW     : in  std_logic_vector(9 downto 0);
		KEY    : in  std_logic_vector(9 downto 0);
		LEDG   : out std_logic_vector(7 downto 0);	
		LEDR   : out std_logic_vector(9 downto 0);
		VECT0  : out std_logic_vector(6 downto 0);
		VECT1  : out std_logic_vector(6 downto 0);
		VECT2  : out std_logic_vector(6 downto 0);
		VECT3  : out std_logic_vector(6 downto 0));
end version11;

architecture rtl of version11 is

	signal barrido  : natural range 0 to 25000000; -- se asigna una variable que puede tomar el valor de cero a límite

	signal registro : std_logic := '1';  -- se asigna una variable llamada registro, esta sirve para "guardar" el estado actual, en ese momento, para algo que se 
					     -- use en el cuerpo del código

	signal cantidad_golpes_alto : integer;

	signal cantidad_golpes_bajo : integer;

	signal KEY_estado : std_logic_vector(8 downto 0) := (others => '1'); -- Para transformar los KEY_estado en vector para ahorrar líneas, others '1' asigna 1 a cada vector
									     -- Ojo, el vector completo, no cada vector, a cada vector se le asigna el bit 1
									     -- Se pone others porque se le asigna ese valor a todos los otros índices que aún no tienen 
									     -- un valor asignado, como en este caso no asigné a ninguno, ninguno tiene el valor asignado
									     -- Es notación de VHDL
	
	signal KEY_estado_porcentaje : std_logic_vector(3 downto 0) := (others => '1'); 
	
	signal unidad_frecuencia : natural range 0 to 9; 

	signal decena_frecuencia : natural range 0 to 9;

	signal centena_frecuencia : natural range 0 to 9;

	signal mil_frecuencia : natural range 0 to 9;
	
	signal frecuencia : natural range 0 to 9999 := 1;
	
	signal porcentaje : natural range 1 to 99 := 50;
	
	signal unidad_porcentaje : natural range 0 to 9;
	
	signal decena_porcentaje : natural range 0 to 9;
	
	signal numero : integer;
begin

	cantidad_golpes_alto <= (50000000 * porcentaje) / 100 * frecuencia;
	
	cantidad_golpes_bajo <= (50000000 * (100 - porcentaje)) / 100 * frecuencia;

	unidad_frecuencia <= frecuencia mod 10;

	decena_frecuencia <= (frecuencia / 10)  mod 10;

	centena_frecuencia <= (frecuencia / 100) mod 10;

	mil_frecuencia <= (frecuencia / 1000) mod 10;
	
	unidad_porcentaje <= porcentaje mod 10;
	
	decena_porcentaje <= (porcentaje / 10) mod 10;

	P_1_HZ : process (CLK, frecuencia, porcentaje) is
	begin
		if rising_edge(CLK) then
			if SW(0) = '1' then 
				--if barrido = cantidad_golpes - 1 then   -- Si ya se contaron los 25 millones de golpes (para 1 HZ por ejemplo)
					--registro <= not registro;  -- Si es bajo voltaje lo manda a alto voltaje, si es alto voltaje lo manda a bajo voltaje
					--barrido  <= 0;             -- Se reinicia el conteo para volver a contar 25 millones de golpes
				--else
					--barrido <= barrido + 1;    -- Se le suma 1 a la cantidad de golpes contados si esque no se han contado los 25 millones
				--end if;
			--else
				--barrido  <= 0;                     -- Si el led está apagado, no existe conteo para los golpes
				--registro <= '1';                   -- Se manda alto voltaje para que el parpadeo empiece en 1
			--end if; 

			-- versión para separar el contador del barrido para que me cuente a parte los numeros para el voltaje bajo y el voltaje alto

			if SW(0) = '1' then
				if registro = '0' then
					if barrido = cantidad_golpes_bajo - 1 then
						registro <= not registro;
						barrido <= 0;
					else
						barrido <= barrido + 1;
					end if;
				elsif registro = '1' then
					if barrido = cantidad_golpes_alto - 1 then 
						registro <= not registro;
						barrido <= 0;
					else 
						barrido <= barrido + 1;
					end if;
				end if;

			else
				registro <= '0';
				barrido <= 0;
			end if;


		if SW(1) = '1' and SW(9) = '0' then
			KEY_estado(0) <= KEY(0);
			if KEY_estado(0) = '1' and KEY(0) = '0' then 
				if frecuencia < 9999 then       
					frecuencia <= frecuencia + 1; 
				else
					frecuencia <= 1;
				end if;
			end if;
		end if;		
	
		if SW(2) = '1' and SW(9) = '0' then
			KEY_estado(1) <= KEY(0);
			if KEY_estado(1) = '1' and KEY(0) = '0' then
				if frecuencia > 1 then
					frecuencia <= frecuencia - 1;
				else 
					frecuencia <= 9999;
				end if;
			end if;
		end if;

		if SW(3) = '1' and SW(9) = '0' then
			KEY_estado(2) <= KEY(1);
			if KEY_estado(2) = '1' and KEY(1) = '0' then
				if frecuencia < 9990 then
					frecuencia <= frecuencia + 10;
				elsif frecuencia > 9990 then
					frecuencia <= frecuencia;
				elsif frecuencia = 9990 then
					frecuencia <= 1;
				end if;
			end if;
      		end if;

		if SW(4) = '1' and SW(9) = '0' then
			KEY_estado(3) <= KEY(1);
			if KEY_estado(3) = '1' and KEY(1) = '0' then
				if frecuencia > 10 then
					frecuencia <= frecuencia - 10;
				elsif frecuencia < 10 then
					frecuencia <= frecuencia;
				elsif frecuencia = 10 then
					frecuencia <= 9999;
				end if;
			end if;
      		end if;

		if SW(5) = '1' and SW(9) = '0' then
			KEY_estado(4) <= KEY(2);
			if KEY_estado(4) = '1' and KEY(2) = '0' then
				if frecuencia < 9900 then
					frecuencia <= frecuencia + 100;
				elsif frecuencia > 9900 then
					frecuencia <= frecuencia;
				elsif frecuencia = 9900 then
					frecuencia <= 1;
				end if;
			end if;
		end if;

      		if SW(6) = '1' and SW(9) = '0' then
			KEY_estado(5) <= KEY(2);
			if KEY_estado(5) = '1' and KEY(2) = '0' then
				if frecuencia > 100 then
					frecuencia <= frecuencia - 100;
				elsif frecuencia < 100 then  
					frecuencia <= frecuencia;
				elsif frecuencia = 100 then	
					frecuencia <= 9999;
				end if;
			end if;
      		end if;

		if SW(7) = '1' and SW(9) = '0' then
			KEY_estado(6) <= KEY(3);
			if KEY_estado(6) = '1' and KEY(3) = '0' then
				if frecuencia < 9999 then
						frecuencia <= frecuencia + 1000;
				else
					frecuencia <= 1;
				end if;
			end if;
      		end if;

		if SW(8) = '1' and SW(9) = '0' then
			KEY_estado(7) <= KEY(3);
			if KEY_estado(7) = '1' and KEY(3) = '0' then
				if frecuencia > 1000 then
					frecuencia <= frecuencia - 1000;
				elsif frecuencia < 1000 then  
					frecuencia <= frecuencia;
				elsif frecuencia = 100 then	
					frecuencia <= 9999;
				end if;
			end if;
      		end if;
		 
		if SW(9) = '1' and SW(0) = '1' then
			if SW(1) = '1' then
				KEY_estado_porcentaje(0) <= KEY(0);
				if KEY_estado_porcentaje(0) = '1' and KEY(0) = '0' then
					if porcentaje < 99 then
						porcentaje <= porcentaje + 1;
					else
						porcentaje <= 1;
					end if;
				end if;
			
			elsif SW(2) = '1' then
				KEY_estado_porcentaje(1) <= KEY(0);
				if KEY_estado_porcentaje(1) = '1' and KEY(0) = '0' then
					if porcentaje > 1 then
						porcentaje <= porcentaje - 1;
					else 
						porcentaje <= 99;
					end if;
				end if;
			
			elsif SW(3) = '1' then
				KEY_estado_porcentaje(2) <= KEY(1);
				if KEY_estado_porcentaje(2) = '1' and KEY(1) = '0' then
					if porcentaje > 90 then
						porcentaje <= porcentaje;
					elsif porcentaje < 90 then
						porcentaje <= porcentaje + 10;
					elsif porcentaje = 90 then
						porcentaje <= 1;
					end if;
				end if;
					
			elsif SW(4) = '1' then
				KEY_estado_porcentaje(3) <= KEY(1);
				if KEY_estado_porcentaje(3) = '1' and KEY(1) = '0' then
					if porcentaje < 10 then
						porcentaje <= porcentaje;
					elsif porcentaje > 10 then
						porcentaje <= porcentaje - 10;
					elsif porcentaje = 10 then
						porcentaje <= 99;
					end if;
				end if;	
			end if;
		end if;
		end if;
		
	end process P_1_HZ;

	Value_1_HZ : process (frecuencia, SW(0), unidad_frecuencia, decena_frecuencia, centena_frecuencia, mil_frecuencia, unidad_porcentaje, decena_porcentaje, SW(9)) is   
	begin
		if SW(0) = '1' and SW(9) = '0' then
		
			case unidad_frecuencia  is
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

			case decena_frecuencia is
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

			case centena_frecuencia is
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
	
			case mil_frecuencia is     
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

		
		elsif SW(9) = '1' and SW(0) = '1' then
			case unidad_porcentaje is
				when 0	    => VECT0 <= "1000000";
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

			case decena_porcentaje is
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
			
				VECT2 <= "1111111";	
				VECT3 <= "1111111";			

		else
			VECT0 <= "1111111";
			VECT1 <= "1111111";
			VECT2 <= "1111111";
			VECT3 <= "1111111";
		end if;
	end process;

	LEDG 		 <= not KEY_estado(7 downto 0) when (SW(0) = '1') else (others => '0');
	LEDR(0) 	 <= registro when (SW(0) = '1') else '0';	
	LEDR(8 downto 1) <= SW(8 downto 1) when (SW(0) = '1') else (others => '0');
	LEDR(9) 	 <= SW(9) when (SW(0) = '1' and SW(9) = '1') else '0';

end rtl;
