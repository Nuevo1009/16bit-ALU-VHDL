
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity arithmetic_unit is
    Port (
        A               : in  STD_LOGIC_VECTOR(15 downto 0);
        B               : in  STD_LOGIC_VECTOR(15 downto 0);
        sel             : in  STD_LOGIC_VECTOR(3 downto 0);

        arith_result    : out STD_LOGIC_VECTOR(15 downto 0);
        arith_carry     : out STD_LOGIC;
        arith_overflow  : out STD_LOGIC
    );
end entity arithmetic_unit;


architecture Behavioral of arithmetic_unit is
begin

    process(all)

        variable temp_result : unsigned(16 downto 0);

    begin

        -- Default values
        temp_result := (others => '0');

        arith_result   <= (others => '0');
        arith_carry    <= '0';
        arith_overflow <= '0';

        case sel is

            -- ADD: A + B
            when "0000" =>

                temp_result :=
                    resize(unsigned(A), 17) +
                    resize(unsigned(B), 17);

                arith_carry <= temp_result(16);

                arith_overflow <=
                    (not (A(15) xor B(15))) and
                    (A(15) xor temp_result(15));


            -- SUB: A - B
            when "0001" =>

                temp_result :=
                    resize(unsigned(A), 17) -
                    resize(unsigned(B), 17);

                -- Carry = 1 when no borrow occurs
                arith_carry <= not temp_result(16);

                arith_overflow <=
                    (A(15) xor B(15)) and
                    (A(15) xor temp_result(15));


            -- INCREMENT: A + 1
            when "1011" =>

                temp_result :=
                    resize(unsigned(A), 17) +
                    to_unsigned(1, 17);

                arith_carry <= temp_result(16);

                if A = x"7FFF" then
                    arith_overflow <= '1';
                end if;


            -- DECREMENT: A - 1
            when "1100" =>

                temp_result :=
                    resize(unsigned(A), 17) -
                    to_unsigned(1, 17);

                -- Carry = 1 when no borrow occurs
                if A /= x"0000" then
                    arith_carry <= '1';
                end if;

                if A = x"8000" then
                    arith_overflow <= '1';
                end if;


            -- Unsupported arithmetic opcode
            when others =>

                temp_result := (others => '0');

        end case;

        -- Assign the lower 16 bits
        arith_result <= std_logic_vector(temp_result(15 downto 0));

    end process;

end architecture Behavioral;
