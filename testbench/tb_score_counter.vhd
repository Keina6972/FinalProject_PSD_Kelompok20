library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.game_pkg.ALL;

entity tb_score_counter is
end tb_score_counter;

architecture Behavioral of tb_score_counter is

    constant CLK_PERIOD : time := 10 ns;

    signal clk            : std_logic := '0';
    signal reset          : std_logic := '0';
    signal restart        : std_logic := '0';
    signal level_complete : std_logic := '0';

    signal level          : level_t;
    signal score          : score_t;
    signal high_score     : score_t;
    signal win            : std_logic;

    signal sim_done       : boolean := false;

begin

    -- Unit Under Test
    UUT : entity work.score_counter
        port map (
            clk            => clk,
            reset          => reset,
            restart        => restart,
            level_complete => level_complete,
            level          => level,
            score          => score,
            high_score     => high_score,
            win            => win
        );

    -- Clock generator
    clk_process : process
    begin
        while not sim_done loop
            clk <= '0';
            wait for CLK_PERIOD / 2;

            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;

        wait;
    end process;

    -- Proses pengujian
    stimulus : process

        -- Prosedur untuk menyelesaikan satu level
        procedure complete_level is
        begin
            level_complete <= '1';
            wait for CLK_PERIOD;

            level_complete <= '0';
            wait for CLK_PERIOD;
        end procedure;

    begin

        -- TEST 1: Reset awal
        reset <= '1';
        wait for 20 ns;
        reset <= '0';

        assert level = 1 and score = 0
            and high_score = 0 and win = '0'
            report "TEST 1 FAILED: Initial reset"
            severity failure;

        report "TEST 1 PASSED";

        -- TEST 2: Menyelesaikan level pertama
        complete_level;

        assert level = 2 and score = 1
            and high_score = 1
            report "TEST 2 FAILED: Level progression"
            severity failure;

        report "TEST 2 PASSED";

        -- TEST 3: Mencegah penambahan skor berulang
        level_complete <= '1';
        wait for 50 ns;

        assert level = 3 and score = 2
            and high_score = 2
            report "TEST 3 FAILED: Repeated scoring"
            severity failure;

        level_complete <= '0';
        wait for CLK_PERIOD;

        report "TEST 3 PASSED";

        -- TEST 4: Menyelesaikan level berikutnya
        complete_level;

        assert level = 4 and score = 3
            and high_score = 3
            report "TEST 4 FAILED: Score progression"
            severity failure;

        report "TEST 4 PASSED";

        -- TEST 5: Restart permainan
        restart <= '1';
        wait for CLK_PERIOD;
        restart <= '0';

        assert level = 1 and score = 0
            and high_score = 3 and win = '0'
            report "TEST 5 FAILED: Restart"
            severity failure;

        report "TEST 5 PASSED";

        -- TEST 6: Score di bawah high score
        complete_level;
        complete_level;

        assert score = 2 and high_score = 3
            report "TEST 6 FAILED: High score retention"
            severity failure;

        report "TEST 6 PASSED";

        -- TEST 7: Melampaui high score
        complete_level;
        complete_level;

        assert level = 5 and score = 4
            and high_score = 4
            report "TEST 7 FAILED: High score update"
            severity failure;

        report "TEST 7 PASSED";

        -- TEST 8: Menyelesaikan seluruh level
        for i in 5 to 10 loop
            complete_level;
        end loop;

        assert level = MAX_LEVEL
            and score = 10
            and high_score = 10
            and win = '1'
            report "TEST 8 FAILED: Win condition"
            severity failure;

        report "TEST 8 PASSED";

        -- TEST 9: Mencegah skor melebihi batas
        complete_level;

        assert level = MAX_LEVEL
            and score = 10
            and high_score = 10
            and win = '1'
            report "TEST 9 FAILED: Maximum score"
            severity failure;

        report "TEST 9 PASSED";

        -- TEST 10: Restart setelah menang
        restart <= '1';
        wait for CLK_PERIOD;
        restart <= '0';

        assert level = 1 and score = 0
            and high_score = 10 and win = '0'
            report "TEST 10 FAILED: Restart after win"
            severity failure;

        report "TEST 10 PASSED";

        -- Mengakhiri simulasi
        report "ALL SCORE COUNTER TESTS PASSED";

        sim_done <= true;
        wait;

    end process;

end Behavioral;