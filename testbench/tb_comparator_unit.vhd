
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_comparator_unit is
end tb_comparator_unit;

architecture test of tb_comparator_unit is

    signal A           : STD_LOGIC_VECTOR(15 downto 0);
    signal B           : STD_LOGIC_VECTOR(15 downto 0);
    signal sel         : STD_LOGIC_VECTOR(3 downto 0);
    signal comp_result : STD_LOGIC_VECTOR(15 downto 0);

begin

    DUT: entity work.comparator_unit
        port map (
            A           => A,
            B           => B,
            sel         => sel,
            comp_result => comp_result
        );

    stimulus: process
    begin

        -- Test 1: Equal values
        A <= x"1234";
        B <= x"1234";
        sel <= "1000";
        wait for 10 ns;
        assert comp_result = x"0001"
            report "Test 1 FAILED: Equal comparison"
            severity error;

        -- Test 2: Not equal
        A <= x"1234";
        B <= x"5678";
        sel <= "1000";
        wait for 10 ns;
        assert comp_result = x"0000"
            report "Test 2 FAILED: Not equal comparison"
            severity error;

        -- Test 3: A greater than B
        A <= x"5678";
        B <= x"1234";
        sel <= "1001";
        wait for 10 ns;
        assert comp_result = x"0001"
            report "Test 3 FAILED: Greater than"
            severity error;

        -- Test 4: A less than B
        A <= x"1234";
        B <= x"5678";
        sel <= "1010";
        wait for 10 ns;
        assert comp_result = x"0001"
            report "Test 4 FAILED: Less than"
            severity error;

        -- Test 5: Equal values, greater than should be false
        A <= x"AAAA";
        B <= x"AAAA";
        sel <= "1001";
        wait for 10 ns;
        assert comp_result = x"0000"
            report "Test 5 FAILED: Equal values greater than"
            severity error;

        -- Test 6: Equal values, less than should be false
        A <= x"AAAA";
        B <= x"AAAA";
        sel <= "1010";
        wait for 10 ns;
        assert comp_result = x"0000"
            report "Test 6 FAILED: Equal values less than"
            severity error;

        -- Test 7: Unsigned boundary comparison
        A <= x"FFFF";
        B <= x"0001";
        sel <= "1001";
        wait for 10 ns;
        assert comp_result = x"0001"
            report "Test 7 FAILED: Unsigned maximum comparison"
            severity error;

        -- Test 8: Zero comparison
        A <= x"0000";
        B <= x"0000";
        sel <= "1000";
        wait for 10 ns;
        assert comp_result = x"0001"
            report "Test 8 FAILED: Zero equality"
            severity error;

        -- Test 9: Invalid opcode
        A <= x"1234";
        B <= x"5678";
        sel <= "1111";
        wait for 10 ns;
        assert comp_result = x"0000"
            report "Test 9 FAILED: Invalid opcode"
            severity error;

        report "ALL COMPARATOR UNIT TESTS PASSED!"
            severity note;

        wait;
    end process;

end test;
