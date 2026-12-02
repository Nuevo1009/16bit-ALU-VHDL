
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_shifter_unit is
end entity tb_shifter_unit;

architecture test of tb_shifter_unit is

    signal A            : STD_LOGIC_VECTOR(15 downto 0);
    signal sel          : STD_LOGIC_VECTOR(3 downto 0);

    signal shift_result : STD_LOGIC_VECTOR(15 downto 0);

begin

    -- Instantiate Shifter Unit
    uut: entity work.shifter_unit
        port map (
            A            => A,
            sel          => sel,
            shift_result => shift_result
        );


    stim_proc: process
    begin

        -- Test 1: Left shift
        A <= x"000A";
        sel <= "0110";
        wait for 10 ns;

        assert shift_result = x"0014"
            report "LEFT SHIFT test failed"
            severity error;


        -- Test 2: Right shift
        A <= x"000A";
        sel <= "0111";
        wait for 10 ns;

        assert shift_result = x"0005"
            report "RIGHT SHIFT test failed"
            severity error;


        -- Test 3: Left shift with MSB set
        A <= x"8000";
        sel <= "0110";
        wait for 10 ns;

        assert shift_result = x"0000"
            report "LEFT SHIFT MSB test failed"
            severity error;


        -- Test 4: Right shift with LSB set
        A <= x"0001";
        sel <= "0111";
        wait for 10 ns;

        assert shift_result = x"0000"
            report "RIGHT SHIFT LSB test failed"
            severity error;


        -- Test 5: Left shift all ones
        A <= x"FFFF";
        sel <= "0110";
        wait for 10 ns;

        assert shift_result = x"FFFE"
            report "LEFT SHIFT all-ones test failed"
            severity error;


        -- Test 6: Right shift all ones
        A <= x"FFFF";
        sel <= "0111";
        wait for 10 ns;

        assert shift_result = x"7FFF"
            report "RIGHT SHIFT all-ones test failed"
            severity error;


        -- Test 7: Left shift zero
        A <= x"0000";
        sel <= "0110";
        wait for 10 ns;

        assert shift_result = x"0000"
            report "LEFT SHIFT zero test failed"
            severity error;


        -- Test 8: Invalid opcode
        A <= x"AAAA";
        sel <= "1111";
        wait for 10 ns;

        assert shift_result = x"0000"
            report "Invalid opcode test failed"
            severity error;


        report "ALL SHIFTER UNIT TESTS PASSED!"
            severity note;

        wait;

    end process;

end architecture test;
