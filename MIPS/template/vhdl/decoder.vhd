library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decoder is
    port(
        address : in  std_logic_vector(15 downto 0);
        cs_LEDS : out std_logic;
        cs_RAM  : out std_logic;
        cs_ROM  : out std_logic;
        cs_buttons  : out std_logic
    );
end decoder;

architecture synth of decoder is
    signal s_address : std_logic_vector(15 downto 0);
    signal s_LEDS, s_RAM, s_ROM, s_buttons : std_logic;
begin
    s_address <= address;
    cs_LEDS <= s_LEDS;
    cs_RAM <= s_RAM;
    cs_ROM <= s_ROM;
    cs_buttons <= s_buttons;

    multiplexer : process (s_address)
    begin 
    if(s_address >= x"0000" and s_address <= x"0FFC") then
        s_ROM <= '1';
        s_RAM <= '0';
        s_LEDS <= '0';
        s_buttons <= '0';
    elsif(s_address >= x"1000" and s_address <= x"1FFC") then
        s_ROM <= '0';
        s_RAM <= '1';
        s_LEDS <= '0';
        s_buttons <= '0';
    elsif(s_address >= x"2000" and s_address <= x"200C") then
        s_ROM <= '0';
        s_RAM <= '0';
        s_LEDS <= '1';
        s_buttons <= '0';
    elsif(s_address >= x"2030" and s_address <= x"2034") then
        s_ROM <= '0';
        s_RAM <= '0';
        s_LEDS <= '0';
        s_buttons <= '1';
    else 
        s_ROM <= '0';
        s_RAM <= '0';
        s_LEDS <= '0';
        s_buttons <= '0';

    end if;

    end process multiplexer;

end synth;
