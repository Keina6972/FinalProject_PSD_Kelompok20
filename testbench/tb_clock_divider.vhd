library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_clock_divider is
end tb_clock_divider;

architecture Simulation of tb_clock_divider is

    signal clk : std_logic := '0';
    signal reset : std_logic := '1';

    signal scan_tick : std_logic;
    signal one_sec_tick : std_logic;

begin

    -- Clock Generator
    clk <= not clk after 5 ns;

    -- Unit Under Test
    uut: entity work.clock_divider
        generic map (
            CLK_FREQ_HZ => 1000,
            SCAN_FREQ_HZ => 100
        )
        port map (
            clk => clk,
            reset => reset,
            scan_tick => scan_tick,
            one_sec_tick => one_sec_tick
        );

    -- Stimulus
    process
    begin

        reset <= '1';
        wait for 20 ns;

        reset <= '0';

        wait for 1200000000 ns;

        assert false
            report "Simulation Finished"
            severity failure;

    end process;

end Simulation;
