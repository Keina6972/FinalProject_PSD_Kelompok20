library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity answer_validator is
    Generic (
        MAX_LEVEL : integer := 10
    );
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
end answer_validator;

architecture Behavioral of answer_validator is
    signal index_reg : unsigned(3 downto 0) := (others => '0');
begin

    seq_addr <= std_logic_vector(index_reg);

    process(clk, rst)
    begin
        if rst = '1' then
            index_reg    <= (others => '0');
            is_correct   <= '0';
            is_wrong     <= '0';
            seq_complete <= '0';
            game_win     <= '0';
        elsif rising_edge(clk) then
            is_correct   <= '0';
            is_wrong     <= '0';
            seq_complete <= '0';
            game_win     <= '0';

            if enable_check = '1' then
                if btn_valid = '1' then
                    if btn_code = seq_data then
                        is_correct <= '1';
                        
                        if index_reg = unsigned(current_level) - 1 then
                            seq_complete <= '1';
                            index_reg    <= (others => '0');
                            if unsigned(current_level) = to_unsigned(MAX_LEVEL, 4) then
                                game_win <= '1';
                            end if;
                        else
                            index_reg <= index_reg + 1;
                        end if;
                    else
                        is_wrong  <= '1';
                        index_reg <= (others => '0');
                    end if;
                end if;
            else
                index_reg <= (others => '0');
            end if;
        end if;
    end process;

end Behavioral;