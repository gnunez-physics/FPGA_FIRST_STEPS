library ieee;
use ieee.std_logic_1164.all;

entity two_buttons_one_led is
  port (
    i_bttn1 : in std_logic;
    i_bttn2 : in std_logic;
    o_led  : out std_logic
  );
end entity two_buttons_one_led;

architecture rtl of two_buttons_one_led is
begin
  o_led <= (not i_bttn1) and (not i_bttn2);
end architecture rtl;
