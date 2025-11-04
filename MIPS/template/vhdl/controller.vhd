library ieee;
use ieee.std_logic_1164.all;

entity controller is
    port(
        clk        : in  std_logic;
        reset_n    : in  std_logic;
        -- instruction opcode
        op         : in  std_logic_vector(5 downto 0);
        opx        : in  std_logic_vector(5 downto 0);
        -- activates branch condition
        branch_op  : out std_logic;
        -- immediate value sign extention
        imm_signed : out std_logic;
        -- instruction register enable
        ir_en      : out std_logic;
        -- PC control signals
        pc_add_imm : out std_logic;
        pc_en      : out std_logic;
        pc_sel_a   : out std_logic;
        pc_sel_imm : out std_logic;
        -- register file enable
        rf_wren    : out std_logic;
        -- multiplexers selections
        sel_addr   : out std_logic;
        sel_b      : out std_logic;
        sel_mem    : out std_logic;
        sel_pc     : out std_logic;
        sel_ra     : out std_logic;
        sel_rC     : out std_logic;
        -- write memory output
        read       : out std_logic;
        write      : out std_logic;
        -- alu op
        op_alu     : out std_logic_vector(5 downto 0)
    );
end controller;

architecture synth of controller is

type T_STATE is
    (FETCH1, FETCH2, DECODE, R_OP, STORE, BREAK, LOAD1, LOAD2, I_OP, BRANCH, CALL, CALLR, JMP, JMPI, LOGIC_I, SMALL_SHIFT);

signal s_clk, s_reset_n : std_logic;
signal s_opx, s_op : std_logic_vector(5 downto 0);
signal CURRENT_STATE : T_STATE;
signal NEXT_STATE : T_STATE;

