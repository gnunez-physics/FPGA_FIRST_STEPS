library ieee;
use ieee.std_logic_1164.all;

entity led_AND is 
  port (
    i_switch1 : in std_logic;
    i_switch2 : in std_logic;
    o_led     : out std_logic
  );
end entity led_AND;

architecture rtl of led_AND is
begin
  o_led <= i_switch1 and i_switch2;
end architecture rtl;
