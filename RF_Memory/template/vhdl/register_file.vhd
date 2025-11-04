library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity register_file is
    port(
        clk    : in  std_logic;
        aa     : in  std_logic_vector(4 downto 0);
        ab     : in  std_logic_vector(4 downto 0);
        aw     : in  std_logic_vector(4 downto 0);
        wren   : in  std_logic;
        wrdata : in  std_logic_vector(31 downto 0);
        a      : out std_logic_vector(31 downto 0);
        b      : out std_logic_vector(31 downto 0)
    );
end register_file;

architecture synth of register_file is
    type reg_type is array(0 to 31) of std_logic_vector(31 downto 0);
    signal reg: reg_type;
    signal s_clk, s_wren : std_logic;
    signal s_a, s_b, s_aw : std_logic_vector(4 downto 0);
    signal s_wrdata : std_logic_vector(31 downto 0);
begin
    s_a <= aa;
    s_b <= ab;
    s_clk <= clk;
    s_wrdata <= wrdata;
    s_wren <= wren;
    s_aw <= aw;
    a <= reg(to_integer(unsigned(s_a)));
    b <= reg(to_integer(unsigned(s_b)));
        
    writing : process (s_clk) is
    begin 
        if(rising_edge(s_clk)) then
            reg(0) <= (others => '0');
            if(s_wren = '1' and s_aw /= "00000") then
                reg(to_integer(unsigned(s_aw))) <= s_wrdata;
            end if;
        end if;
    end process writing;

end synth;
