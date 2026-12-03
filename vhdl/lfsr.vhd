library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.game_pkg.ALL;

entity lfsr is
    generic (
        SEED : std_logic_vector(15 downto 0) := x"ACE1"
    );
    port (
        clk          : in  std_logic;
        rst          : in  std_logic;
        random_next  : in  std_logic;
        random_color : out color_t
    );
end entity lfsr;

architecture RTL of lfsr is
    constant FALLBACK_SEED : std_logic_vector(15 downto 0) := x"ACE1";

    function sanitize_seed(s : std_logic_vector(15 downto 0)) return std_logic_vector is
    begin
        if s = x"0000" then
            return FALLBACK_SEED;
        else
            return s;
        end if;
    end function sanitize_seed;

    constant SAFE_SEED : std_logic_vector(15 downto 0) := sanitize_seed(SEED);

    signal lfsr_reg  : std_logic_vector(15 downto 0) := SAFE_SEED;
    signal color_reg : color_t := SAFE_SEED(15) & SAFE_SEED(7);
begin

    process (clk)
        variable feedback : std_logic;
    begin
        if rising_edge(clk) then
            if rst = '1' then
                lfsr_reg  <= SAFE_SEED;
                color_reg <= SAFE_SEED(15) & SAFE_SEED(7);
            else
                -- LSFR tidak boleh berada di state 0000
                if lfsr_reg = x"0000" then
                    lfsr_reg <= SAFE_SEED;
                else
                    -- polinomial maksimal 16-bit: indeks 15, 13, 12, 10
                    feedback := lfsr_reg(15) xor lfsr_reg(13) xor lfsr_reg(12) xor lfsr_reg(10);
                    lfsr_reg <= lfsr_reg(14 downto 0) & feedback;
                end if;

                -- Menangkap 2-bit warna baru saat diminta oleh game_fsm
                -- Menggunakan bit 15 dan 7 untuk meminimalisir korelasi dengan warna sebelumnya 
                if random_next = '1' then
                    color_reg <= lfsr_reg(15) & lfsr_reg(7);
                end if;
            end if;
        end if;
    end process;

    random_color <= color_reg;

end architecture RTL;
