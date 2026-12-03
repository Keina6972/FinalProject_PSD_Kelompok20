library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_seven_segment is
end tb_seven_segment;

architecture Simulation of tb_seven_segment is

    signal digit : std_logic_vector(3 downto 0);
    signal seg   : std_logic_vector(6 downto 0);

begin

    uut: entity work.seven_segment
        generic map (
            ACTIVE_LOW => false
        )
        port map (
            digit => digit,
            seg => seg
        );

    process
    begin

        digit <= "0000";
        wait for 10 ns;

        digit <= "0001";
        wait for 10 ns;

        digit <= "0010";
        wait for 10 ns;

        digit <= "0011";
        wait for 10 ns;

        digit <= "0100";
        wait for 10 ns;

        digit <= "0101";
        wait for 10 ns;

        digit <= "0110";
        wait for 10 ns;

        digit <= "0111";
        wait for 10 ns;

        digit <= "1000";
        wait for 10 ns;

        digit <= "1001";
        wait for 10 ns;

        digit <= "1010";
        wait for 10 ns;

        assert false
            report "Simulation Finished"
            severity failure;

        wait;

    end process;

end Simulation;
