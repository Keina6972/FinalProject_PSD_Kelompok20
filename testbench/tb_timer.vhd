library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.game_pkg.ALL;

entity tb_timer is
end tb_timer;

architecture Behavioral of tb_timer is

    -- Clock simulasi
    constant CLK_PERIOD : time := 10 ns;
    constant SIM_CLK_FREQ : positive := 10;

    signal clk          : std_logic := '0';
    signal reset        : std_logic := '0';
    signal load_timer   : std_logic := '0';
    signal enable_timer : std_logic := '0';
    signal hard_mode    : std_logic := '0';

    signal level        : level_t := to_unsigned(1, 4);
    signal time_left    : timer_t;
    signal timeout      : std_logic;

    signal sim_done     : boolean := false;

begin

    -- Unit Under Test
    UUT : entity work.timer
        generic map (
            CLK_FREQ => SIM_CLK_FREQ
        )
        port map (
            clk          => clk,
            reset        => reset,
            load_timer   => load_timer,
            enable_timer => enable_timer,
            hard_mode    => hard_mode,
            level        => level,
            time_left    => time_left,
            timeout      => timeout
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
    begin

        -- TEST 1: Reset timer
        reset <= '1';
        wait for 20 ns;

        assert time_left = 0 and timeout = '0'
            report "TEST 1 FAILED: Reset timer"
            severity failure;

        reset <= '0';

        report "TEST 1 PASSED";

        -- TEST 2: Normal Mode Level 1
        level <= to_unsigned(1, 4);
        hard_mode <= '0';
        load_timer <= '1';

        wait for CLK_PERIOD;
        load_timer <= '0';

        assert time_left = 5
            report "TEST 2 FAILED: Normal Mode Level 1"
            severity failure;

        report "TEST 2 PASSED";

        -- TEST 3: Countdown timer
        enable_timer <= '1';

        wait for 100 ns;

        assert time_left = 4
            report "TEST 3 FAILED: Countdown"
            severity failure;

        report "TEST 3 PASSED";

        -- TEST 4: Pause timer
        enable_timer <= '0';

        wait for 200 ns;

        assert time_left = 4
            report "TEST 4 FAILED: Pause timer"
            severity failure;

        report "TEST 4 PASSED";

        -- TEST 5: Resume timer
        enable_timer <= '1';

        wait for 100 ns;

        assert time_left = 3
            report "TEST 5 FAILED: Resume timer"
            severity failure;

        report "TEST 5 PASSED";

        -- TEST 6: Timeout
        wait for 300 ns;

        assert time_left = 0 and timeout = '1'
            report "TEST 6 FAILED: Timeout"
            severity failure;

        report "TEST 6 PASSED";

        enable_timer <= '0';

        -- TEST 7: Hard Mode Level 1
        level <= to_unsigned(1, 4);
        hard_mode <= '1';
        load_timer <= '1';

        wait for CLK_PERIOD;
        load_timer <= '0';

        assert time_left = 3 and timeout = '0'
            report "TEST 7 FAILED: Hard Mode Level 1"
            severity failure;

        report "TEST 7 PASSED";

        -- TEST 8A: Normal Mode Level 10
        level <= to_unsigned(10, 4);
        hard_mode <= '0';
        load_timer <= '1';

        wait for CLK_PERIOD;
        load_timer <= '0';

        assert time_left = 14
            report "TEST 8A FAILED: Normal Mode Level 10"
            severity failure;

        report "TEST 8A PASSED";

        -- TEST 8B: Hard Mode Level 10
        hard_mode <= '1';
        load_timer <= '1';

        wait for CLK_PERIOD;
        load_timer <= '0';

        assert time_left = 12
            report "TEST 8B FAILED: Hard Mode Level 10"
            severity failure;

        report "TEST 8B PASSED";

        -- Mengakhiri simulasi
        report "ALL TIMER TESTS PASSED";

        sim_done <= true;
        wait;

    end process;

end Behavioral;