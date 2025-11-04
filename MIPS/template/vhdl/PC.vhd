library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC is
    port(
        clk     : in  std_logic;
        reset_n : in  std_logic;
        en      : in  std_logic;
        sel_a   : in  std_logic;
        sel_imm : in  std_logic;
        add_imm : in  std_logic;
        imm     : in  std_logic_vector(15 downto 0);
        a       : in  std_logic_vector(15 downto 0);
        addr    : out std_logic_vector(31 downto 0)
    );
end PC;

architecture synth of PC is
    signal s_clk, s_reset_n, s_en, s_add_imm, s_sel_imm, s_sel_a : std_logic;
    signal s_addr, s_mask : std_logic_vector(31 downto 0);
    signal s_imm, s_a : std_logic_vector(15 downto 0);
begin
    s_clk <= clk;
    s_reset_n <= reset_n;
    s_sel_a <= sel_a;
    s_sel_imm <= sel_imm;
    s_en <= en;
    s_add_imm <= add_imm;
    s_a <= a;
    s_imm <= imm;
    s_mask <= x"0000FFFC";
    addr <= s_addr;

    process(s_clk, s_reset_n, s_en)
    begin
        if(s_reset_n = '0') then
            s_addr <= (others => '0');
        elsif (rising_edge(s_clk) and s_en = '1') then
            if(s_add_imm = '0' and s_sel_imm = '0' and s_sel_a = '0') then
                s_addr <= (std_logic_vector(unsigned(s_addr) + to_unsigned(4, 32))) and s_mask; --
            elsif(s_add_imm = '1' and s_sel_imm = '0' and s_sel_a = '0') then
                s_addr <= (std_logic_vector(signed(s_addr) + signed(s_imm))) and s_mask; -- pb ????
            elsif(s_sel_imm = '1' and s_add_imm = '0' and s_sel_a = '0' ) then
                s_addr <= "0000000000000000" & s_imm(13 downto 0) & "00"; -- --
            elsif(s_sel_a = '1' and s_sel_imm = '0' and s_add_imm = '0') then 
                s_addr <= ("0000000000000000" & s_a) and s_mask; --
            end if;
        end if; 


    end process;

end synth;
