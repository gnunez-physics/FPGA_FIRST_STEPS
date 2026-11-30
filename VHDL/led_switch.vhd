library ieee;
use ieee.std_logic_1164.all;

entity led_switch is
    port (
        i_switch : in  std_logic;
        o_led    : out std_logic
    );
end entity led_switch;

architecture rtl of led_switch is
begin
    o_led <= i_switch;
end architecture rtl;
