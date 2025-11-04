library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity control_registers is
    port(
        clk       : in  std_logic;
        reset_n   : in  std_logic;
        write_n   : in  std_logic;
        backup_n  : in  std_logic;
        restore_n : in  std_logic;
        address   : in  std_logic_vector(2 downto 0);
        irq       : in  std_logic_vector(31 downto 0);
        wrdata    : in  std_logic_vector(31 downto 0);

        ipending  : out std_logic;
        rddata    : out std_logic_vector(31 downto 0)
    );
end control_registers;

architecture synth of control_registers is
signal sr_pie, sr_epie, sr_bpie, s_clk, s_reset_n, s_write_n, s_backup_n, s_restore_n, s_ipending_out : std_logic;
signal sr_ienable, sr_ipending, sr_cpuid, s_irq, s_wrdata, s_rddata : std_logic_vector(31 downto 0);
signal s_address : std_logic_vector(2 downto 0);
begin
    s_clk <= clk;
    s_reset_n <= reset_n;
    s_write_n <= write_n;
    s_backup_n <= backup_n;
    s_restore_n <= restore_n;
    s_address <= address;
    s_irq <= irq;
    s_wrdata <= wrdata;

    ipending <= s_ipending_out;
    rddata <= s_rddata;
    sr_ipending <= s_irq and sr_ienable;

    s_rddata <= "0000000000000000000000000000000" & sr_pie when s_address = "000"
                else "0000000000000000000000000000000" & sr_epie when s_address = "001"
                else "0000000000000000000000000000000" & sr_bpie when s_address = "010"
                else sr_ienable when s_address = "011"
                else sr_ipending when s_address = "100"
                else sr_cpuid when s_address = "101"
                else s_rddata;
    s_ipending_out <= '1' when sr_pie = '1' and sr_ipending /= "00000000000000000000000000000000" else '0';

    flipflop : process(s_clk, s_reset_n)
    begin
        if s_reset_n = '0' then 
            sr_pie <= '0';
            sr_epie <= '0';
            sr_bpie <= '0';
            sr_ienable <= (others => '0');
            sr_cpuid <= (others => '0');
        elsif rising_edge(s_clk) then 
            if s_write_n = '0' and s_backup_n = '1' and s_restore_n = '1' then 
                if s_address = "000" then 
                    sr_pie <= s_wrdata(0);
                elsif s_address = "001" then 
                    sr_epie <= s_wrdata(0);
                elsif s_address = "010" then 
                    sr_bpie <= s_wrdata(0);
                elsif s_address = "011" then 
                    sr_ienable <= s_wrdata;
                elsif s_address = "101" then 
                    sr_cpuid <= s_wrdata;
                end if;
            elsif s_write_n = '1' and s_backup_n = '0' and s_restore_n = '1' then 
                sr_epie <= sr_pie;
                sr_pie <= '0';
            elsif s_write_n = '1' and s_backup_n = '1' and s_restore_n = '0' then 
                sr_pie <= sr_epie;
                sr_epie <= '0';
            end if;
        end if;
    end process;
end synth;
