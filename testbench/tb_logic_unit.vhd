
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_logic_unit is
end entity tb_logic_unit;

architecture test of tb_logic_unit is

    signal A            : STD_LOGIC_VECTOR(15 downto 0);
    signal B            : STD_LOGIC_VECTOR(15 downto 0);
    signal sel          : STD_LOGIC_VECTOR(3 downto 0);

    signal logic_result : STD_LOGIC_VECTOR(15 downto 0);

begin

    -- Instantiate Logic Unit
    uut: entity work.logic_unit
        port map (
            A            => A,
            B            => B,
            sel          => sel,
            logic_result => logic_result
        );


    stim_proc: process
    begin

        -- Test 1: AND
        A <= x"AAAA";
        B <= x"CCCC";
        sel <= "0010";
        wait for 10 ns;

        assert logic_result = x"8888"
            report "AND test failed"
            severity error;


        -- Test 2: OR
        A <= x"AAAA";
        B <= x"CCCC";
        sel <= "0011";
        wait for 10 ns;

        assert logic_result = x"EEEE"
            report "OR test failed"
            severity error;


        -- Test 3: XOR
        A <= x"AAAA";
        B <= x"CCCC";
        sel <= "0100";
        wait for 10 ns;

        assert logic_result = x"6666"
            report "XOR test failed"
            severity error;


        -- Test 4: NOT
        A <= x"AAAA";
        B <= x"0000";
        sel <= "0101";
        wait for 10 ns;

        assert logic_result = x"5555"
            report "NOT test failed"
            severity error;


        -- Test 5: AND with zero
        A <= x"FFFF";
        B <= x"0000";
        sel <= "0010";
        wait for 10 ns;

        assert logic_result = x"0000"
            report "AND zero test failed"
            severity error;


        -- Test 6: OR with all ones
        A <= x"0000";
        B <= x"FFFF";
        sel <= "0011";
        wait for 10 ns;

        assert logic_result = x"FFFF"
            report "OR all-ones test failed"
            severity error;


        -- Test 7: XOR identical operands
        A <= x"ABCD";
        B <= x"ABCD";
        sel <= "0100";
        wait for 10 ns;

        assert logic_result = x"0000"
            report "XOR identical operands test failed"
            severity error;


        -- Test 8: Invalid opcode
        A <= x"AAAA";
        B <= x"CCCC";
        sel <= "1111";
        wait for 10 ns;

        assert logic_result = x"0000"
            report "Invalid opcode test failed"
            severity error;


        report "ALL LOGIC UNIT TESTS PASSED!"
            severity note;

        wait;

    end process;

end architecture test;
