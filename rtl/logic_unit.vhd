
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity logic_unit is
    Port (
        A            : in  STD_LOGIC_VECTOR(15 downto 0);
        B            : in  STD_LOGIC_VECTOR(15 downto 0);
        sel          : in  STD_LOGIC_VECTOR(3 downto 0);

        logic_result : out STD_LOGIC_VECTOR(15 downto 0)
    );
end entity logic_unit;


architecture Behavioral of logic_unit is
begin

    process(all)
    begin

        -- Default output
        logic_result <= (others => '0');

        case sel is

            -- AND operation
            when "0010" =>
                logic_result <= A and B;

            -- OR operation
            when "0011" =>
                logic_result <= A or B;

            -- XOR operation
            when "0100" =>
                logic_result <= A xor B;

            -- NOT operation
            when "0101" =>
                logic_result <= not A;

            -- Unsupported opcode
            when others =>
                logic_result <= (others => '0');

        end case;

    end process;

end architecture Behavioral;
