-- Problemas de esta versión:
-- Nombres largos
-- Yo no usaré un multiplexor, entonces no hace falta el último and
-- Además, en la sección anterior ya asigno la dependencia de w_LED_SELECT, entonces es redundante
-- El proceso de reloj en este código ocurre siempre, el switch es solo para empezar a ver el proceso en el led, pero el peroceso de reloj ocurre siempre

-- Link de referencia del código: https://nandland.com/your-first-vhdl-program-an-led-blinker/

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version1 is
	port (
		i_clock      : in  std_logic;
		i_enable     : in  std_logic;
		o_led_drive  : out std_logic);
end version1;

architecture rtl of version1 is

	constant c_CNT_1HZ   : natural := 50000000; -- Este es el límite de la señal de reloj que yo le asigno, es el número de flancos de subida
						    -- que debe hacer el reloj, los golpes que da la placa, para que el estado cambie de 0 a 1 o vice versa 
						    -- La fórmula es la siguiente: Ciclos en estado activo = f_reloj / f_desada x Ciclo de trabajo (en decimal)
	
	-- Las siguientes son señales porque sus valores se registran

	signal r_CNT_1HZ    : natural range 0 to c_CNT_1HZ; -- Variable que barre la señal de reloj para saber en que posicion del total está

	signal r_TOGGLE_1HZ : std_logic := '0';  -- Señal registrada que guarda el estado actual del parpadeo (inicia en '0' y se invierte al llegar al límite)

	signal w_LED_SELECT : std_logic; -- Variable del alto y bajo voltaje para la luz LED

begin
	p_1_HZ : process (i_clock) is -- Se inicia un proceso secuencial llamado p_1_HZ
	begin -- Marcamos el inicio del cuerpo ejecutable del proceso
		if rising_edge(i_clock) then -- Se filtra para que lo que vaya a ocurrir ocurra justo en el flanco de subida del reloj
			if r_CNT_1HZ = c_CNT_1HZ-1 then -- Pregunta si el contador ya llegó al ultimo paso antes de completar el tramo
				r_TOGGLE_1HZ <= not r_TOGGLE_1HZ; -- Si llegó al tope, se invierte esta señal
				r_CNT_1HZ    <= 0; -- Y se reinicia el contador
			else -- Si no ocurrió lo anterior
				r_CNT_1HZ <= r_CNT_1HZ + 1; -- Se suma 1 al contador para el siguiente flanco
			end if; -- Cierra el if que revisa el tope del contador 
		end if; -- cierra el filtrador del flanco de subida
	end process p_1_HZ; -- se cierra el proceso 

	w_LED_SELECT <= r_TOGGLE_1HZ when (i_enable = '1')
			else '0'; -- Si el switch (i_enable) está en '1', w_LED_SELECT toma el pulso r_TOGGLE_1HZ; si está en '0', queda en '0'

	o_led_drive <= w_LED_SELECT and i_enable; -- Se activa el led cuando ambos valgan 1
end rtl;
