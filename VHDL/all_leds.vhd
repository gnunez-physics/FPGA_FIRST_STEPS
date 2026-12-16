library ieee;
use ieee.std_logic_1164.all;

entity all_leds is
  port (
    i_switch1 : in std_logic;
    LEDR0     : out std_logic;
    LEDR1     : out std_logic;
    LEDR2     : out std_logic;
    LEDR3     : out std_logic;
    LEDR4     : out std_logic;
    LEDR5     : out std_logic;
    LEDR6     : out std_logic;
    LEDR7     : out std_logic;
    LEDR8     : out std_logic;
    LEDR9     : out std_logic;
    LEDG0     : out std_logic;
    LEDG1     : out std_logic;
    LEDG2     : out std_logic;
    LEDG3     : out std_logic;
    LEDG4     : out std_logic;
    LEDG5     : out std_logic;
    LEDG6     : out std_logic;
    LEDG7     : out std_logic
  );
end entity all_leds;

architecture rtl of all_leds is
begin
  LEDR0 <= i_switch1;
  LEDR1 <= i_switch1;
  LEDR2 <= i_switch1;
  LEDR3 <= i_switch1;
  LEDR4 <= i_switch1;
  LEDR5 <= i_switch1;
  LEDR6 <= i_switch1;
  LEDR7 <= i_switch1;
  LEDR8 <= i_switch1;
  LEDR9 <= i_switch1;

  LEDG0 <= i_switch1;
  LEDG1 <= i_switch1;
  LEDG2 <= i_switch1;
  LEDG3 <= i_switch1;
  LEDG4 <= i_switch1;
  LEDG5 <= i_switch1;
  LEDG6 <= i_switch1;
  LEDG7 <= i_switch1;
end architecture rtl;
