	library ieee;
use ieee.std_logic_1164.all;

entity switches_and_keys_to_leds is
  port (
    SW0   : in std_logic;
    SW1   : in std_logic;
    SW2   : in std_logic;
    SW3   : in std_logic;
    SW4   : in std_logic;
    SW5   : in std_logic;
    SW6   : in std_logic;
    SW7   : in std_logic;
    SW8   : in std_logic;
    SW9   : in std_logic;

    KEY0  : in std_logic;
    KEY1  : in std_logic;
    KEY2  : in std_logic;
    KEY3  : in std_logic;

    LEDR0 : out std_logic;
    LEDR1 : out std_logic;
    LEDR2 : out std_logic;
    LEDR3 : out std_logic;
    LEDR4 : out std_logic;
    LEDR5 : out std_logic;
    LEDR6 : out std_logic;
    LEDR7 : out std_logic;
    LEDR8 : out std_logic;
    LEDR9 : out std_logic;

    LEDG0 : out std_logic;
    LEDG1 : out std_logic;
    LEDG2 : out std_logic;
    LEDG3 : out std_logic
  );
end entity switches_and_keys_to_leds;

architecture rtl of switches_and_keys_to_leds is
begin
  LEDR0 <= SW0;
  LEDR1 <= SW1;
  LEDR2 <= SW2;
  LEDR3 <= SW3;
  LEDR4 <= SW4;
  LEDR5 <= SW5;
  LEDR6 <= SW6;
  LEDR7 <= SW7;
  LEDR8 <= SW8;
  LEDR9 <= SW9;

  LEDG0 <= not KEY0;
  LEDG1 <= not KEY1;
  LEDG2 <= not KEY2;
  LEDG3 <= not KEY3;
end architecture rtl;
