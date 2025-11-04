library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC is
    port(
        clk          : in  std_logic;
        reset_n      : in  std_logic;
        en           : in  std_logic;
        sel_a        : in  std_logic;
        sel_imm      : in  std_logic;
        sel_ihandler : in  std_logic;
        add_imm      : in  std_logic;
        imm          : in  std_logic_vector(15 downto 0);
        a            : in  std_logic_vector(15 downto 0);
        addr         : out std_logic_vector(31 downto 0)
    );
end PC;
architecture synth of PC is
    signal s_clk, s_reset_n, s_en, s_sel_a, s_sel_imm, s_sel_ihandler, s_add_imm, s_new_addr_sel : std_logic;
    signal s_imm, s_a, s_ihandler_addr, s_bigger_imm, s_base_addr, s_new_addr0, s_new_addr1, s_next_addr, s_current_addr, s_zero : std_logic_vector(15 downto 0);
    signal s_addr : std_logic_vector(31 downto 0);
begin
    s_clk <= clk;
    s_reset_n <= reset_n;
    s_en <= en;
    s_sel_a <= sel_a;
    s_sel_imm <= sel_imm;
    s_sel_ihandler <= sel_ihandler;
    s_add_imm <= add_imm;
    s_imm <= imm;
    s_a <= a;

    addr <= s_addr;
    s_addr <= s_zero & s_current_addr;

    s_ihandler_addr <= "0000000000000100";
    s_zero <= "0000000000000000";

    s_base_addr <= s_ihandler_addr when s_add_imm = '0' else s_imm;
    s_bigger_imm <= s_imm(13 downto 0) & "00";
    s_new_addr1 <= s_ihandler_addr when s_sel_ihandler = '1' and s_sel_a = '0' and s_sel_imm = '0' 
                    else s_bigger_imm when s_sel_ihandler = '0' and s_sel_a = '0' and s_sel_imm = '1'
                    else s_a when s_sel_ihandler = '0' and s_sel_a = '1' and s_sel_imm = '0'
                    else s_new_addr1;
    s_new_addr0 <= std_logic_vector(unsigned(s_base_addr) + unsigned(s_current_addr));
    s_new_addr_sel <= s_sel_a or s_sel_imm or s_sel_ihandler;
    s_next_addr <= s_new_addr0 when s_new_addr_sel = '0' else s_new_addr1;

    flipflop : process(s_clk, s_reset_n)
    begin 
        if s_reset_n = '0' then 
            s_current_addr <= "0000000000000000";
        else
            if rising_edge(s_clk) then 
                if s_en = '1' then
                    s_current_addr <= s_next_addr;
                else 
                    s_current_addr <= s_current_addr;
                end if;
            end if;
        end if;
    end process;
end synth;
