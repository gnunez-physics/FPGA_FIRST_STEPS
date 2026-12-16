library ieee;
use ieee.std_logic_1164.all;

entity led_const is
	port(
		o_led1 : out std_logic;
		o_led2 : out std_logic
	);
end entity led_const;

architecture rtl of led_const is
begin
	o_led1 <= '1';
	o_led2 <= '0';
end architecture rtl;
