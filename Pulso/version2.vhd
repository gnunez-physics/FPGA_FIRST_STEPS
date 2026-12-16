library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity version1 is
  port (
    i_clock      : in  std_logic;
    i_enable     : in  std_logic;
    o_led_drive  : out std_logic
    );
end version1;

architecture rtl of version1 is

	constant c_CNT_1HZ   : natural := 25000000;

	signal r_CNT_1HZ   : natural range 0 to c_CNT_1HZ;

	signal r_TOGGLE_1HZ   : std_logic := '0';

	signal w_LED_SELECT : std_logic;
begin

p_1_HZ : process (i_clock) is
  begin
    if rising_edge(i_clock) then
      if r_CNT_1HZ = c_CNT_1HZ-1 then 
        r_TOGGLE_1HZ <= not r_TOGGLE_1HZ;
        r_CNT_1HZ    <= 0;
      else
        r_CNT_1HZ <= r_CNT_1HZ + 1;
      end if;
    end if;
  end process p_1_HZ;

	w_LED_SELECT <= r_TOGGLE_1HZ when (i_enable = '1')
			else '0';

o_led_drive <= w_LED_SELECT and i_enable;
 
end rtl;
