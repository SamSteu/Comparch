library ieee;
use ieee.std_logic_1164.all;

entity logic_unit is
    port(
        a  : in  std_logic_vector(31 downto 0);
        b  : in  std_logic_vector(31 downto 0);
        op : in  std_logic_vector(1 downto 0);
        r  : out std_logic_vector(31 downto 0)
    );
end logic_unit;

architecture synth of logic_unit is
signal s_a, s_b, s_r : std_logic_vector(31 downto 0);
signal s_op : std_logic_vector(1 downto 0);
begin
    s_a <= a;
    s_b <= b;
    s_op <= op;
    r <= s_r;

    upcode : process(s_a, s_b, s_op)
    begin
        case(s_op) is
            when "00" => s_r <= s_a nor s_b;
            when "01" => s_r <= s_a and s_b;
            when "10" => s_r <= s_a or s_b;
            when "11" => s_r <= s_a xnor s_b;
            when others => s_r <= (others => '0');
        end case;
    end process;

end synth;