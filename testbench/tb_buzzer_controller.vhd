library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_buzzer_controller is
end tb_buzzer_controller;

architecture Simulation of tb_buzzer_controller is

    signal clk : std_logic := '0';
    signal reset : std_logic := '1';

    signal color_code : std_logic_vector(1 downto 0) := "00";
    signal tone_enable : std_logic := '0';

    signal correct_feedback : std_logic := '0';
    signal game_over : std_logic := '0';
    signal win : std_logic := '0';

    signal buzzer : std_logic;

    -- Component Declaration
    component buzzer_controller is
        generic (
            CLK_FREQ_HZ : integer := 125000000
        );
        port (
            clk              : in std_logic;
            reset            : in std_logic;

            color_code       : in std_logic_vector(1 downto 0);
            tone_enable      : in std_logic;

            correct_feedback : in std_logic;
            game_over        : in std_logic;
            win              : in std_logic;

            buzzer           : out std_logic
        );
    end component;

begin

    -- Clock Generator
    clk <= not clk after 5 ns;

    -- Unit Under Test
    uut: buzzer_controller
        generic map (
            CLK_FREQ_HZ => 1000000
        )
        port map (
            clk => clk,
            reset => reset,
            color_code => color_code,
            tone_enable => tone_enable,
            correct_feedback => correct_feedback,
            game_over => game_over,
            win => win,
            buzzer => buzzer
        );

    -- Main Stimulus
    process
    begin

        -- Initial Condition
        reset <= '1';
        wait for 20 ns;

        reset <= '0';

        -- Test Red
        tone_enable <= '1';
        color_code <= "00";
        wait for 100 us;

        -- Test Green
        color_code <= "01";
        wait for 100 us;

        -- Test Blue
        color_code <= "10";
        wait for 100 us;

        -- Test Yellow
        color_code <= "11";
        wait for 100 us;

        -- Test Correct Feedback
        tone_enable <= '0';
        correct_feedback <= '1';
        wait for 100 us;

        -- Test Game Over
        correct_feedback <= '0';
        game_over <= '1';
        wait for 100 us;

        -- Test WIN
        game_over <= '0';
        win <= '1';
        wait for 100 us;

        -- Test Buzzer OFF
        win <= '0';
        wait for 50 us;

        -- End Simulation
        wait;

    end process;

end Simulation;