begin
    s_clk <= clk;
    s_reset_n <= reset_n;
    s_opx <= opx;
    s_op <= op;

    FSM : process(s_reset_n, s_op, s_opx, CURRENT_STATE)
    begin
        if(s_reset_n = '0') then
            read <= '0';
            pc_en <= '0';
            ir_en <= '0';
            sel_addr <= '0';
            sel_b <= '0';
            write <= '0';
            rf_wren <= '0';
            imm_signed <= '0';
            sel_mem <= '0';
            sel_rc <= '0';
            pc_add_imm <= '0';
            branch_op <= '0';
            sel_pc <= '0';
            sel_ra <= '0';
            pc_sel_imm <= '0';
            pc_sel_a <= '0';
        else
            case CURRENT_STATE is
                when FETCH1 =>
                    read <= '1';
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_addr <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    imm_signed <= '0';
                    sel_mem <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH2;
                when FETCH2 =>
                    read <= '0';
                    pc_en <= '1';
                    ir_en <= '1';
                    sel_addr <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    imm_signed <= '0';
                    sel_mem <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= DECODE;
                when DECODE =>
                    read <= '1';
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_addr <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    imm_signed <= '0';
                    sel_mem <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    if(s_op = "111010" and (s_opx = "001110" or s_opx = "110001" or s_opx = "111001" or s_opx = "001000" or s_opx = "010000" or s_opx = "000110" or s_opx ="001110" or s_opx = "010110" or s_opx = "011110" or s_opx = "010011" or s_opx = "011011" or s_opx = "111011" or s_opx = "011000" or s_opx = "100000" or s_opx = "101000" or s_opx = "110000" or s_opx = "000011" or s_opx = "001011")) then
                        NEXT_STATE <= R_OP;
                    elsif(s_op = "111010" and s_opx = "011011") then
                        NEXT_STATE <= R_OP;
                    elsif(s_op = "000100" or s_op = "000100" or s_op = "001000" or s_op = "010000" or s_op = "011000" or s_op = "100000") then
                        NEXT_STATE <= I_OP;
                    elsif(s_op = "010111") then
                        NEXT_STATE <= LOAD1;
                    elsif(s_op = "010101") then
                        NEXT_STATE <= STORE;
                    elsif(s_op = "111010" and s_opx = "110100") then
                        NEXT_STATE <= BREAK;
                    elsif(s_op = "000000") then
                        NEXT_STATE <= CALL;
                    elsif(s_op = "000110" or s_op = "001110" or s_op = "010110" or s_op = "011110" or s_op = "100110" or s_op = "101110" or s_op = "110110" ) then
                        NEXT_STATE <= BRANCH;
                    elsif(s_op = "111010" and s_opx = "011101") then
                        NEXT_STATE <= CALLR;
                    elsif(s_op = "111010" and (s_opx = "000101" or s_opx = "001101")) then
                        NEXT_STATE <= JMP;
                    elsif(s_op = "000001") then
                        NEXT_STATE <= JMPI;
                    elsif(s_op = "001100" or s_op = "010100" or s_op = "011100" or s_op = "101000" or s_op = "110000") then
                        NEXT_STATE <= LOGIC_I;
                    elsif(s_op = "111010" and (s_opx = "010010"  or s_opx = "011010" or s_opx = "111010" or s_opx = "000010")) then  
                        NEXT_STATE <= SMALL_SHIFT;
                    end if;
                when R_OP =>
                    read <= '0';
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_addr <= '0';
                    write <= '0';
                    imm_signed <= '0';
                    sel_mem <= '0';
                    rf_wren <= '1';
                    sel_b <= '1';
                    sel_rc <= '1';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when STORE =>
                    read <= '0';
                    pc_en <= '0';
                    ir_en <= '0';
                    rf_wren <= '0';
                    imm_signed <= '1';
                    sel_mem <= '0';
                    sel_addr <= '1';
                    sel_b <= '0';
                    write <= '1';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when BREAK => 
                    read <= '0';
                    pc_en <= '0';
                    ir_en <= '0';
                    rf_wren <= '0';
                    imm_signed <= '0';
                    sel_mem <= '0';
                    sel_addr <= '0';
                    sel_b <= '0';
                    write <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= BREAK;
                when LOAD1 => 
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    sel_mem <= '0';
                    read <= '1';
                    sel_addr <= '1';
                    imm_signed <= '1';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= LOAD2;
                when LOAD2 =>
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '1';
                    sel_mem <= '1';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when I_OP =>                --addi ???
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '1';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '1';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when BRANCH =>
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '1';
                    write <= '0';
                    rf_wren <= '0';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '1';
                    pc_add_imm <= '1';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when CALL =>
                    pc_en <= '1';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '1';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '1';
                    sel_ra <= '1';
                    pc_sel_imm <= '1';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when CALLR =>
                    pc_en <= '1';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '1';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '1';
                    sel_ra <= '1';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '1';
                    NEXT_STATE <= FETCH1;
                when JMP =>
                    pc_en <= '1';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '1';
                    NEXT_STATE <= FETCH1;
                when JMPI =>                -- pas cho
                    pc_en <= '1';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '1';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when LOGIC_I =>
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '1';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '1';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                 when SMALL_SHIFT =>
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '1';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '1';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '1';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
                when others =>
                    pc_en <= '0';
                    ir_en <= '0';
                    sel_b <= '0';
                    write <= '0';
                    rf_wren <= '0';
                    sel_mem <= '0';
                    read <= '0';
                    sel_addr <= '0';
                    imm_signed <= '0';
                    sel_rc <= '0';
                    branch_op <= '0';
                    pc_add_imm <= '0';
                    sel_pc <= '0';
                    sel_ra <= '0';
                    pc_sel_imm <= '0';
                    pc_sel_a <= '0';
                    NEXT_STATE <= FETCH1;
            end case;
        end if;
    end process;
    alu_selector : process (s_op, s_opx)
    begin

        case s_op is
            when "111010" => 
                if(s_opx = "001110") then
                    op_alu <= "100001"; --and
                elsif(s_opx = "011011") then
                     op_alu <= "110011"; --shift right logical
                elsif(s_opx ="010010") then
                    op_alu <= "110010"; -- shift left logical immediate
                elsif(s_opx = "011010") then
                    op_alu <= "110011"; -- shift tight logical immediate
                elsif(s_opx = "111010") then
                    op_alu <= "110111"; -- shift right arithmetic immediate
                elsif(s_opx = "000010") then
                    op_alu <= "110000"; -- rotate left immediate
                elsif(s_opx = "011000") then
                    op_alu <= "011011"; -- not equal register
                elsif(s_opx = "100000") then 
                    op_alu <= "011100"; -- equal registers
                elsif(s_opx = "101000") then
                    op_alu <= "011101"; -- <= unsigned registers
                elsif(s_opx = "110000") then
                    op_alu <= "011110"; -- > unsigned register
                elsif(s_opx = "000011") then
                    op_alu <= "110000"; -- rol register
                elsif(s_opx = "001011") then
                    op_alu <= "110001"; -- ror registers
                elsif(s_opx = "110001") then
                    op_alu <= "000000"; -- add
                elsif(s_opx = "111001") then
                    op_alu <= "001000"; -- sub
                elsif(s_opx = "001000") then
                    op_alu <= "011001"; -- <= signed i
                elsif(s_opx = "010000") then
                    op_alu <= "011010"; -- > signed i
                elsif(s_opx = "000110") then
                    op_alu <= "100000"; -- nor
                elsif(s_opx = "001110") then
                    op_alu <= "100001"; -- and
                elsif(s_opx = "010110") then
                    op_alu <= "100010"; -- or
                elsif(s_opx = "011110") then
                    op_alu <= "100011"; --xnor
                elsif(s_opx = "010011") then
                    op_alu <= "110010"; -- shift left logical
                elsif(s_opx = "011011") then
                    op_alu <= "110011"; -- shift right logical
                elsif(s_opx = "111011") then
                    op_alu <= "110111"; -- shift right arithmetique
                end if;
   
            when "001000" => 
                    op_alu <= "011001"; -- <= signed i
            when "010000" =>
                    op_alu <= "011010"; -- > signed i
            when "101000" =>
                    op_alu <= "011101"; -- <= unsigned i
            when "110000" =>
                    op_alu <= "011110"; -- > unsigned i   
            when "011000" =>
                    op_alu <= "011011"; -- =! signed i
            when "100000" =>
                    op_alu <= "011100"; -- = signed i
            when "001100" => 
                    op_alu <= "100001";  --andi
            when "010100" =>
                    op_alu <= "100010"; --ori
            when "011100" =>
                    op_alu <= "100011"; --xnori
            when "000100" =>
                    op_alu <= "000000"; --addi
            when "010111" => 
                    op_alu <= "000000"; --addi load
            when "010101" =>
                    op_alu <= "000000"; --addi store
            when "000110" =>
                    op_alu <= "011100"; -- branche unconditional : for a equals in unconditional branch, only to always get 1
            when "001110" =>
                    op_alu <= "011001"; -- branch <= signed
            when "010110" =>
                    op_alu <= "011010"; -- branch > signed
            when "011110" =>
                    op_alu <= "011011"; -- branch != 
            when "100110" =>
                    op_alu <= "011100"; -- branch =
            when "101110"=>
                    op_alu <= "011101"; -- branch <= unsigned
            when "110110" =>
                    op_alu <= "011110"; -- branch > unsigned
            when others =>
                    op_alu <= "000000"; -- a enlever plus tard
            end case;  
    end process;

    flip_flop : process (s_clk, s_reset_n)
    begin
        if(s_reset_n = '0') then
            CURRENT_STATE <= FETCH1;
        elsif(rising_edge(s_clk)) then
            CURRENT_STATE <= NEXT_STATE;
        end if;
    end process;
end synth;
