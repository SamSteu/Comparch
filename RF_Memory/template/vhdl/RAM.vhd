library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RAM is
    port(
        clk     : in  std_logic;
        cs      : in  std_logic;
        read    : in  std_logic;
        write   : in  std_logic;
        address : in  std_logic_vector(9 downto 0);
        wrdata  : in  std_logic_vector(31 downto 0);
        rddata  : out std_logic_vector(31 downto 0));
end RAM;

architecture synth of RAM is
    type ram_type is array(0 to 1024) of std_logic_vector(31 downto 0);
    signal ram: ram_type;
    signal s_clk, s_cs, s_read, s_write : std_logic;
    signal s_address : std_logic_vector(9 downto 0);
    signal s_wrdata, s_rddata : std_logic_vector(31 downto 0);
begin
    s_clk <= clk;
    s_cs <= cs;
    s_read <= read;
    s_write <= write;
    s_address <= address;
    s_wrdata <= wrdata;
    rddata <= s_rddata;

    
    writing : process (s_clk) is
        begin 
            if(rising_edge(s_clk)) then
                if(s_write = '1' and s_cs = '1') then
                    ram(to_integer(unsigned(s_address))) <= s_wrdata;
                end if;
                if(s_read = '1'and s_cs = '1') then
                    s_rddata <= ram(to_integer(unsigned(s_address)));
                else
                    s_rddata <= (others => 'Z');
                end if;
            end if;
        end process writing;

end synth;
