library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shift_unit is
    port(
        a  : in  std_logic_vector(31 downto 0);
        b  : in  std_logic_vector(4 downto 0);
        op : in  std_logic_vector(2 downto 0);
        r  : out std_logic_vector(31 downto 0)
    );
end shift_unit;

architecture synth of shift_unit is
    signal s_a, s_r, s_rol, s_ror, s_sll, s_srl, s_sra : std_logic_vector(31 downto 0);
    signal s_b : std_logic_vector(4 downto 0);
    signal s_op : std_logic_vector(2 downto 0);
begin
    s_a <= a;
    s_b <= b;
    s_op <= op;
    r <= s_r;

    with s_op select 
        s_r <= s_rol when "000",
                s_ror when "001",
                s_sll when "010",
                s_srl when "011",
                s_sra when "111",
                s_r when others;

    sh_left : process(s_a, s_b, s_op)
    variable v : std_logic_vector(31 downto 0);
    begin
        -- The variable v will contain the intermediate value.
        -- For each bit of b, we check if we have to shift v.
        v := s_a; -- v initialization
        -- shift by 1
        if (s_b(0) = '1') then
            v := v(30 downto 0) & '0';
        end if;
        -- shift by 2
        if (s_b(1) = '1') then
            v := v(29 downto 0) & (1 downto 0 => '0');
        end if;
        -- shift by 4
        if (s_b(2) = '1') then
            v := v(27 downto 0) & (3 downto 0 => '0');
        end if;
        -- shift by 8
        if (s_b(3) = '1') then
            v := v(23 downto 0) & (7 downto 0 => '0');
        end if;
        -- shift by 16
        if (s_b(4) = '1') then
            v := v(15 downto 0) & (15 downto 0 => '0');
        end if;
        s_sll <= v;
    end process;

    sh_right_logical : process(s_a, s_b, s_op)
    variable v : std_logic_vector(31 downto 0);
    begin
        -- The variable v will contain the intermediate value.
        -- For each bit of b, we check if we have to shift v.
        v := s_a; -- v initialization
        -- shift by 1
        if (s_b(0) = '1') then
            v := '0' & v(31 downto 1);
        end if;
        -- shift by 2
        if (s_b(1) = '1') then
            v := (1 downto 0 => '0') & v(31 downto 2);
        end if;
        -- shift by 4
        if (s_b(2) = '1') then
            v := (3 downto 0 => '0') & v(31 downto 4);
        end if;
        -- shift by 8
        if (s_b(3) = '1') then
            v := (7 downto 0 => '0') & v(31 downto 8);
        end if;
        -- shift by 16
        if (s_b(4) = '1') then
            v := (15 downto 0 => '0') & v(31 downto 16);
        end if;
        s_srl <= v;
    end process;

    sh_right_arithm : process(s_a, s_b, s_op)
    variable v : std_logic_vector(31 downto 0);
    begin
        -- The variable v will contain the intermediate value.
        -- For each bit of b, we check if we have to shift v.
        v := s_a; -- v initialization
        -- shift by 1
        if (s_b(0) = '1') then
            v := v(31) & v(31 downto 1);
        end if;
        -- shift by 2
        if (s_b(1) = '1') then
            v := (1 downto 0 => v(31)) & v(31 downto 2);
        end if;
        -- shift by 4
        if (s_b(2) = '1') then
            v := (3 downto 0 => v(31)) & v(31 downto 4);
        end if;
        -- shift by 8
        if (s_b(3) = '1') then
            v := (7 downto 0 => v(31)) & v(31 downto 8);
        end if;
        -- shift by 16
        if (s_b(4) = '1') then
            v := (15 downto 0 => v(31)) & v(31 downto 16);
        end if;
        s_sra <= v;
    end process;

    rot : process(s_a, s_b, s_op)
    variable vl : std_logic_vector(31 downto 0);
    variable vr : std_logic_vector(31 downto 0);
    begin
        -- The variable v will contain the intermediate value.
        -- For each bit of b, we check if we have to shift v.
        vl := s_a; -- v initialization$
        vr := s_a;
        -- shift by 1
        if (s_b(0) = '1') then
            vl := vl(30 downto 0) & vl(31);
            vr := vr(0) & vr(31 downto 1);
        end if;
        -- shift by 2
        if (s_b(1) = '1') then
            vl := vl(29 downto 0) & vl(31 downto 30);
            vr := vr(1 downto 0) & vr(31 downto 2);
        end if;
        -- shift by 4
        if (s_b(2) = '1') then
            vl := vl(27 downto 0) & vl(31 downto 28);
            vr := vr(3 downto 0) & vr(31 downto 4);
        end if;
        -- shift by 8
        if (s_b(3) = '1') then
            vl := vl(23 downto 0) & vl(31 downto 24);
            vr := vr(7 downto 0) & vr(31 downto 8);
        end if;
        -- shift by 16
        if (s_b(4) = '1') then
            vl := vl(15 downto 0) & vl(31 downto 16);
            vr := vr(15 downto 0) & vr(31 downto 16);
        end if;
        s_rol <= vl;
        s_ror <= vr;
    end process;

end synth;
