
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity shifter_unit is
    Port (
        A            : in  STD_LOGIC_VECTOR(15 downto 0);
        sel          : in  STD_LOGIC_VECTOR(3 downto 0);

        shift_result : out STD_LOGIC_VECTOR(15 downto 0)
    );
end entity shifter_unit;


architecture Behavioral of shifter_unit is
begin

    process(all)
    begin

        -- Default output
        shift_result <= (others => '0');

        case sel is

            -- Logical Left Shift by 1
            when "0110" =>
                shift_result <= A(14 downto 0) & '0';

            -- Logical Right Shift by 1
            when "0111" =>
                shift_result <= '0' & A(15 downto 1);

            -- Unsupported opcode
            when others =>
                shift_result <= (others => '0');

        end case;

    end process;

end architecture Behavioral;
