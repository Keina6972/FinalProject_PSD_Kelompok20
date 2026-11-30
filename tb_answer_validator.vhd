library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_answer_validator is
end tb_answer_validator;

architecture Behavioral of tb_answer_validator is
    component answer_validator
        Generic ( MAX_LEVEL : integer := 10 );
        Port (
            clk           : in  STD_LOGIC;
            rst           : in  STD_LOGIC;
            enable_check  : in  STD_LOGIC;
            btn_valid     : in  STD_LOGIC;
            btn_code      : in  STD_LOGIC_VECTOR (1 downto 0);
            seq_data      : in  STD_LOGIC_VECTOR (1 downto 0);
            current_level : in  STD_LOGIC_VECTOR (3 downto 0);
            seq_addr      : out STD_LOGIC_VECTOR (3 downto 0);
            is_correct    : out STD_LOGIC;
            is_wrong      : out STD_LOGIC;
            seq_complete  : out STD_LOGIC;
            game_win      : out STD_LOGIC
        );
    end component;

    signal clk           : STD_LOGIC := '0';
    signal rst           : STD_LOGIC := '0';
    signal enable_check  : STD_LOGIC := '0';
    signal btn_valid     : STD_LOGIC := '0';
    signal btn_code      : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal seq_data      : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal current_level : STD_LOGIC_VECTOR (3 downto 0) := "0011";
    signal seq_addr      : STD_LOGIC_VECTOR (3 downto 0);
    signal is_correct    : STD_LOGIC;
    signal is_wrong      : STD_LOGIC;
    signal seq_complete  : STD_LOGIC;
    signal game_win      : STD_LOGIC;

    type mem_type is array (0 to 9) of STD_LOGIC_VECTOR(1 downto 0);
    constant dummy_memory : mem_type := ("00", "10", "01", "11", "00", "01", "10", "11", "01", "00");

    constant clk_period : time := 8 ns;
begin

    uut: answer_validator
        Generic map ( MAX_LEVEL => 10 )
        Port map (
            clk => clk,
            rst => rst,
            enable_check => enable_check,
            btn_valid => btn_valid,
            btn_code => btn_code,
            seq_data => seq_data,
            current_level => current_level,
            seq_addr => seq_addr,
            is_correct => is_correct,
            is_wrong => is_wrong,
            seq_complete => seq_complete,
            game_win => game_win
        );

    seq_data <= dummy_memory(to_integer(unsigned(seq_addr)));

    clk_process : process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        rst <= '1'; wait for 20 ns;
        rst <= '0'; enable_check <= '1'; wait for 20 ns;

        current_level <= "0011";
        btn_code <= "00"; btn_valid <= '1'; wait for clk_period;
        btn_valid <= '0'; wait for 24 ns;

        btn_code <= "10"; btn_valid <= '1'; wait for clk_period;
        btn_valid <= '0'; wait for 24 ns;

        btn_code <= "01"; btn_valid <= '1'; wait for clk_period;
        btn_valid <= '0'; wait for 32 ns;

        btn_code <= "00"; btn_valid <= '1'; wait for clk_period;
        btn_valid <= '0'; wait for 24 ns;

        btn_code <= "11"; btn_valid <= '1'; wait for clk_period;
        btn_valid <= '0'; wait for 32 ns;

        current_level <= "1010";
        for i in 0 to 9 loop
            btn_code <= dummy_memory(i);
            btn_valid <= '1';
            wait for clk_period;
            btn_valid <= '0';
            wait for 24 ns;
        end loop;

        wait;
    end process;
end Behavioral;