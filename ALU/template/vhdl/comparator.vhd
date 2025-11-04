library ieee;
use ieee.std_logic_1164.all;
use IEEE.NUMERIC_STD.ALL;

entity comparator is
    port(
        a_31    : in  std_logic;
        b_31    : in  std_logic;
        diff_31 : in  std_logic;
        carry   : in  std_logic;
        zero    : in  std_logic;
        op      : in  std_logic_vector(2 downto 0);
        r       : out std_logic
    );
end comparator;

architecture synth of comparator is
    signal s_a31, s_b31, s_diff31, s_carry, s_zero, s_r : std_logic;
    signal s_op : std_logic_vector(2 downto 0);
begin
    s_a31 <= a_31;
    s_b31 <= b_31;
    s_op <= op;
    s_carry <= carry;
    s_zero <= zero;
    s_diff31 <= diff_31;
    r <= s_r;
    
    upcode : process(s_op, s_a31, s_b31, s_diff31, s_carry, s_zero)
    begin
        case(s_op) is
            -- <= signed
            when "001" => 
                if ((s_a31 = '1' and  s_b31 = '0') or ((s_a31 = s_b31) and (s_diff31 = '1' or s_zero = '1'))) then s_r <= '1';
                else s_r <= '0';
                end if;
            -- > signed
            when "010" => 
                if(s_a31 = '1' and  s_b31 = '0') or (s_a31 = s_b31 and (s_diff31 = '1' or s_zero = '1')) then s_r <= '0';
                else s_r <= '1';
                end if;
            -- not equal
            when "011" => 
                s_r <= not s_zero;
            -- <= unsigned
            when "101" =>
                if s_carry = '0' or s_zero = '1' then s_r <= '1';
                else s_r <= '0';
                end if;
            -- > unsigned
            when "110" =>
                if s_carry = '1' and s_zero = '0' then s_r <= '1';
                else s_r <= '0';
                end if;
            --equality :
            when "100" => 
                s_r <= s_zero;
            when others =>
                s_r <= s_zero;
        end case;
    end process;

end synth;