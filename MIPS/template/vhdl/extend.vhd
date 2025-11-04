library ieee;
use ieee.std_logic_1164.all;

entity extend is
    port(
        imm16  : in  std_logic_vector(15 downto 0);
        signed : in  std_logic;
        imm32  : out std_logic_vector(31 downto 0)
    );
end extend;

architecture synth of extend is
    signal s_imm16 : std_logic_vector(15 downto 0);
    signal s_signed : std_logic;
    signal s_imm32 : std_logic_vector(31 downto 0);

    signal s_concat_0 : std_logic_vector(15 downto 0);
    signal s_concat_1 : std_logic_vector(15 downto 0);  

begin
    s_imm16 <= imm16;
    s_signed <= signed;
    s_concat_0 <= (others => '0');
    s_concat_1 <= (others => '1');
    imm32 <= s_imm32;

    process (s_imm16, s_signed, s_imm32)
        begin 
            if(s_signed = '0' or (s_signed = '1' and s_imm16(15) = '0')) then
                s_imm32 <= s_concat_0 & s_imm16;
            elsif(s_signed = '1' and s_imm16(15) = '1') then
                s_imm32 <= s_concat_1 & s_imm16;
            end if;
        end process;

end synth;
