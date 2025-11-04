library ieee;
use ieee.std_logic_1164.all;

entity IR is
    port(
        clk    : in  std_logic;
        enable : in  std_logic;
        D      : in  std_logic_vector(31 downto 0);
        Q      : out std_logic_vector(31 downto 0)
    );
end IR;

architecture synth of IR is
    signal s_clk, s_enable : std_logic;
    signal s_D, s_Q : std_logic_vector(31 downto 0);
begin
    s_clk <= clk;
    s_enable <= enable;
    s_D <= D;
    Q <= s_Q;

    process (s_clk, s_enable, s_D) 
    begin
        if(rising_edge(s_clk) and s_enable = '1') then
            s_Q <= s_D;
        end if;
    end process;
    
end synth;
