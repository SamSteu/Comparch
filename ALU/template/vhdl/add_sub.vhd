library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity add_sub is
    port(
        a        : in  std_logic_vector(31 downto 0);
        b        : in  std_logic_vector(31 downto 0);
        sub_mode : in  std_logic;
        carry    : out std_logic;
        zero     : out std_logic;
        r        : out std_logic_vector(31 downto 0)
    );
end add_sub;

architecture synth of add_sub is
    signal s_a :std_logic_vector(32 downto 0);
    signal s_b :std_logic_vector(32 downto 0);
    signal s_sub_mode :std_logic;
    signal s_one_or_zero :std_logic_vector(32 downto 0);
    signal s_33_sub_mode :std_logic_vector(32 downto 0);
    signal s_zero :std_logic;
    signal s_32_zeros :std_logic_vector(31 downto 0) := (others => '0');
    signal s_result :std_logic_vector(32 downto 0);
    signal s_subXOrB :std_logic_vector(32 downto 0);

    begin
        s_a <= '0' & a;
        s_b <= '0' & b;
        s_sub_mode <= sub_mode; 
        s_33_sub_mode <= (32 => '0', others => s_sub_mode);
        s_subXOrB <= (s_b xor s_33_sub_mode);
        s_one_or_zero <= (0 => s_sub_mode , others => '0');
        s_result <= std_logic_vector(unsigned(s_a) + unsigned(s_subXOrB) + unsigned(s_one_or_zero));
        
        s_zero <= '1' when s_result(31 downto 0) = s_32_zeros else '0';

        r <= s_result(31 downto 0);
        zero <= s_zero;
        carry <= s_result(32);
    end synth;