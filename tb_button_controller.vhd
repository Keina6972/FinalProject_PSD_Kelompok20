library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_button_controller is
end tb_button_controller;

architecture Behavioral of tb_button_controller is
    component button_controller
        Generic ( DEBOUNCE_LIMIT : integer := 5 );
        Port (
            clk       : in  STD_LOGIC;
            rst       : in  STD_LOGIC;
            btn_in    : in  STD_LOGIC_VECTOR (3 downto 0);
            btn_code  : out STD_LOGIC_VECTOR (1 downto 0);
            btn_valid : out STD_LOGIC
        );
    end component;

    signal clk       : STD_LOGIC := '0';
    signal rst       : STD_LOGIC := '0';
    signal btn_in    : STD_LOGIC_VECTOR (3 downto 0) := "0000";
    signal btn_code  : STD_LOGIC_VECTOR (1 downto 0);
    signal btn_valid : STD_LOGIC;

    constant clk_period : time := 8 ns;
begin

    uut: button_controller
        Generic map ( DEBOUNCE_LIMIT => 5 )
        Port map (
            clk => clk,
            rst => rst,
            btn_in => btn_in,
            btn_code => btn_code,
            btn_valid => btn_valid
        );

    clk_process : process
    begin
        clk <= '0'; wait for clk_period/2;
        clk <= '1'; wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        rst <= '1'; wait for 20 ns;
        rst <= '0'; wait for 20 ns;

        btn_in <= "0100"; wait for 10 ns;
        btn_in <= "0000"; wait for 10 ns;
        btn_in <= "0100"; wait for 80 ns;
        btn_in <= "0000"; wait for 80 ns;

        btn_in <= "0001"; wait for 80 ns;
        btn_in <= "0000"; wait for 80 ns;

        btn_in <= "0010"; wait for 80 ns;
        btn_in <= "0000"; wait for 80 ns;

        btn_in <= "1000"; wait for 80 ns;
        btn_in <= "0000"; wait for 80 ns;

        wait;
    end process;
end Behavioral;