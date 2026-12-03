library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity button_controller is
    generic (
        DEBOUNCE_CYCLES : positive := 2_500_000
    );
    port (
        clk            : in  std_logic;
        rst            : in  std_logic; 
        capture_enable : in  std_logic; 
        btn_in         : in  std_logic_vector(3 downto 0);
        btn_code       : out std_logic_vector(1 downto 0);
        btn_valid      : out std_logic
    );
end entity button_controller;

architecture RTL of button_controller is
    type counter_array_t is array (0 to 3) of natural range 0 to DEBOUNCE_CYCLES - 1;

    signal sync_meta       : std_logic_vector(3 downto 0) := (others => '0');
    signal sync_sync       : std_logic_vector(3 downto 0) := (others => '0');
    signal stable_buttons  : std_logic_vector(3 downto 0) := (others => '0');
    signal stable_buttons_d: std_logic_vector(3 downto 0) := (others => '0');
    signal debounce_count  : counter_array_t := (others => 0);
    signal btn_code_reg    : std_logic_vector(1 downto 0) := (others => '0');
    signal btn_valid_reg   : std_logic := '0';
begin

    process(clk)
        variable rising_events : std_logic_vector(3 downto 0);
        variable event_count   : natural range 0 to 4;
    begin
        if rising_edge(clk) then
            if rst = '1' then
                sync_meta        <= (others => '0');
                sync_sync        <= (others => '0');
                stable_buttons   <= (others => '0');
                stable_buttons_d <= (others => '0');
                debounce_count   <= (others => 0);
                btn_code_reg     <= (others => '0');
                btn_valid_reg    <= '0';
            else
                -- untuk sinkronisasi input
                sync_meta <= btn_in;
                sync_sync <= sync_meta;

                -- valid atau belum
                btn_valid_reg <= '0';

                -- debounce satu-satu untuk setiap button
                for i in 0 to 3 loop
                    if sync_sync(i) = stable_buttons(i) then
                        debounce_count(i) <= 0;
                    elsif debounce_count(i) = DEBOUNCE_CYCLES - 1 then
                        stable_buttons(i) <= sync_sync(i);
                        debounce_count(i) <= 0;
                    else
                        debounce_count(i) <= debounce_count(i) + 1;
                    end if;
                end loop;

                -- mendeteksi rising edge yang udah di debounce 
                -- update hanya jika WAIT_INPUT
                -- tombol yang dipencet sebelumnya tidak akan masuk
                rising_events := stable_buttons and not stable_buttons_d;
                stable_buttons_d <= stable_buttons;

                event_count := 0;
                for i in 0 to 3 loop
                    if rising_events(i) = '1' then
                        event_count := event_count + 1;
                    end if;
                end loop;

                -- hanya menerima satu pencetan tombol
                -- Kalau ada dua maka akan dibuang tidak di queue
                if capture_enable = '1' and event_count = 1 then
                    if rising_events(0) = '1' then
                        btn_code_reg <= "00"; -- Merah
                        btn_valid_reg <= '1';
                    elsif rising_events(1) = '1' then
                        btn_code_reg <= "01"; -- Biru
                        btn_valid_reg <= '1';
                    elsif rising_events(2) = '1' then
                        btn_code_reg <= "10"; -- Hijau
                        btn_valid_reg <= '1';
                    elsif rising_events(3) = '1' then
                        btn_code_reg <= "11"; -- Kuning
                        btn_valid_reg <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;

    btn_code  <= btn_code_reg;
    btn_valid <= btn_valid_reg;

end architecture RTL;
