library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_display_controller is
end tb_display_controller;

architecture Simulation of tb_display_controller is

signal clk          : std_logic := '0';
signal reset        : std_logic := '1';

signal scan_tick    : std_logic := '0';

signal score        : std_logic_vector(7 downto 0);
signal timer_value  : std_logic_vector(7 downto 0);

signal color_code   : std_logic_vector(1 downto 0);
signal led_enable   : std_logic;

signal game_over    : std_logic;
signal win          : std_logic;

signal seg          : std_logic_vector(6 downto 0);
signal digit_select : std_logic_vector(3 downto 0);

signal leds         : std_logic_vector(3 downto 0);
signal win_led      : std_logic;

begin

-- Clock Generator (100 MHz)
clk <= not clk after 5 ns;

-- Unit Under Test
uut: entity work.display_controller
    port map (
        clk          => clk,
        reset        => reset,
        scan_tick    => scan_tick,
        score        => score,
        timer_value  => timer_value,
        color_code   => color_code,
        led_enable   => led_enable,
        game_over    => game_over,
        win          => win,
        seg          => seg,
        digit_select => digit_select,
        leds         => leds,
        win_led      => win_led
    );

-- Main Stimulus
process
begin

    -- Initial Condition
    reset <= '1';

    score       <= "00000101";
    timer_value <= "00001000";

    color_code <= "00";
    led_enable <= '0';

    game_over <= '0';
    win       <= '0';

    wait for 20 ns;

    reset <= '0';

    -- Test Red LED
    led_enable <= '1';
    color_code <= "00";

    wait for 50 ns;

    -- Test Green LED
    color_code <= "01";

    wait for 50 ns;

    -- Test Blue LED
    color_code <= "10";

    wait for 50 ns;

    -- Test Yellow LED
    color_code <= "11";

    wait for 50 ns;

    -- Test WIN
    win <= '1';

    wait for 50 ns;

    -- Test GAME OVER
    win       <= '0';
    game_over <= '1';

    wait for 50 ns;

    -- End of Stimulus
    wait;

end process;

-- Scan Tick Generator
process
begin

    wait for 50 ns;

    loop

        scan_tick <= '1';
        wait for 10 ns;

        scan_tick <= '0';
        wait for 90 ns;

    end loop;

end process;

end Simulation;
