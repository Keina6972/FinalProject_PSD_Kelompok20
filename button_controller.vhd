library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity button_controller is
    Generic (
        DEBOUNCE_LIMIT : integer := 2500000
    );
    Port (
        clk        : in  STD_LOGIC;
        rst        : in  STD_LOGIC;
        btn_in     : in  STD_LOGIC_VECTOR (3 downto 0);
        btn_code   : out STD_LOGIC_VECTOR (1 downto 0);
        btn_valid  : out STD_LOGIC
    );
end button_controller;

architecture Behavioral of button_controller is
    type count_array is array (0 to 3) of integer range 0 to DEBOUNCE_LIMIT;
    signal counter      : count_array := (others => 0);
    signal btn_stable   : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal btn_prev     : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal btn_pulse    : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
begin

    process(clk, rst)
    begin
        if rst = '1' then
            counter    <= (others => 0);
            btn_stable <= (others => '0');
            btn_prev   <= (others => '0');
            btn_pulse  <= (others => '0');
        elsif rising_edge(clk) then
            for i in 0 to 3 loop
                if btn_in(i) /= btn_stable(i) then
                    if counter(i) < DEBOUNCE_LIMIT then
                        counter(i) <= counter(i) + 1;
                    else
                        btn_stable(i) <= btn_in(i);
                        counter(i) <= 0;
                    end if;
                else
                    counter(i) <= 0;
                end if;

                btn_prev(i) <= btn_stable(i);
                if btn_stable(i) = '1' and btn_prev(i) = '0' then
                    btn_pulse(i) <= '1';
                else
                    btn_pulse(i) <= '0';
                end if;
            end loop;
        end if;
    end process;

    process(btn_pulse)
    begin
        if btn_pulse(0) = '1' then
            btn_code  <= "00";
            btn_valid <= '1';
        elsif btn_pulse(1) = '1' then
            btn_code  <= "01";
            btn_valid <= '1';
        elsif btn_pulse(2) = '1' then
            btn_code  <= "10";
            btn_valid <= '1';
        elsif btn_pulse(3) = '1' then
            btn_code  <= "11";
            btn_valid <= '1';
        else
            btn_code  <= "00";
            btn_valid <= '0';
        end if;
    end process;

end Behavioral;