library ieee;
use ieee.std_logic_1164.all;

entity ROM is
    port(
        clk     : in  std_logic;
        cs      : in  std_logic;
        read    : in  std_logic;
        address : in  std_logic_vector(9 downto 0);
        rddata  : out std_logic_vector(31 downto 0)
    );
end ROM;

architecture synth of ROM is
signal s_rddata : std_logic_vector(31 downto 0);
signal s_address : std_logic_vector(9 downto 0);
signal s_cs, s_clk, s_read : std_logic;

component ROM_Block
    port(
        address		: IN STD_LOGIC_VECTOR (9 DOWNTO 0);
		clock		: IN STD_LOGIC  := '1';
		q		: OUT STD_LOGIC_VECTOR (31 DOWNTO 0)
    );
end component;

begin
    s_cs <= cs;
    s_clk <= clk;
    s_read <= read;
    s_address <= address;

    rom_block_1 : entity work.ROM_Block
    port map (
        clock => s_clk,
        address => s_address,
        q => s_rddata
    );

    rddata <= s_rddata when s_cs = '1' and s_read = '1' else (others => 'Z');

end synth;
