
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comparator_unit is
    Port (
        A             : in  STD_LOGIC_VECTOR(15 downto 0);
        B             : in  STD_LOGIC_VECTOR(15 downto 0);
        sel           : in  STD_LOGIC_VECTOR(3 downto 0);
        comp_result   : out STD_LOGIC_VECTOR(15 downto 0)
    );
end comparator_unit;

architecture Behavioral of comparator_unit is
begin

    process(all)
    begin
        -- Default output
        comp_result <= (others => '0');

        case sel is

            -- Equal
            when "1000" =>
                if unsigned(A) = unsigned(B) then
                    comp_result <= x"0001";
                else
                    comp_result <= x"0000";
                end if;

            -- Greater than
            when "1001" =>
                if unsigned(A) > unsigned(B) then
                    comp_result <= x"0001";
                else
                    comp_result <= x"0000";
                end if;

            -- Less than
            when "1010" =>
                if unsigned(A) < unsigned(B) then
                    comp_result <= x"0001";
                else
                    comp_result <= x"0000";
                end if;

            -- Invalid operation
            when others =>
                comp_result <= (others => '0');

        end case;
    end process;

end Behavioral;
