library ieee;
use ieee.std_logic_1164.all;

entity mux2x32 is
    port(
        i0  : in  std_logic_vector(31 downto 0);
        i1  : in  std_logic_vector(31 downto 0);
        sel : in  std_logic;
        o   : out std_logic_vector(31 downto 0)
    );
end mux2x32;

architecture synth of mux2x32 is
    signal s_i0, s_i1, s_o : std_logic_vector(31 downto 0);
    signal s_sel : std_logic;
begin
    s_i0 <= i0;
    s_i1 <= i1;
    s_sel <= sel;
    o <= s_o;

    with s_sel select s_o <=
         s_i0 when '0',
         s_i1 when '1',
         s_i0 when others;
         
end synth;
