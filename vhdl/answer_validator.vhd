library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity answer_validator is
    port (
        enable_check : in  std_logic;
        btn_code     : in  std_logic_vector(1 downto 0);
        seq_data     : in  std_logic_vector(1 downto 0);
        seq_valid    : in  std_logic;
        is_correct   : out std_logic;
        is_wrong     : out std_logic
    );
end entity answer_validator;

architecture Combinational of answer_validator is
begin
    is_correct <= '1'-- membandingkan ke data dari memori sequence
        when enable_check = '1' and 
             seq_valid = '1' and
             btn_code = seq_data
        else '0';
        
    -- jika invalid maka akan dianggap sebagai gagal
    is_wrong <= '1'
        when enable_check = '1' and
             (seq_valid /= '1' or btn_code /= seq_data)
        else '0';
end architecture Combinational;
