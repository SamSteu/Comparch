library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity timer is
    port(
        -- bus interface
        clk     : in  std_logic;
        reset_n : in  std_logic;
        cs      : in  std_logic;
        read    : in  std_logic;
        write   : in  std_logic;
        address : in  std_logic_vector(1 downto 0);
        wrdata  : in  std_logic_vector(31 downto 0);

        irq     : out std_logic;
        rddata  : out std_logic_vector(31 downto 0)
    );
end timer;

architecture synth of timer is
signal s_counter, s_next_counter, s_period, s_wrdata, s_rddata : std_logic_vector(31 downto 0);
signal s_clk, s_reset_n, s_cs, s_read, s_write, s_irq, s_start, s_stop, s_ito, s_cont, s_to, s_run, s_write_in_period : std_logic;
signal s_address : std_logic_vector(1 downto 0);
begin
    s_clk <= clk;
    s_reset_n <= reset_n;
    s_cs <= cs;
    s_read <= read;
    s_write <= write;
    s_address <= address;
    s_wrdata <= wrdata;
    
    irq <= s_irq;
    rddata <= s_rddata;
    s_write_in_period <= '1' when s_write = '1' and s_cs = '1' and s_address = "01" else '0';

    s_next_counter <= s_period when (s_write_in_period = '0' and s_counter = "00000000000000000000000000000000") else
                    s_wrdata when s_write_in_period = '1' else
                    std_logic_vector(signed(s_counter) - to_signed(1, 32)) when s_run = '1' else s_next_counter;

    s_irq <= '1' when s_to = '1' and s_ito = '1' else '0';

    flipflop : process(s_reset_n, s_clk, s_cs, s_read, s_write, s_address, s_wrdata) 

    begin
        if s_reset_n = '0' then 
            s_counter <= (others => '0');
            s_period <= (others => '0');
            s_start <= '0';
            s_stop <= '0';
            s_ito <= '0';
            s_cont <= '0';
            s_to <= '0';
            s_run <= '0';

            s_rddata <= (others => '0');
        elsif rising_edge(s_clk) then 
            s_counter <= s_next_counter;
            if s_cont = '0' and s_next_counter = "00000000000000000000000000000000" then 
                s_run <= '0';
            end if;
            if s_next_counter = "00000000000000000000000000000000" and s_run = '1' then 
                s_to <= '1';
            end if;
            if s_cs = '1' then 
                if s_read = '1' and s_write = '0' then 
                    if s_address = "00" then 
                        s_rddata <= s_next_counter;
                    elsif s_address = "01" then 
                        s_rddata <= s_period;
                    elsif s_address = "10" then 
                        s_rddata <= "000000000000000000000000000000" & s_ito & s_cont;
                    elsif s_address <="11" then 
                        s_rddata <= "000000000000000000000000000000" & s_to & s_run;
                    end if;
                elsif s_read = '0' and s_write = '1' then 
                    if s_address = "00" then 
                        s_rddata <= "ZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZ";
                    elsif s_address = "01" then 
                        s_rddata <= "ZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZ";
                        s_period <= s_wrdata;
                        s_run <= '0';
                    elsif s_address = "10" then 
                        s_rddata <= "ZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZ";
                        s_ito <= s_wrdata(1);
                        s_cont <= s_wrdata(0);
                        if s_run = '0' and s_wrdata(3) = '1' then 
                            s_start <= '0';
                            s_stop <= '0';
                            s_run <= '1';
                        elsif s_run = '1' and s_wrdata(2) = '1' then 
                            s_stop <= '0';
                            s_start <= '0';
                            s_run <= '0';
                        end if;
                    elsif s_address = "11" then 
                        if s_wrdata = "00000000000000000000000000000000" then 
                            s_to <= '0';
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;
end synth;